# TrackSSL

## Description

This Python script registers a host for SSL certificate monitoring with the [TrackSSL](https://trackssl.com) API. It reads the TrackSSL API key from AWS Secrets Manager and adds the hostname you pass to your TrackSSL account. It does not check certificates itself; TrackSSL does the monitoring and alerting.

## Requirements

- AWS credentials that can read the `example/track-ssl-key` secret in Secrets Manager (placeholder name; edit it in the script).
- The secret must hold the TrackSSL API key as JSON:

```json
{
  "api-key": "YOUR_TRACKSSL_API_KEY"
}
```

## Installation

```
cd track-ssl
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-ssl.txt
```

## Running the Script

```
./trackSSL.py <hostname>
```

Exit codes: `0` when the host was added or is already monitored, `1` on authorization or payment errors (or a missing secret), and `2` when the API returns an unexpected status.
