# TODO: Complete this file

remote: Compressing objects: 100% (28/28), done.
remote: Total 38 (delta 10), reused 26 (delta 5), pack-reused 0 (from 0)
Receiving objects: 100% (38/38), 8.66 KiB | 2.17 MiB/s, done.
Resolving deltas: 100% (10/10), done.
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter (ai-poweredcybersecurityanalyst)$ ls -R
.:
adk-agent  ollama-backend  README.md


./adk-agent:
Dockerfile  elasticity_test.py  production_agent  pyproject.toml  server.py

./adk-agent/production_agent:
agent.py  __init__.py

./ollama-backend:
Dockerfile
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter (ai-poweredcybersecurityanalyst)$ cd ollama-backend
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/ollama-backend (ai-poweredcybersecurityanalyst)$ cloudshell edit Dockerfile
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/ollama-backend (ai-poweredcybersecurityanalyst)$ gcloud run deploy ollama-gemma3-270m-gpu \
  --source . \
  --region europe-west1 \
  --concurrency 7 \
  --cpu 8 \
  --set-env-vars OLLAMA_NUM_PARALLEL=4 \
  --gpu 1 \
  --gpu-type nvidia-l4 \
  --max-instances 1 \
  --memory 16Gi \
  --labels dev-tutorial=codelab-agent-gpu
Deploying from source requires an Artifact Registry Docker repository to store built containers. A repository named [cloud-run-source-deploy] in region [europe-west1] will be created.

Do you want to continue (Y/n)?  Y

Building using Dockerfile and deploying container to Cloud Run service [ollama-gemma3-270m-gpu] in project [ai-poweredcybersecurityanalyst] region [europe-west1]
Building and deploying new service...                                                                                                                                                                                      
  Validating Service...done                                                                                                                                                                                                
  Creating Container Repository...done                                                                                                                                                                                     
  Uploading sources...done                                                                                                                                                                                                 
  Building Container... Logs are available at [https://console.cloud.google.com/cloud-build/builds;region=europe-west1/663e873c-8ccb-4510-9446-97d00cd021a6?project=446425538478]....done                                  
  Setting IAM Policy...done                                                                                                                                                                                                
  Creating Revision...done                                                                                                                                                                                                 
  Routing traffic...done                                                                                                                                                                                                   
Done.                                                                                                                                                                                                                      
Service [ollama-gemma3-270m-gpu] revision [ollama-gemma3-270m-gpu-00001-ptw] has been deployed and is serving 100 percent of traffic.
Service URL: https://ollama-gemma3-270m-gpu-446425538478.europe-west1.run.app
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/ollama-backend (ai-poweredcybersecurityanalyst)$ cd ../adk-agent
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/adk-agent (ai-poweredcybersecurityanalyst)$ cloudshell edit production_agent/agent.py
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/adk-agent (ai-poweredcybersecurityanalyst)$ cloudshell edit server.py
rakeshpudi43@cloudshell:~/accelerate-ai-lab3-starter/adk-agent (ai-poweredcybersecurityanalyst)$ import os
from dotenv import load_dotenv
from fastapi import FastAPI
from google.adk.cli.fast_api import get_fast_api_app

# Load environment variables
load_dotenv()

AGENT_DIR = os.path.dirname(os.path.abspath(__file__))
    uvicorn.run(app, host="0.0.0.0", port=8080, log_level="info")"}