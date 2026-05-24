#!/usr/bin/env node
import { existsSync, readFileSync } from 'node:fs';
import { join, resolve } from 'node:path';

const root = resolve(new URL('..', import.meta.url).pathname);

const required = [
  'README.md',
  'LICENSE',
  'SECURITY.md',
  'TRUST.md',
  'VERIFY_BEFORE_INSTALL.md',
  'install.sh',
  'skills/failure-loop-breaker/SKILL.md',
  'rules/failure-loop-breaker.md',
  'templates/AGENTS.failure-loop-breaker.md',
  'trust/agent-failure-loop-breaker.trust.json',
];

const failures = [];

for (const rel of required) {
  if (!existsSync(join(root, rel))) failures.push(`missing ${rel}`);
}

const skill = readFileSync(join(root, 'skills/failure-loop-breaker/SKILL.md'), 'utf8');
for (const phrase of ['rejected corpus', 'red gate', 'blind validation', 'same defect class appears twice']) {
  if (!skill.toLowerCase().includes(phrase)) failures.push(`skill missing phrase: ${phrase}`);
}

const trust = JSON.parse(readFileSync(join(root, 'trust/agent-failure-loop-breaker.trust.json'), 'utf8'));
if (trust.requires_api_keys !== false) failures.push('trust manifest must declare requires_api_keys=false');
if (trust.requires_sudo !== false) failures.push('trust manifest must declare requires_sudo=false');
if (!Array.isArray(trust.writes) || trust.writes.length < 5) failures.push('trust manifest writes list is too small');

if (failures.length) {
  console.error(JSON.stringify({ ok: false, failures }, null, 2));
  process.exit(1);
}

console.log(JSON.stringify({ ok: true, checked: required.length, skill: 'failure-loop-breaker' }, null, 2));

