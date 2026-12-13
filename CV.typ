#set document(
  title: "Сәкенов Абдуррауф Саматұлы — Software Engineer CV",
  author: "Сәкенов Абдуррауф Саматұлы",
)

#set page(
  paper: "a4",
  margin: (top: 11mm, bottom: 11mm, left: 14mm, right: 14mm),
  footer: context [
    #set text(size: 8pt, fill: rgb("#64748B"))
    #h(1fr)
    Сәкенов Абдуррауф Саматұлы • Стр. #counter(page).display("1 из 1", both: true)
  ],
)

#set text(
  font: ("Helvetica Neue", "Arial Unicode MS", "Arial"),
  size: 9.1pt,
  fill: rgb("#1E293B"),
  lang: "ru",
)

#set par(leading: 0.44em, justify: false)

#let accent = rgb("#0F172A")
#let primary = rgb("#2563EB")
#let muted = rgb("#475569")
#let light-bg = rgb("#F8FAFC")
#let border-col = rgb("#E2E8F0")

#let section(title) = {
  v(5pt)
  block(width: 100%, below: 4pt)[
    #text(size: 10pt, weight: "bold", fill: primary, tracking: 0.4pt)[#upper(title)]
    #v(-6pt)
    #line(length: 100%, stroke: 0.8pt + border-col)
  ]
}

#let job(company, role, period, context-note, bullets) = {
  block(breakable: false, below: 5pt)[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      [#text(size: 9.6pt, weight: "bold", fill: accent)[#company] #text(size: 9.1pt, fill: muted)[| #role]],
      [#text(size: 8.6pt, weight: "medium", fill: primary)[#period]],
    )
    #if context-note != "" [
      #text(size: 8.2pt, style: "italic", fill: muted)[#context-note]
    ]
    #v(1.5pt)
    #for b in bullets [
      #grid(
        columns: (9pt, 1fr),
        [#text(fill: primary)[•]],
        [#b],
      )
      #v(0.5pt)
    ]
  ]
}

#let skill-row(label, items) = {
  grid(
    columns: (128pt, 1fr),
    gutter: 6pt,
    [#text(weight: "bold", fill: accent, size: 9pt)[#label]],
    [#text(size: 9pt, fill: rgb("#334155"))[#items]],
  )
  v(2.5pt)
}

#let proj(name, url, stack) = {
  box(inset: (y: 1.5pt))[
    #link(url)[#text(weight: "bold", fill: primary)[#name]]
    #text(size: 8.5pt, fill: muted)[ — #stack]
  ]
}

// ==================== HEADER ====================
#block(width: 100%, below: 6pt)[
  #text(size: 18pt, weight: "bold", fill: accent)[Сәкенов Абдуррауф Саматұлы]
  #v(1pt)
  #text(size: 11pt, weight: "medium", fill: primary)[Software Engineer • AI-Native Fullstack & Mobile Engineer]
  #v(4pt)
  #text(size: 8.4pt, fill: muted)[
    #link("mailto:abdurrauf.sakenov@proton.me")[abdurrauf.sakenov\@proton.me]
    #h(4pt)|#h(4pt)
    +7 (776) 004 41 05
    #h(4pt)|#h(4pt)
    Telegram: #link("https://t.me/abdurrvuf")[\@abdurrvuf]
    #h(4pt)|#h(4pt)
    GitHub: #link("https://github.com/defiveninth")[github.com/defiveninth]
    #h(4pt)|#h(4pt)
    Instagram: #link("https://www.instagram.com/abdurrvuf")[\@abdurrvuf]
  ]
  #v(2pt)
  #text(size: 8.8pt, fill: muted)[
    *Языки:* Казахский (родной), Русский (свободный), Английский (B1)
  ]
]

// ==================== SUMMARY ====================
#section("Обо мне")
AI-Native Fullstack и Mobile инженер с опытом разработки 4+ года. Глубоко владею *JavaScript*, *TypeScript* и *Swift*. Имею практический опыт руководства инженерной командой, построения AI-агентов и MCP-серверов, разработки EdTech-продуктов и цифровизации образовательных процессов вуза.

// ==================== EXPERIENCE ====================
#section("Опыт работы")

#job(
  "xVenture",
  "CTO & Tech Lead",
  "08.2026 — н.в.",
  "AI-симулятор питчинга, Telegram Mini App",
  (
    "Руководство инженерной командой (5+ разработчиков): менторство, код-ревью и онбординг.",
    "Постановка процессов разработки (SDLC) в связке Linear + GitLab и контроль релизов.",
    "Архитектурное руководство экосистемой из 4+ микросервисов (Next.js, Fastify, AI-core).",
    "Проектирование игровой механики AI-батлов, честного ELO-лидерборда и экономики.",
    "Внедрение CI/CD Quality Gates, автотестов критической логики и защиты от Pay-to-Win.",
  ),
)

#job(
  "Narxoz IDTAI",
  "Software Engineer",
  "09.2026 — 12.2026",
  "Департамент цифровых технологий и инноваций · AINar",
  (
    "Разработка и внедрение production MCP-серверов (Model Context Protocol over SSE/stdio) на Python (FastAPI) для интеграции LLM-ассистентов с корпоративным LibreChat.",
    "Интеграция AI-моделей с базами данных Platonus (MySQL) и Canvas LMS для безопасного доступа к академическим профилям, расписанию и оценкам.",
    "Разработка проверки силлабусов в AINar: аудит академических критериев, рекомендации, подготовка исправленного DOCX и публикация в Canvas после подтверждения преподавателем.",
    "Проектирование REST API, шлюза авторизации API-ключей, дашборда мониторинга, Docker-контейнеризации и деплоя на серверы вуза.",
  ),
)

#job(
  "TeqserTeam",
  "Мобильный разработчик (React Native)",
  "01.2026 — 05.2026",
  "Кибербезопасность, инкубатор NURIS",
  (
    "Разработка мобильного приложения с нуля в составе команды.",
    "Интеграция платежной системы Kaspi Платеж и AI-мониторинга действий пользователей.",
    "Прохождение полного цикла релиза и публикации приложения в Google Play.",
  ),
)

#job(
  "Ybirai Education",
  "Frontend-разработчик (React)",
  "12.2023 — 06.2024",
  "EdTech-стартап",
  (
    "Создание полностью кастомизируемого интерфейса с поддержкой Drag-and-Drop.",
    "Верстка адаптивных страниц, работа с фото- и видеофайлами.",
    "Интеграция с backend API, реализация мультиязычности (i18n), переключения тем и управления состоянием (Context).",
  ),
)

#job(
  "E-queue Narxoz",
  "Frontend-разработчик (Next.js)",
  "02.2023 — 10.2023",
  "Цифровизация физических очередей вуза, SaaS",
  (
    "Разработка адаптивных страниц и оптимизация производительности клиентского кода.",
    "Обновление состояния очереди в реальном времени без перезагрузки страницы (WebSocket).",
    "Интеграция браузерных push-уведомлений.",
  ),
)

// ==================== SKILLS ====================
#pagebreak()
#section("Навыки")
#skill-row("Языки:", "JavaScript, TypeScript, Swift, Python, Java, HTML, CSS")
#skill-row("Frontend / Mobile:", "React, React Native, Expo, Next.js, Tailwind CSS, Shadcn/UI, MaterialUI, Ant Design, React Hook Form, React Query, Context API, i18n, Figma")
#skill-row("Backend / БД:", "Nest.js, Express.js, FastAPI, Fastify.js, Prisma, TypeORM, PostgreSQL, MySQL, SQLite, MongoDB, Redis, GraphQL, WebSocket, REST API, NextAuth, JWT")
#skill-row("ИИ и автоматизация:", "MCP (Model Context Protocol), LibreChat, Gemini API, Google AI Studio, ChatGPT, Claude Code, Qwen, Ollama, Cursor, Antigravity, GitHub Copilot, Codex")
#skill-row("Инструменты / DevOps:", "Git, Docker, Vercel, Google Play Console, Xcode, VS Code, v0, Remix")

// ==================== PROJECTS ====================
#section("Ключевые проекты")
#grid(
  columns: (1fr, 1fr),
  column-gutter: 12pt,
  row-gutter: 3pt,
  [
    #text(weight: "bold", size: 9pt, fill: accent)[Веб-приложения:] \
    #proj("SIZGE", "https://sizge.kz", "Nuxt/Vue, Kotlin/Spring Boot, PostgreSQL") \
    #proj("AINar", "https://ainar.narxoz.kz", "LibreChat, Python/FastAPI, MCP") \
    #proj("xVenture", "https://github.com/defiveninth/defiveninth/blob/main/projects/xventure/readme.md", "Next.js, Tailwind, PSQL, Gemini AI") \
    #proj("orderCup", "https://github.com/defiveninth/openCup/blob/main/README.md", "Next.js, Tailwind, PSQL, Drizzle") \
    #proj("Электронная очередь Нархоз", "https://github.com/defiveninth/defiveninth/blob/main/projects/e-queue/readme.md", "Next.js, Tailwind") \
    #proj("Mizucare", "https://github.com/defiveninth/defiveninth/blob/main/projects/mizu-care/readme.md", "Next.js, Tailwind, Gemini AI") \
    #proj("SenseLab", "https://github.com/defiveninth/defiveninth/blob/main/projects/senselab/readme.md", "Next.js, Tailwind, Gemini AI") \
    #proj("Smart Parking", "https://github.com/defiveninth/defiveninth/blob/main/projects/smart-parking/readme.md", "Next.js, Tailwind") \
    #proj("Tekser Landing", "https://github.com/defiveninth/defiveninth/blob/main/projects/tekser-landing/readme.md", "Next.js, Tailwind") \
    #proj("Nextgen blogpost", "https://github.com/defiveninth/defiveninth/blob/main/projects/nextgen-blogpost/readme.md", "Next.js, PSQL, Tailwind") \
    #proj("TakeQuiz", "https://github.com/defiveninth/quiz-app-front/blob/master/README.md", "Next.js, Tailwind") \
    #proj("Flower City", "https://github.com/DefiveninthLabs/flower-city/blob/main/README.md", "HTML, CSS")
  ],
  [
    #text(weight: "bold", size: 9pt, fill: accent)[Мобильные приложения:] \
    #proj("Tekser", "https://github.com/defiveninth/defiveninth/blob/main/projects/tekser/readme.md", "React Native, Gemini AI") \
    #proj("Wagwan", "https://github.com/defiveninth/defiveninth/blob/main/projects/wagwan/readme.md", "React Native") \
    #proj("Book Table", "https://github.com/defiveninth/book-table/blob/main/readme.md", "Swift") \
    #proj("Wordshot", "https://github.com/defiveninth/takeshot", "Swift, Gemini AI") \
    #v(4pt)
    #text(weight: "bold", size: 9pt, fill: accent)[Backend и AI/CV скрипты:] \
    #proj("TakeQuiz Server", "https://github.com/defiveninth/quiz-app-back/blob/new-branch/README.md", "NestJS, Prisma, PSQL, SMTP") \
    #proj("Book Table Server", "https://github.com/defiveninth/book-table/blob/main/rrs-server/README.md", "ExpressJS, SQLite") \
    #proj("Smart Parking Server", "https://github.com/dilfuza00/parking-app/blob/main/server/README.md", "ExpressJS, SQLite") \
    #proj("Flower City Server", "https://github.com/DefiveninthLabs/flower-city/blob/main/backend/README.md", "ExpressJS, SQLite") \
    #proj("Smart Parking AI CV", "https://github.com/defiveninth/defiveninth/blob/main/projects/parking-count/readme.md", "Python, YOLOv8, OpenCV")
  ],
)

// ==================== EDUCATION ====================
#section("Образование")
#grid(
  columns: (1fr, auto),
  align: (left, right),
  [*НАО «Университет Нархоз»* — IT 6B06103 «Digital Engineering» (очное, неоконченное высшее)],
  [#text(weight: "medium", fill: primary)[2027]],
)

// ==================== CERTIFICATIONS & ACTIVITIES ====================
#section("Сертификаты и достижения")
#grid(
  columns: (1fr, 1fr),
  column-gutter: 12pt,
  [
    *Сертификаты:*
    - #link("https://www.insidelvmh.com/certificate/c5cb729a-1f17-40c9-ae68-59290107a293")[INSIDE LVMH Certificate] (Operations & Supply-Chain, Retail & Client Experience)
    - #link("https://www.coursera.org/account/accomplishments/verify/75JFL0Z78TBZ")[Understanding Research Methods] — Coursera (Univ. of London & SOAS)
    - #link("https://www.coursera.org/account/accomplishments/verify/GC6NKZ8L9XQ9")[Research Methodologies] — Coursera (Queen Mary Univ. of London)
    - *Halyk Events (7 сертификатов):* #link("https://github.com/defiveninth/defiveninth/blob/main/certifications/lvlup-07-6467.pdf")[Business & Digital Transformation] (Tech Sprints LevelUp, 11.12.2026), #link("http://certificates.halykevents.kz/01_928372069.pdf")[SuperApps & MiniApps], Cybersecurity & Antifraud, Ecosystem, #link("https://certificates.halykevents.kz/06_928372069.pdf")[BaaS Ecosystems], #link("https://certificates.halykevents.kz/07_928372069.pdf")[AI Meetup], #link("http://certificates.halykevents.kz/01_8125011614.pdf")[Business & System Analysis]
    - *Мини-хакатон от Newly AI* — сертификат участника
  ],
  [
    *Достижения и активность:*
    - *ABC Incubation (NURIS):* выход в финал со стартапом Tekser.
    - *Спикер на MUIT:* менторство и подготовка команд к стартап-питчингам.
    - *Хакатон Halyk Oyi Tech III:* разработка финтех-прототипов.
    - *Тестирование Mizucare:* проведение пользовательских интервью и UX-исследований.
    - *Форумы и комьюнити:* Central Asia Fintech Summit (CAFS), форум «Freedom: Кто будет востребован завтра», ивенты Bybit Kazakhstan.
  ],
)
