# RightRoute — Trusted information to the right action

RightRoute is a Flutter proof of concept for the OSF × Andela **Information you can trust** capstone. It is a trust-and-routing layer, not a replacement for government institutions or support services.

## MVP story
A person receives confusing, outdated, or potentially harmful information and does not know what to trust or what to do next. RightRoute:

1. Understands the user's situation in plain language.
2. Identifies authoritative local sources.
3. Explains what the information means.
4. Shows uncertainty instead of inventing certainty.
5. Routes the person to the appropriate official service or support channel.

## Primary demo
Kenya safety / technology-facilitated gender-based violence. The demo routes users to Kenya's official Digital Safe Space and the Ministry of Gender, while preserving the distinction between an AI assistant and the authoritative source.

## Secondary scalability demo
Civic and public-service verification routes users to eCitizen and official government communication sources.

## Trust model
The MVP uses curated official-source data for a deterministic demo. Production architecture should replace this with live retrieval, source allowlisting, timestamps, evidence extraction, provenance, and an explicit status model: `verified`, `contradicted`, `insufficient evidence`, or `source unavailable`.

## 📱 Product Preview

### Home

![RightRoute Home](screenshots/home.png)

### Trust & Action

![RightRoute Result](screenshots/result.png)

## Constraints considered
- **Trust:** official domains, source display, last-checked timestamp, uncertainty, and an explicit demo-snapshot boundary.
- **Low bandwidth:** lightweight UI and no media-heavy flows.
- **Accessibility:** plain-language input, clear cards, large touch targets.
- **Privacy:** no identity required for the explanation flow; sensitive reporting remains routed to official systems.
- **Multilingual:** architecture is ready for localized strings; the demo uses English for Kenya.
- **Local relevance:** Kenya-specific sources and routes.
- **Clear next steps:** every result ends with a concrete route.

## Run
```bash
flutter pub get
flutter run
```

## AI development usage
The repository was structured and iterated with AI coding assistance for UI scaffolding, refactoring, copy, and demo-flow implementation. The product concept and capstone direction are human-led.

## Official sources used in the demo
- Kenya Digital Safe Space: https://ogbv.gender.go.ke/
- Kenya Ministry of Gender: https://www.migecah.go.ke/
- Kenya eCitizen: https://ag.ecitizen.go.ke/
- Kenya Ministry of Information, Communications and the Digital Economy: https://www.ict.go.ke/
