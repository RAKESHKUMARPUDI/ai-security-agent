# Install required packages (e.g., in a requirements.txt file)
# google-cloud-bigquery
# google-cloud-aiplatform
# pydantic

import os
import json
from google.cloud import bigquery
from vertexai.generative_models import GenerativeModel, GenerationConfig
from pydantic import BaseModel, Field
from typing import List, Dict, Any
import sys


# --- Pydantic Schema for Structured Output (Step 3) ---
# This class defines the exact JSON structure the LLM MUST return.
# agent.py (Around line 11)

# --- Pydantic Schema for Structured Output (Step 3) ---
# Change 'BaseModel' to 'PydanticBaseModel'
# agent.py (Verify SecuritySummary uses BaseModel/Field)
class SecuritySummary(BaseModel): 
    """Schema for the final security incident summary and recommendations."""
    summary: str = Field(description="A comprehensive summary of what happened, who was involved, and why it is risky.")
    severity: str = Field(description="The assigned severity level, must be HIGH, MEDIUM, or LOW.")
    recommendations: List[str] = Field(description="Specific, immediate mitigation steps (e.g., disable account, notify DLP).")

# --- Configuration ---
# NOTE: Set BIGQUERY_PROJECT_ID and BIGQUERY_REGION as environment variables
BIGQUERY_PROJECT_ID = os.environ.get("BIGQUERY_PROJECT_ID", "ai-poweredcybersecurityanalyst")
BIGQUERY_DATASET_TABLE = "CASBLOGS.CASB"

# The Gemini model for Vertex AI
GEMINI_MODEL = "gemini-2.5-flash"
GEMINI_REGION = "europe-west1" # IMPORTANT: Vertex AI is regional, choose the region where you enable the API
# GEMINI_MODEL = "gemini-1.5-flash-001"
# GEMINI_REGION = "us-central1" # IMPORTANT: Vertex AI is regional, choose the region where you enable the API

# --- Initialize clients ---
try:
    # BigQuery Client: Uses Application Default Credentials (ADC) for auth
    bq_client = bigquery.Client(project=BIGQUERY_PROJECT_ID)
    

    # Vertex AI GenerativeModel: Uses ADC/Service Account for auth and is configured for your region
    gemini_model = GenerativeModel(
        model_name=GEMINI_MODEL,
        project=BIGQUERY_PROJECT_ID, # Explicitly pass project ID
        location='europe-west1' # 👈 ADD THIS LINE
        # You can add system instructions here if needed for global model behavior
    )
    print(f"Clients initialized successfully for Project: {BIGQUERY_PROJECT_ID}")
except Exception as e:
    print(f"Error initializing clients: {e}")
    bq_client = None
    gemini_model = None

class SecurityGPTAgent:
    """
    Implements the 4-step chain for the AI-Powered Security Analyst using BigQuery and Vertex AI Gemini.
    """

    def __init__(self):
        if not bq_client or not gemini_model:
            raise RuntimeError("Initialization failed. Check environment variables and service account permissions.")

    def get_bigquery_schema(self):
        """Fetches the table schema for grounding the NL-to-SQL prompt."""
        # Use the actual schema columns for best results
        schema_definition = (
            "Schema: event_time(TIMESTAMP), event_type(STRING), username(STRING), "
            "user_group(STRING), source_ip(STRING), app_name(STRING), app_category(STRING), activity(STRING), "
            "object_name(STRING), bytes_uploaded(INTEGER), policy_name(STRING), "
            "action(STRING), cci_score(INTEGER), geo_location(STRING), risk_score(INTEGER), severity(STRING)"
        )
        
        return schema_definition

    def _is_security_related(self, user_question: str) -> bool:
        """
        Uses Gemini to classify if the question is relevant to security logs or is a general query.
        """
        classification_prompt = (
            f"Review the user question: '{user_question}'. "
            f"Your only function is to determine if the query relates to security monitoring, "
            f"log analysis, user activity, risk scores, application usage, or data leakage "
            f"based on the provided security log schema (event_time, username, risk_score, etc.). "
            f"Respond STRICTLY with 'YES' if it is security relevant or 'NO' if it is a greeting, "
            f"a general knowledge question, or unrelated. Example: 'What is encryption' -> NO. "
            f"Example: 'Show me uploads from finance' -> YES."
        )
        
        try:
            response = gemini_model.generate_content(
                contents=classification_prompt,
                generation_config=GenerationConfig(
                    temperature=0.0,
                    max_output_tokens=5 # Keep it fast and simple
                )
            )
            
            # Check the raw text output
            result = response.text.strip().upper()
            print(f"Classification result: {result}")
            return result == 'YES'
            
        except Exception as e:
            # Fallback: If classification fails (e.g., API error), assume it's relevant to proceed
            print(f"Warning: Classification failed ({e}). Proceeding with analysis.")
            return True    

    def handle_query(self, user_question: str) -> dict:
        def handle_query(self, user_question: str) -> dict:
        """
            Executes the full NL -> SQL -> Data -> Story chain.
        """
        generated_sql = "N/A" # Initialize for error handling

        # --- NEW RELEVANCE CHECK (STEP 0) ---
        if not self._is_security_related(user_question):
            return {
                "status": "Irrelevant", # Custom status for frontend
                "summary": "The query is outside the scope of this Data Security Analyst. I can only answer questions related to user activity, risk scores, application usage, or data security events logged in the system.",
                "severity": "LOW",
                "recommendations": ["Please rephrase your question to focus on security logs or data activity."],
                "sql_query": "N/A - Query deemed irrelevant.",
                "table": []
            }
        # --- End Relevance Check ---

        try:
            # --- 1. Agent 1: Natural Language -> SQL Generator ---
            print("STEP 1: Generating SQL...")
            bq_schema = self.get_bigquery_schema()
            
            sql_prompt = (
                f"You are a BigQuery SQL query generator for a security logs table. "
                f"The user wants a query based on this question: '{user_question}'. "
                f"The table is called `{BIGQUERY_DATASET_TABLE}`. "
                f"Use this schema to construct the query: {bq_schema}. "
                f"Only output the raw, runnable SQL query. Limit results to 20 for quick display, using ORDER BY event_time DESC."
                f"Only output the raw, runnable SQL query. Unless the user specifies a limit, limit results to 20 for quick display."
            )
            
            # Call Vertex AI Gemini
            # Fixed Code Block for Step 1
# --- SNIP ---
            # Call Vertex AI Gemini
            response_sql = gemini_model.generate_content(
                contents=sql_prompt,
                # Change 'config' to 'generation_config'
                generation_config=GenerationConfig(
                    temperature=0.0
                )
            )
# --- SNIP ---
            
            # Clean up the generated SQL
            generated_sql = response_sql.text.strip().replace("```sql", "").replace("```", "").strip()
            print(f"Generated SQL: {generated_sql}")

            # --- 2. Agent 2: Query Executor & Data Enricher ---
            print("STEP 2: Executing SQL and Fetching Data...")
            
            # Execute SQL
            query_job = bq_client.query(generated_sql)
            results = query_job.result()
            
            # Convert results to a simple list of dicts for the LLM
            table_results = [dict(row) for row in results]

            if not table_results:
                return {"status": "Complete", "summary": "No security events found matching your criteria.", "table": []}

            # Simple Data Enrichment: Format the results into a string for the next LLM
            # Include column headers for context
            table_string = "\n".join([str(row) for row in table_results])
            
            # --- 3. Agent 3: Security Story & Recommendations Generator ---
           # agent.py (Inside handle_query, Step 3)

# ... (Start of Step 3)

            # --- 3. Agent 3: Security Story & Recommendations Generator ---
            print("STEP 3: Generating Storyline and Recommendations...")

            # 🆕 FIX: Convert the Pydantic model to a raw JSON schema dictionary
            # This is the reliable way to pass structured output schema to the SDK
            schema_dict = SecuritySummary.model_json_schema()
            
            story_prompt = (
                f"You are a senior security analyst. Analyze the following raw security event data:\n\n"
                f"RAW DATA:\n{table_string}\n\n"
                f"Based on the user's original question: '{user_question}', convert this data into a "
                f"comprehensive security incident summary, assign a severity, and provide specific, "
                f"immediate mitigation steps. Follow the provided JSON schema strictly."
            )

            # Use structured output config with the raw dictionary schema
            story_response = gemini_model.generate_content(
                contents=story_prompt,
                generation_config=GenerationConfig(
                    temperature=0.1,
                    response_mime_type="application/json",
                    # ⚠️ Pass the dictionary created above:
                    response_schema=schema_dict, 
                )
            )
            
            # ... (Rest of Step 3 remains the same)
# ... (Following code)
# --- SNIP ---
            
            # The model guarantees valid JSON matching the Pydantic schema
            story_data = json.loads(story_response.text)
            story_json = SecuritySummary(**story_data) # Validate and load into Pydantic model

            # --- 4. Agent 4: Notifications / Escalation (Placeholder) ---
            print(f"STEP 4: Escalation check (Severity: {story_json.severity})...")
            if story_json.severity == 'HIGH':
                # Placeholder for sending email/creating ticket
                print("ACTION: HIGH severity detected. Escalation triggered (Simulated).")

            # --- Final Output ---
            return {
                "status": "Complete",
                "question": user_question,
                "sql_query": generated_sql,
                "summary": story_json.summary,
                "severity": story_json.severity,
                "recommendations": story_json.recommendations,
                "table": table_results
            }

        except Exception as e:
            # Handle general errors (e.g., malformed SQL, API failure)
            error_message = f"An error occurred during the analysis chain: {e}"
            print(error_message)
            return {
                "status": "Error",
                "message": error_message,
                "sql_query": generated_sql
            }

# Example usage (for local testing, replace with your actual web handler)
if __name__ == "__main__":
    # NOTE: For this to run locally, you must first:
    # 1. pip install google-cloud-bigquery google-cloud-aiplatform pydantic
    # 2. Run 'gcloud auth application-default login' in your terminal
    # 3. Set the BIGQUERY_PROJECT_ID environment variable
    
    agent = SecurityGPTAgent()
    
    test_query = "Show me the top 5 users who uploaded the most bytes in the last 7 days and flag any with a risk score over 50."
    
    print("\n--- Running Security Agent Query ---")
    result = agent.handle_query(test_query)
    
    print("\n--- Final Result Summary ---")
    print(json.dumps(result, indent=4))