# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

 - `DUPLO_CI=circleci` is set by the executor, `install`, `setup` and the update scripts, so duploctl sends `X-Duplo-CI` ([DUPLO-45208](https://app.clickup.com/t/8655600/DUPLO-45208))
 - `setup` takes a `waf` parameter (env var name, default `DUPLO_WAF`) for the secret sent as `X-Duplo-Waf`
 - `install` upgrades to the requested duploctl version even when one is preinstalled; `latest` always upgrades
 - `update_image` and `update_services` jobs run `install` first and take a `version` parameter (default `latest`)
 - executor image build pins duploctl 0.4.5 (was 0.2.30)
 - aws jit step
 - a base and aws executor image preinstalled with duploctl
