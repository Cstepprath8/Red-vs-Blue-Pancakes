# Integration guide for the interface team (B9)

> _Fill in during execution with your own values._ Draft, v0.1.

## 1. API base URL
The interface calls the API on the relative path `/api`, so the same container works
behind Compose and behind the Kubernetes ingress.

| Environment | Front-end URL | API URL |
|---|---|---|
| Docker Compose | | |
| Kubernetes (VM) | | |

## 2. CORS
How CORS is configured, and why.

## 3. Upload limit and time-outs
| Setting | Value | Where | Why |
|---|---|---|---|
| Max upload size | | ingress / API | |
| Request time-out | | | |

## 4. Playback URLs
How a playback URL for a processed video is built.

## 5. Processing status
How the front-end reads upload status (endpoint, values, polling interval).

## 6. Start locally
```bash
# step-by-step commands
```
