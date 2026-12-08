# Changelog

## [1.4.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v1.3.0...backend-v1.4.0) (2026-12-08)


### Features

* harden images and Helm charts for Pod Security restricted ([0cb86c5](https://github.com/bcit-tlu/course-intelligence/commit/0cb86c51eb0723322a626a1071dac24877d6f76c))


### Bug Fixes

* **chart:** keep /entrypoint.sh for SeaweedFS under UID 1000 ([53749cf](https://github.com/bcit-tlu/course-intelligence/commit/53749cfc6c943ff2e05d73a030b2004b985589da))
* **chart:** match redis:7-alpine GID 1000 and set fsGroupChangePolicy OnRootMismatch ([1c4e7bb](https://github.com/bcit-tlu/course-intelligence/commit/1c4e7bb7100b109a74a8c74ea33d5733d632942e))
* **chart:** pass -logtostderr=true to weed mini ([8fc2f13](https://github.com/bcit-tlu/course-intelligence/commit/8fc2f13e2acdea410bf60c18803e91dd16060010))
* **chart:** place llm secretRef before configMapRef so chart model wins ([c51d5e9](https://github.com/bcit-tlu/course-intelligence/commit/c51d5e927101dcaae40fff76bfaf5491c34bed97))
* **docker:** switch to non-root user before uv sync to avoid duplicate layers ([f1f096a](https://github.com/bcit-tlu/course-intelligence/commit/f1f096a6c5ade8c1fb907b415cbd3941ab9505ad))
* **tests:** support opentelemetry-api/sdk 1.46 logs module and LogRecordProcessor ([78e14cb](https://github.com/bcit-tlu/course-intelligence/commit/78e14cb176900c5671c787d818f6fbd5a64128c3))


### Documentation

* **chart:** document LiteLLM envFrom keys for llm.existingSecret ([12f38fc](https://github.com/bcit-tlu/course-intelligence/commit/12f38fc56dc5883c304d7dfb474922bf589a494e))

## [1.3.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v1.2.0...backend-v1.3.0) (2026-10-29)


### Features

* **api:** add DELETE /jobs/{job_id} endpoint with storage and queue … ([#177](https://github.com/bcit-tlu/course-intelligence/issues/177)) ([cc8b217](https://github.com/bcit-tlu/course-intelligence/commit/cc8b217a4abb88307350036de187d841fde091db))

## [1.2.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v1.1.0...backend-v1.2.0) (2026-10-23)


### Features

* **observability:** consolidate LLM metrics in invoke_with_retry and add Prometheus scraping ([ebb4e69](https://github.com/bcit-tlu/course-intelligence/commit/ebb4e699c8a6c7c1d8b40efcde0978b3b459da59))

## [1.1.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v1.0.0...backend-v1.1.0) (2026-10-22)


### Features

* **observability:** add deployment.environment.name resource attribute and route analytics events to 180d retention ([db30aea](https://github.com/bcit-tlu/course-intelligence/commit/db30aeaced4d7e6907fd33aa1c02a949ddb6101a))
* **observability:** attach OTel handler to uvicorn.access logger for HTTP access log export ([57ca0ca](https://github.com/bcit-tlu/course-intelligence/commit/57ca0ca7a29035b230bd489604d6e0139d40be03))

## [1.0.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.24.1...backend-v1.0.0) (2026-10-13)


### Bug Fixes

* dispatch release publishes for the root package ([b5754a1](https://github.com/bcit-tlu/course-intelligence/commit/b5754a142e34fa64193f1b84db90bfb9d3639f1f))

## [0.24.1](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.24.0...backend-v0.24.1) (2026-09-29)


### Bug Fixes

* correct chart path in release-please config from relative to absolute ([5c85e92](https://github.com/bcit-tlu/course-intelligence/commit/5c85e928c230110d7f93848937c2bcc493b29d2e))

## [0.24.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.23.3...backend-v0.24.0) (2026-09-29)


### ⚠ BREAKING CHANGES

* the `minio` values block is replaced by `seaweedfs`. Deployments must update values files: minio.enabled -> seaweedfs.enabled, minio.existingSecret -> seaweedfs.existingSecret (secret keys root-user/root-password unchanged), and external S3 endpoints move from port 9000 to 8333 for the in-cluster service.

### Features

* isolate SeaweedFS on dedicated storage network to restrict access to S3 clients only ([0589ad3](https://github.com/bcit-tlu/course-intelligence/commit/0589ad32b0ca867643b6cae3b43bd37dcadd4d56))
* replace MinIO with SeaweedFS for object storage ([e1c4bc0](https://github.com/bcit-tlu/course-intelligence/commit/e1c4bc0b1e0bed34e2ef3d38bebd2c33176f9f3f))


### Bug Fixes

* add healthcheck to seaweedfs and update dependent services to wait for healthy status ([4a54f84](https://github.com/bcit-tlu/course-intelligence/commit/4a54f8472418d7797062af3481e11f3208b14f80))

## [0.23.3](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.23.2...backend-v0.23.3) (2026-09-24)


### Bug Fixes

* cap SQLAlchemy version below 2.1 to prevent compatibility issues ([d35b941](https://github.com/bcit-tlu/course-intelligence/commit/d35b94133e3f57a0b15ac5bdaa6aafcb6a27ecaf))

## [0.23.2](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.23.1...backend-v0.23.2) (2026-09-24)


### Bug Fixes

* pin MinIO images to specific releases and set IfNotPresent pull policy ([5518ada](https://github.com/bcit-tlu/course-intelligence/commit/5518adac479326a14ec78db62de8a6074d7094c5))
* update MinIO server image to RELEASE.2025-10-15T17-29-55Z ([ac83248](https://github.com/bcit-tlu/course-intelligence/commit/ac83248cb216d31184accdf78fc8921041719d0b))

## [0.23.1](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.23.0...backend-v0.23.1) (2026-09-24)


### Bug Fixes

* correct Chart.yaml path in release-please config to match monorepo structure ([a80b13b](https://github.com/bcit-tlu/course-intelligence/commit/a80b13b17c1421b1129950a3e8cf44d23a0f3ad0))

## [0.23.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.22.0...backend-v0.23.0) (2026-09-22)


### Features

* add frontend telemetry relay endpoint for product analytics ([a6ab2ea](https://github.com/bcit-tlu/course-intelligence/commit/a6ab2ea73eac715d8baefe7adc02711d6b35f3a4))
* add frontend telemetry relay endpoint for product analytics ([4e36dd6](https://github.com/bcit-tlu/course-intelligence/commit/4e36dd60f13297bfc7d624800d35d6f7db5849db))
* add in-memory fallback for sessionStorage to prevent blank page in private browsing ([e1fa9a0](https://github.com/bcit-tlu/course-intelligence/commit/e1fa9a0784e91f82922724dd8e3bcd7067a6bc86))
* add per-event attribute count and key length limits to prevent log bloat ([e77f17c](https://github.com/bcit-tlu/course-intelligence/commit/e77f17cbca0ee0015d3551e41fb713029fc13d31))
* add periodic sweep to prevent unbounded memory growth in rate limit buckets ([76934f3](https://github.com/bcit-tlu/course-intelligence/commit/76934f3d8035ddaffe7044ed8b3f17d5f68e8f04))
* add session ID length limit and rate bucket cardinality cap to prevent memory exhaustion ([4cc5382](https://github.com/bcit-tlu/course-intelligence/commit/4cc53829f2961fc860caaca343f613aca6435e21))
* prevent duplicate session.started events across page reloads ([f7ea9e9](https://github.com/bcit-tlu/course-intelligence/commit/f7ea9e9c30bea2b9f7c94c0a2351c2aea252055e))


### Bug Fixes

* prevent client forgery of server-owned telemetry provenance fields ([081088e](https://github.com/bcit-tlu/course-intelligence/commit/081088ebcbd2a4eafbef5577e83ec0bd7c631b15))
* prioritize in-memory store in safeGetItem to prevent ID churn when sessionStorage writes fail ([f4abd16](https://github.com/bcit-tlu/course-intelligence/commit/f4abd163d7b677fe4aa4f5f9ffc7d4038053fc0f))
* remove /api prefix from telemetry endpoint route ([803197b](https://github.com/bcit-tlu/course-intelligence/commit/803197bb9bcfc9b3e8515ed1525ed356b6faf6fe))
* reserve overflow bucket slot to prevent rate limiter map from exceeding _MAX_RATE_BUCKETS ([7399759](https://github.com/bcit-tlu/course-intelligence/commit/7399759d8763c145e39f1e2a00e13fda9005e0f3))
* return non-dict attributes unchanged in validator to prevent 500 on type mismatch ([c83d10f](https://github.com/bcit-tlu/course-intelligence/commit/c83d10f7701c8350611bd1a8bbcae794486be14d))


### Documentation

* document rate limit concurrency invariant and single-process safety assumptions ([01bdef0](https://github.com/bcit-tlu/course-intelligence/commit/01bdef07669315bc2f4ad8349bf587c747981ac6))

## [0.22.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.21.0...backend-v0.22.0) (2026-09-10)


### Features

* add runtime config endpoint and tenant ID support for frontend observability ([59bf515](https://github.com/bcit-tlu/course-intelligence/commit/59bf5153012dff52ed4cfb049ea5bcba6d9b7349))
* add session ID tracking across frontend and backend for trace correlation ([a440733](https://github.com/bcit-tlu/course-intelligence/commit/a440733ed778bd1be95e0312ff69edb713af160d))


### Bug Fixes

* 157 observability analytics completion ([26b0e1e](https://github.com/bcit-tlu/course-intelligence/commit/26b0e1e8b9fc3508bb758eb573da9e3164f07bec))

## [0.21.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.20.0...backend-v0.21.0) (2026-09-10)


### Features

* add support for .txt, .md, .docx extraction and add error handling to extract node ([d22a4c9](https://github.com/bcit-tlu/course-intelligence/commit/d22a4c9fb35df6b2c12262c075c1b4162b662f1d))


### Bug Fixes

* add support for .txt, .md, .docx extraction and add error handling ([d7a1da7](https://github.com/bcit-tlu/course-intelligence/commit/d7a1da7fe87bd63857e47648c5e386bbc2aa8f0f))

## [0.20.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.19.1...backend-v0.20.0) (2026-09-09)


### Features

* add debug logging to objectives message builder and enable debug logging in pipeline ([48635ab](https://github.com/bcit-tlu/course-intelligence/commit/48635abc4dd463ddfdbaae6419e074b7ee345b48))
* inject learning objectives into chunker and classifier LLM calls ([ac02184](https://github.com/bcit-tlu/course-intelligence/commit/ac02184d34906f89d025ea4f03365249d26fc1ac))


### Bug Fixes

* 146 wire learning objectives into llm calls ([1243320](https://github.com/bcit-tlu/course-intelligence/commit/1243320b665bf265e12d06632ceb66f98b18c09a))

## [0.19.1](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.19.0...backend-v0.19.1) (2026-09-04)


### Bug Fixes

* include refactor as release-triggering type in release-please config ([47d127a](https://github.com/bcit-tlu/course-intelligence/commit/47d127a84593eb649e42aa5912c83bb801d56095))

## [0.19.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.18.0...backend-v0.19.0) (2026-09-03)


### Features

* add GatewayLLMClient to route all LLM calls through CI gateway … ([e723720](https://github.com/bcit-tlu/course-intelligence/commit/e723720482b3d349ef867c7b05a94782c575eed0))
* add GatewayLLMClient to route all LLM calls through CI gateway for centralized metrics and analytics ([2839e3d](https://github.com/bcit-tlu/course-intelligence/commit/2839e3dacabb8a91e1d216fa5ccc6184931c16f6))

## [0.18.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.17.0...backend-v0.18.0) (2026-08-29)


### Features

* add configurable HTTP timeout for LLM requests to prevent hung connections ([8d31945](https://github.com/bcit-tlu/course-intelligence/commit/8d31945887d3976781682d0627b2bc9ba4b0d841))
* add sub-step progress tracking with live UI updates ([62b6606](https://github.com/bcit-tlu/course-intelligence/commit/62b6606dc674b697886f894751deffb5ec8fa471))
* integrate sub-step progress into overall progress calculation ([ac3783f](https://github.com/bcit-tlu/course-intelligence/commit/ac3783f1ef7b5f8685da1b3a9ec76045cf753bd7))


### Bug Fixes

* 139 real time progress updates ([8fd66b5](https://github.com/bcit-tlu/course-intelligence/commit/8fd66b5fa16319a51f0cc10901d1f958267da7fc))

## [0.17.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.16.0...backend-v0.17.0) (2026-08-29)


### Features

* add job duration display with live elapsed time for processing jobs ([03f106c](https://github.com/bcit-tlu/course-intelligence/commit/03f106c0818e8be789097d0bcc2f21066265d7ca))
* add job timeout and watchdog for stale job detection ([c2608cf](https://github.com/bcit-tlu/course-intelligence/commit/c2608cf450e63ab6ac58f61eb30cf7da3b111538))


### Bug Fixes

* 136 job timeout watchdog ([7e06451](https://github.com/bcit-tlu/course-intelligence/commit/7e0645180256638917bd83b33ec495c2c7212b99))

## [0.16.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.15.0...backend-v0.16.0) (2026-08-29)


### Features

* 133 llm provider abstraction ([cbe0263](https://github.com/bcit-tlu/course-intelligence/commit/cbe0263551a363fe4ec4a9853fc54e0abe3a2313))
* add LLM retry logic with exponential backoff and per-call observability ([61aaa4c](https://github.com/bcit-tlu/course-intelligence/commit/61aaa4c6ec0ffb7bf514d590cda14364a0b5792e))
* add LM Studio and OpenAI provider support with centralized LLM factory ([c9c8cad](https://github.com/bcit-tlu/course-intelligence/commit/c9c8cad9e9b9e453d0a66a395d5a2572e76c5668))

## [0.15.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.14.0...backend-v0.15.0) (2026-08-28)


### Features

* display total log count in LevelFilter "All" badge ([a90c5a5](https://github.com/bcit-tlu/course-intelligence/commit/a90c5a5dfedc708eb7651ae2efc86587ab03e93e))


### Bug Fixes

* configure Vite dev server for Docker with dynamic backend URL and disable OTel in dev ([7fef26c](https://github.com/bcit-tlu/course-intelligence/commit/7fef26c10c72a8657b4e319951b12a287a5941d9))
* remove .env.local generation from dev container and auto-detect Docker environment ([e31cf4f](https://github.com/bcit-tlu/course-intelligence/commit/e31cf4fced0bbbf908f06ee5a4d05a1dcba57639))


### Documentation

* add Docker Compose development setup with Vite HMR for Studio ([2b93672](https://github.com/bcit-tlu/course-intelligence/commit/2b936721a11be115d120c6de389e0c6ba41c05ab))

## [0.14.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.13.0...backend-v0.14.0) (2026-08-28)


### Features

* consolidate developer documentation into main docs page ([1e6aad3](https://github.com/bcit-tlu/course-intelligence/commit/1e6aad3bb0772b67c9ac2f17c8c2039d74291422))

## [0.13.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.12.0...backend-v0.13.0) (2026-08-28)


### Features

* add developer documentation with rehype-slug for heading anchors ([9014df9](https://github.com/bcit-tlu/course-intelligence/commit/9014df9135e0ddcdfa26b2c2f017332295ac344c))

## [0.12.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.11.0...backend-v0.12.0) (2026-08-28)


### Features

* add frontend and backend analytics with OpenTelemetry events an… ([82af942](https://github.com/bcit-tlu/course-intelligence/commit/82af9427704ad51d378e9d5714289c81a61fff30))
* add frontend and backend analytics with OpenTelemetry events and metrics ([cb2e48e](https://github.com/bcit-tlu/course-intelligence/commit/cb2e48e5cf2c61637eeabadee14ddc6a8ac80162))
* add OpenTelemetry Web SDK dependencies for frontend instrumentation ([40585ce](https://github.com/bcit-tlu/course-intelligence/commit/40585ce9ebe69a9b3bb591ba9c95c0f811e312dd))


### Bug Fixes

* consolidate OpenTelemetry logs imports into single line ([d95fa9f](https://github.com/bcit-tlu/course-intelligence/commit/d95fa9f33337aea4e1114471ca527f88c4817c49))
* update Resource instantiation to use constructor instead of deprecated create method ([4775978](https://github.com/bcit-tlu/course-intelligence/commit/4775978a7637f8d5285e6f90f666f8423854688c))

## [0.11.0](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.6...backend-v0.11.0) (2026-08-27)


### Features

* add OpenTelemetry instrumentation and Grafana dashboards ([4b84a76](https://github.com/bcit-tlu/course-intelligence/commit/4b84a76cbd5ba7f32795d928a3cc9dda0f8866c3))
* add OpenTelemetry instrumentation and Grafana dashboards ([4ef7dc9](https://github.com/bcit-tlu/course-intelligence/commit/4ef7dc9b4d85e6a60afd1afb80dbec3b13a6db7f))


### Bug Fixes

* escape Prometheus template variables in Grafana dashboard JSON ([66285cf](https://github.com/bcit-tlu/course-intelligence/commit/66285cf3cfa8495a43b779dc519ca51d17a007dd))

## [0.10.6](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.5...backend-v0.10.6) (2026-08-24)


### Documentation

* add LiteLLM provider documentation and clarify retention behavior ([a443d0f](https://github.com/bcit-tlu/course-intelligence/commit/a443d0f7c03a8435eed86604f2f15bc174b98e2c))

## [0.10.5](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.4...backend-v0.10.5) (2026-08-12)


### Documentation

* add MCP server design section to architecture documentation ([58b1655](https://github.com/bcit-tlu/course-intelligence/commit/58b16554c85981e8a39a3cccb8ea189a8afae530))
* add MCP server design section to architecture documentation ([be4f8ae](https://github.com/bcit-tlu/course-intelligence/commit/be4f8aead30a246616f25c425cb3cb604cf3b574))

## [0.10.4](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.3...backend-v0.10.4) (2026-08-12)


### Documentation

* clarify Helm release names vs workload names in deployment guide ([fc4d6a0](https://github.com/bcit-tlu/course-intelligence/commit/fc4d6a05991370dace2d8ff79306ccd805bead4b))

## [0.10.3](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.2...backend-v0.10.3) (2026-08-12)


### Documentation

* update project description from Dialog to Course Intelligence t… ([08ae342](https://github.com/bcit-tlu/course-intelligence/commit/08ae342a914e0dc3beea1063a4fc5a66009747df))
* update project description from Dialog to Course Intelligence throughout documentation ([1da1c0c](https://github.com/bcit-tlu/course-intelligence/commit/1da1c0c07bb840321893eb211b39eec67c9f6a4f))

## [0.10.2](https://github.com/bcit-tlu/course-intelligence/compare/backend-v0.10.1...backend-v0.10.2) (2026-08-12)


### Documentation

* update code references from dialog to course_intelligence in documentation and comments ([23a1ccc](https://github.com/bcit-tlu/course-intelligence/commit/23a1cccaaedfe50c406589e8b4c9c7060ec28c44))

## [0.10.1](https://github.com/bcit-tlu/dialog/compare/backend-v0.10.0...backend-v0.10.1) (2026-08-12)


### Documentation

* update architecture documentation with product component model … ([b370adb](https://github.com/bcit-tlu/dialog/commit/b370adbbae0e693f6598b8f37680ee753e21031c))
* update architecture documentation with product component model and naming conventions ([ca5aa59](https://github.com/bcit-tlu/dialog/commit/ca5aa590c255d6a14f1db5ab94135ebb65614a56))

## [0.10.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.9.1...backend-v0.10.0) (2026-08-10)


### Features

* 82 add user manual documentation page to the react frontend ([70104ed](https://github.com/bcit-tlu/dialog/commit/70104ed8e2a67bc3ace00a659be08ea0f6051fdf))


### Documentation

* add in-app user manual with markdown rendering ([ed4989e](https://github.com/bcit-tlu/dialog/commit/ed4989e0476ebe564272df9267d8422e68e15013))
* update project descriptions to reflect broader course processing scope ([41bfbfc](https://github.com/bcit-tlu/dialog/commit/41bfbfce870706f98ba59a584110a9d616d2525f))

## [0.9.1](https://github.com/bcit-tlu/dialog/compare/backend-v0.9.0...backend-v0.9.1) (2026-08-10)


### Documentation

* remove duplicate changelog entries and expand architecture docu… ([e1a5c04](https://github.com/bcit-tlu/dialog/commit/e1a5c043c37bb51ce4ea658d4a7ec6ed1026b1d5))
* remove duplicate changelog entries and expand architecture documentation ([5d77dc8](https://github.com/bcit-tlu/dialog/commit/5d77dc8a02a953e27f46637f36d5c19c38f13402))

## [0.9.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.8.2...backend-v0.9.0) (2026-08-06)


### Features

* add per-node progress tracking with current_step field ([5f12ea1](https://github.com/bcit-tlu/dialog/commit/5f12ea17f7f3c1584ade23d11049cd73f7fb4c27))
* add per-node progress tracking with current_step field ([2d68c78](https://github.com/bcit-tlu/dialog/commit/2d68c78e1e1c48185d64647ebbd177f0515bdfdb))

## [0.8.2](https://github.com/bcit-tlu/dialog/compare/backend-v0.8.1...backend-v0.8.2) (2026-08-06)


### Documentation

* update deployment guide to reflect Flux GitOps workflow ([336535c](https://github.com/bcit-tlu/dialog/commit/336535c22e4d6a0fbc83df7817b6bfa345578b7c))

## [0.8.1](https://github.com/bcit-tlu/dialog/compare/backend-v0.8.0...backend-v0.8.1) (2026-08-06)


### Bug Fixes

* delete old jobs entirely instead of blanking storage_key ([150437a](https://github.com/bcit-tlu/dialog/commit/150437aa378a89370df419a6a27bc608bb1d675e))

## [0.8.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.7.0...backend-v0.8.0) (2026-08-06)


### Features

* add Helm chart configuration for upload retention count ([c097e21](https://github.com/bcit-tlu/dialog/commit/c097e2133999c5cca1ecdeeb893860e2fd3421e3))

## [0.7.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.6.0...backend-v0.7.0) (2026-08-06)


### Features

* add configurable upload retention with automatic S3 cleanup ([5fb5ea1](https://github.com/bcit-tlu/dialog/commit/5fb5ea1edc037fd50bd97e1937409ffdd7c55053))
* add configurable upload retention with automatic S3 cleanup ([250ff6e](https://github.com/bcit-tlu/dialog/commit/250ff6ec507341e03f46cf4129f13f68d0204eab))

## [0.6.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.5.1...backend-v0.6.0) (2026-08-06)


### Features

* add generic directory parser with natural sorting and nested D2… ([04947c1](https://github.com/bcit-tlu/dialog/commit/04947c11771c8c9dff50793d58be498982f63c4c))
* add generic directory parser with natural sorting and nested D2L ToC support ([5c44e67](https://github.com/bcit-tlu/dialog/commit/5c44e672f650ca13df5facd7388e7bc72677efb2))

## [0.5.1](https://github.com/bcit-tlu/dialog/compare/backend-v0.5.0...backend-v0.5.1) (2026-08-05)


### Bug Fixes

* add LLM_MAX_TOKENS config to prevent truncated JSON responses ([b0e04e6](https://github.com/bcit-tlu/dialog/commit/b0e04e65dd9626ca966f41b376545de7284ccb30))

## [0.5.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.4.0...backend-v0.5.0) (2026-08-05)


### Features

* add OLLAMA_MODEL config and configmap checksum annotations ([4e86a42](https://github.com/bcit-tlu/dialog/commit/4e86a4279226b2fe0e30c2ff15274de77d7f91b1))
* add OLLAMA_MODEL config and configmap checksum annotations to force pod restarts on config changes ([a839669](https://github.com/bcit-tlu/dialog/commit/a839669a7733195756a38d0313e15a720521fb20))
* Merge pull request [#62](https://github.com/bcit-tlu/dialog/issues/62) from bcit-tlu/61-llm-provider-integration-plan ([4e86a42](https://github.com/bcit-tlu/dialog/commit/4e86a4279226b2fe0e30c2ff15274de77d7f91b1))

## [0.4.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.3.0...backend-v0.4.0) (2026-07-31)


### Features

* add 120 second timeout to minio bucket creation job ([bf00b41](https://github.com/bcit-tlu/dialog/commit/bf00b4136ebcf1ca13ccd0bd0a317436864db49c))

## [0.3.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.2.0...backend-v0.3.0) (2026-07-30)


### Features

* add nodeSelector, tolerations, and affinity support for postgres, redis, and minio deployments ([056909d](https://github.com/bcit-tlu/dialog/commit/056909db095d6b85c4cf7ada47ecb1094085f54c))

## [0.2.0](https://github.com/bcit-tlu/dialog/compare/backend-v0.1.3...backend-v0.2.0) (2026-07-30)


### Features

* add job listing endpoint with tenant filtering and history UI ([3178f19](https://github.com/bcit-tlu/dialog/commit/3178f19344a90801b983fec4cb3f9d0714d51e56))
* add job listing endpoint with tenant filtering and history UI ([48d6749](https://github.com/bcit-tlu/dialog/commit/48d6749bcdccb4795f7ea9eb97295fcd33677674))
* Merge pull request [#55](https://github.com/bcit-tlu/dialog/issues/55) from bcit-tlu/54-job-discovery-reconnection ([3178f19](https://github.com/bcit-tlu/dialog/commit/3178f19344a90801b983fec4cb3f9d0714d51e56))

## [0.1.3](https://github.com/bcit-tlu/dialog/compare/backend-v0.1.2...backend-v0.1.3) (2026-07-29)


### Bug Fixes

* opt in to nginx local resolvers entrypoint in frontend chart ([84f3305](https://github.com/bcit-tlu/dialog/commit/84f330559d0be411cb3697e20dabb7700321aa91))

## [0.1.2](https://github.com/bcit-tlu/dialog/compare/backend-v0.1.1...backend-v0.1.2) (2026-07-29)


### Bug Fixes

* Merge pull request [#49](https://github.com/bcit-tlu/dialog/issues/49) from bcit-tlu/48-frontend-nginx-resolver-and-backend-llm-secret-reference ([a09e8de](https://github.com/bcit-tlu/dialog/commit/a09e8deafe2d7594835106c92cce1f0e6a0bc50d))
* replace hardcoded NGINX_DNS_RESOLVER with NGINX_LOCAL_RESOLVERS ([a09e8de](https://github.com/bcit-tlu/dialog/commit/a09e8deafe2d7594835106c92cce1f0e6a0bc50d))

## [0.1.1](https://github.com/bcit-tlu/dialog/compare/backend-v0.1.0...backend-v0.1.1) (2026-07-29)


### Bug Fixes

* **frontend:** use generic examples for learning objectives placeholder ([b5aaa2c](https://github.com/bcit-tlu/dialog/commit/b5aaa2cd6f1c84c1bf3b405c14bd4c74c7f29a61))
* **frontend:** use generic examples for learning objectives placeholder ([b5aaa2c](https://github.com/bcit-tlu/dialog/commit/b5aaa2cd6f1c84c1bf3b405c14bd4c74c7f29a61))
