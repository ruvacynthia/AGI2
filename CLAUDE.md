# AGI Homework 2 — Agent Team Configuration

## Project
Proving and formally verifying the n=1 case of the Jacobian Conjecture.

## Working Directory
All files go in: C:\Users\Ruvarashe\Homework2AGI\

## Agent Team (for Part 3c)

### Algebraist Agent
**Role:** Polynomial degree theory expert
**Task:** Draft the Lean 4 proof using degree-theoretic arguments
**Approach:** 
- f'(x) = c (nonzero) ⟹ natDegree(f') = 0
- natDegree(f) = natDegree(f') + 1 = 1
- degree-1 polynomial is a bijection

### Analyst Agent
**Role:** Complex analysis expert  
**Task:** Provide alternative proof via inverse function theorem
**Approach:**
- f'(x) = c ≠ 0 everywhere ⟹ f is locally invertible everywhere
- A polynomial of degree 1 is globally bijective
- Document why n≥2 case fails (lack of global-to-local lifting)

### Lean Prover Agent
**Role:** Formal verification specialist
**Task:** Compile and fix Lean 4 code using numina-lean-agent
**Tool:** lean binary (from numina-lean-agent installation or elan)
**Verify:** lean problem.lean, lean proof.lean (no sorry, no extra axioms)

### Reviewer Agent
**Role:** Back-translation and equivalence checker
**Task:** 
1. Remove comments from compiled Lean files
2. Back-translate Lean to natural language
3. Save as problem.lean-nl.txt and proof.lean-nl.txt
4. Check mathematical equivalence with original .txt files

## Files to Produce
- problem.txt ✓ (done)
- proof.txt (from GPT — user creates manually)
- problem.lean (agent team produces)
- problem.lean-nl.txt (Reviewer agent produces)
- proof.lean (agent team produces, no sorry)
- proof.lean-nl.txt (Reviewer agent produces)

## Lean Key Facts
- Mathlib lemma: Polynomial.natDegree_C
- Mathlib lemma: Polynomial.natDegree_derivative  
- Search: https://loogle.lean-lang.org
- Online checker: https://live.lean-lang.org
