gcloud config set project ai-poweredcybersecurityanalyst
gcloud resource-manager tags bindings create
gcloud resource-manager tags bindings create Development
gcloud resource-manager tags bindings create development
gcloud config set project ai-poweredcybersecurityanalyst
gcloud services enable   run.googleapis.com   artifactregistry.googleapis.com   cloudbuild.googleapis.com   aiplatform.googleapis.com
gcloud config set run/region europe-west1
cd ~
git clone https://github.com/amitkmaraj/accelerate-ai-lab3-starter.git
cd accelerate-ai-lab3-starter
ls -R
cd ~
git clone https://github.com/amitkmaraj/accelerate-ai-lab3-starter.git
cd accelerate-ai-lab3-starter
cd ollama-backend
cloudshell edit Dockerfile
gcloud run deploy ollama-gemma3-270m-gpu   --source .   --region europe-west1   --concurrency 7   --cpu 8   --set-env-vars OLLAMA_NUM_PARALLEL=4   --gpu 1   --gpu-type nvidia-l4   --max-instances 1   --memory 16Gi   --allow-unauthenticated   --no-cpu-throttling   --no-gpu-zonal-redundancy   --timeout 600   --labels dev-tutorial=codelab-agent-gpu
cd ../adk-agent
cloudshell edit production_agent/agent.py
cloudshell edit server.py
cd ../adk-agent
import os
from dotenv import load_dotenv
from fastapi import FastAPI
from google.adk.cli.fast_api import get_fast_api_app
# Load environment variables
load_dotenv() AGENT_DIR = os.path.dirname(os.path.abspath(__file__))
app_args = {"agents_dir": AGENT_DIR, "web": True}
# Create FastAPI app with ADK integration
app: FastAPI = get_fast_api_app(**app_args)
# Update app metadata
app.title = "Production ADK Agent - Lab 3"
app.description = "Gemma agent with GPU-accelerated backend"
app.version = "1.0.0"
@app.get("/health")
def health_check():
cloudshell edit Dockerfile
cat << EOF > .env
GOOGLE_CLOUD_PROJECT=$(gcloud config get-value project)
GOOGLE_CLOUD_LOCATION=europe-west1
GEMMA_MODEL_NAME=gemma3:270m
OLLAMA_API_BASE=$OLLAMA_URL
EOF

export PROJECT_ID=$(gcloud config get-value project)
gcloud run deploy production-adk-agent    --source .    --region europe-west1    --allow-unauthenticated    --memory 4Gi    --cpu 2    --max-instances 1    --concurrency 50    --timeout 300    --set-env-vars GOOGLE_CLOUD_PROJECT=$PROJECT_ID    --set-env-vars GOOGLE_CLOUD_LOCATION=europe-west1    --set-env-vars GEMMA_MODEL_NAME=gemma3:270m    --set-env-vars OLLAMA_API_BASE=$OLLAMA_URL    --labels dev-tutorial=codelab-agent-gpu
curl $AGENT_URL/health
export AGENT_URL=$(gcloud run services describe production-adk-agent \
    --region=europe-west1 \
    --format='value(status.url)')
echo "🎉 ADK Agent deployed at: $AGENT_URL"
export AGENT_URL=$(gcloud run services describe production-adk-agent \
    --region=europe-west1 \
    --format='value(status.url)')
export OLLAMA_URL=$(gcloud run services describe ollama-gemma3-270m-gpu \
    --region=europe-west1 \
    --format='value(status.url)')
echo "🎉 Gemma backend deployed at: $OLLAMA_URL"
cd ollama-backend
gcloud config set project ai-poweredcybersecurity
gcloud config set project accelerate-ai-lab3-starter
cd ollama-backend
cd ../ollama-backend
gcloud run deploy ollama-gemma3-270m-gpu   --source .   --region europe-west1   --concurrency 7   --cpu 8   --set-env-vars OLLAMA_NUM_PARALLEL=4   --gpu 1   --gpu-type nvidia-l4   --max-instances 1   --memory 16Gi   --allow-unauthenticated   --no-cpu-throttling   --no-gpu-zonal-redundancy   --timeout 600   --labels dev-tutorial=codelab-agent-gpu
export OLLAMA_URL=$(gcloud run services describe ollama-gemma3-270m-gpu \
    --region=europe-west1 \
    --format='value(status.url)')
echo "🎉 Gemma backend deployed at: $OLLAMA_URL"
cd ../adk-agent
cloudshell edit production_agent/agent.py
cat << EOF > .env
GOOGLE_CLOUD_PROJECT=$(gcloud config get-value project)
GOOGLE_CLOUD_LOCATION=europe-west1
GEMMA_MODEL_NAME=gemma3:270m
OLLAMA_API_BASE=$OLLAMA_URL
EOF

export PROJECT_ID=$(gcloud config get-value project)
gcloud run deploy production-adk-agent    --source .    --region europe-west1    --allow-unauthenticated    --memory 4Gi    --cpu 2    --max-instances 1    --concurrency 50    --timeout 300    --set-env-vars GOOGLE_CLOUD_PROJECT=$PROJECT_ID    --set-env-vars GOOGLE_CLOUD_LOCATION=europe-west1    --set-env-vars GEMMA_MODEL_NAME=gemma3:270m    --set-env-vars OLLAMA_API_BASE=$OLLAMA_URL    --labels dev-tutorial=codelab-agent-gpu
export AGENT_URL=$(gcloud run services describe production-adk-agent \
    --region=europe-west1 \
    --format='value(status.url)')
echo "🎉 ADK Agent deployed at: $AGENT_URL"
cloudshell edit elasticity_test.py
uv sync
uv run locust -f elasticity_test.py    -H $AGENT_URL    --headless    -t 60s    -u 20    -r 5
gcloud config set project accelerate-ai-lab3-starter
gcloud config set project ai-poweredcybersecurityanalyst
ls -R
pip install -r requirements.txt
cd ask-agent
ld
ds
ld
ls 
ls -r
ls -R
cd ./accelerate-ai-lab3-starter/adk-agent/production_agent
pip install -r requirements.txt
run app.py
python run app.py
python app.py
gcloud auth application-default revoke
gcloud auth application-default login
gcloud auth application-default revoke
curl -X POST http://localhost:8080/query     -H "Content-Type: application/json"     -d '{"question": "What were the riskiest activities yesterday?"}'
python app.py
cd ./adk-agent
cd //
cd
cd accelerate-ai-lab3-starter
cd adl-agent
cd adk-agent
cd production_agent
python app.py
cloudshell download RAKESHPUDI43/
./
cd ./
cloudshell download rakeshpudi43/
cloudshell download ai-poweredcybersecurityanalyst
cd accelerate-ai-lab3-starter
cloudshell download adk-agent/
cd ./Test
cd ../Test
python app.py
netstat -ano | findstr :8080
cd TEST
cd Test
python app.py
export BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"
gcloud auth application-default login
python app.py
cd TEST
ls -R
curl -X POST http://127.0.0.1:8080/query     -H "Content-Type: application/json"     -d '{"question": "Find users who accessed sensitive data outside of business hours in the last week."}'
cd ./TEST
cd ../TEST
cd .../TEST
gcloud projects list
ai-poweredcybersecurityanalyst
rakeshpudi43@cloudshell:~$ cloud config set project ai-poweredcybersecurityanalyst
rakeshpudi43@cloudshell:~$ gcloud config set project ai-poweredcybersecurityanalyst
rakeshpudi43@cloudshell:~$ cloud config set project [PROJECT_ID]
rakeshpudi43@cloudshell:~$ gcloud config set project ai-poweredcybersecurityanalyst
ls -R
Cd Test
cd Test
curl -X POST http://127.0.0.1:8080/query     -H "Content-Type: application/json"     -d '{"question": "Find users who accessed sensitive data outside of business hours in the last week."}'
curl -X POST http://127.0.0.1:8080/query     -H "Content-Type: application/json"     -d '{"question": "Find top 10 users who tried to upload data to public clouds ."}'
# In the directory containing your code (e.g., ~/Test)
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"
gcloud auth login
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"
cd ~/Test/
mkdir frontend
cd frontend
firebase init
# Choose 'Hosting', select your project, set public directory to 'public', configure as single-page app (y/n)
firebase use --add
firebase init
firebase login --reauth
firebase login --no-localhost
firebase init
firebase-debug.log
firebase login --reauth --no-localhost
firebase init
firebase login
firebase login --reauth
firebase login
firebase login --reauth --no-localhost
firebase init
cd ./Test
cd ../test
firebase init
cd ./test
cd ./TEST
ls -R
~cd ./Test
cd ~Test
cd cd cd ./test
cd Test
cd ..
firebase init
npm install -g firebase-tools
firebase login
firebase init
firebase serve
firebase init
firebase serve
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"
firebase serve
pip install -r requirements.txt
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --command gunicorn     --args "--bind", "0.0.0.0:8080", "app:app"
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --command gunicorn     --args "app:app"
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 60s \  # 👈 Increase the request timeout
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 60s \  
gcloud run deploy security-analyst-agent --source . --region europe-west1 --memory 1Gi --allow-unauthenticated --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst" --timeout 60s --set-env-vars PORT=8080 --command gunicorn --args "app:app" --cpu-throttling
gcloud auth login
gcloud run deploy security-analyst-agent --source . --region europe-west1 --memory 1Gi --allow-unauthenticated --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst" --timeout 60s --set-env-vars PORT=8080 --command gunicorn --args "app:app" --cpu-throttling
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 60s     --command gunicorn     --args "app:app"     --cpu-throttling
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 3600s \ 
gcloud run deploy security-analyst-agent --source . --region europe-west1 --memory 1Gi --allow-unauthenticated --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst" --timeout 3600s --command gunicorn --args "app:app" --cpu-throttling
pip install -r requirements.txt
gcloud run deploy security-analyst-agent --source . --region europe-west1 --memory 1Gi --allow-unauthenticated --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst" --timeout 3600s --command gunicorn --args "app:app" --cpu-throttling
pip install -r requirements.txt
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 3600s     --cpu-throttling
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --timeout 3600s     --cpu-throttling
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --set-build-env-vars GOOGLE_ENTRYPOINT="gunicorn --bind 0.0.0.0:\$PORT app:app --workers 1"     --timeout 3600s     --cpu-throttling
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --set-build-env-vars GOOGLE_ENTRYPOINT=".python/bin/gunicorn --bind 0.0.0.0:\$PORT app:app --workers 1"     --timeout 3600s     --cpu-throttling
gcloud config set project ai-poweredcybersecurityanalyst
cd Test
gcloud run deploy security-analyst-agent     --source .     --region europe-west1     --memory 1Gi     --allow-unauthenticated     --set-env-vars BIGQUERY_PROJECT_ID="ai-poweredcybersecurityanalyst"     --set-build-env-vars GOOGLE_ENTRYPOINT=".python/bin/gunicorn --bind 0.0.0.0:\$PORT app:app --workers 1"     --timeout 3600s     --cpu-throttling
PROJECT_ID="ai-poweredcybersecurityanalyst" 
IMAGE_NAME="gcr.io/$PROJECT_ID/security-analyst-agent"
gcloud builds submit --tag $IMAGE_NAME
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
gcloud auth login
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud config set project ai-poweredcybersecurityanalyst
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
git init'
git init
git add . 
git commit -m "Initial commit of SecurityGPT Agent
git remote add origin github.com/RAKESHKUMARPUDI/ai-security-agent
git commit -m "Initial commit of SecurityGPT Agent
git remote add origin github.com/RAKESHKUMARPUDI/ai-security-agent
git remote add origin github.com/RAKESHKUMARPUDI/ai-security-agent
git push -u origin main
git remote add origin https://github.com/RAKESHKUMARPUDI/ai-security-agent
git push -u origin main
git init
git add .
git commit -m "Initial commit of SecurityGPT Agent source code"
git config --global user.email "rakeshpudi43@gmail.com"
git commit -m "Initial commit of SecurityGPT Agent source code"
git config --global user.name "RAKESHKUMARPUDI"
git commit -m "Initial commit of SecurityGPT Agent source code"
git clone https://github.com/<YOUR_USERNAME>/ai-security-agent.git
cd ai-security-agent
git clone https://github.com/<RAKESHKUMARPUDI>/ai-security-agent.git
cd ai-security-agent
git clone https://github.com/<RAKESHKUMARPUDI>/ai-security-agent.git
git clone https://github.com/RAKESHKUMARPUDI/ai-security-agent.git
cd ai-security-agent
git push -u origin main
git push -u origin master
cd .
cd ./
cd ..
ssh-keygen -t ed25519 -C rakeshpudi43@gmail.com'
ssh-keygen -t ed25519 -C rakeshpudi43@gmail.com
cat ~/.ssh/id_ed25519.pub
git init
git add .
git commit -m "Intial Commit"
cd ai-security-agent
git commit -m "Intial Commit"
git add
git init
git commit
git add .
git commit -m "Intial Commit"
git add
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud auth login
git add
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
cd ..
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
gcloud run deploy security-analyst-agent   --image $IMAGE_NAME   --region europe-west1   --allow-unauthenticated   --set-env-vars=BIGQUERY_PROJECT_ID=ai-poweredcybersecurityanalyst
firebase serve
cd ..
git init
