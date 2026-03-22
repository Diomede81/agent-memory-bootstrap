# {Service Name} (Template)

**Type:** Infrastructure (cross-cutting service)  
**Used By:** Multiple projects

## Configuration

- **URL:** https://service-url.com
- **API Key:** `~/.secrets/{service}-api-key.txt`
- **Region:** {eu-west-2 or other}
- **Account:** {Account details if applicable}

## Projects Using This

- [Project Name](../projects/project-name/README.md)
- [Another Project](../projects/another-project/README.md)

## Common Operations

```bash
# Example: Check status
curl https://api.service.com/status

# Example: Update configuration
./scripts/update-service-config.sh
```

## Credentials Location

- **API Token:** `~/.secrets/{service}-token.txt`
- **Config File:** `~/.config/{service}/config.yml`

---

*Last updated: {date}*
