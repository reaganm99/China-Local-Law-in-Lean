import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十四条（节选）　在大足石刻保护范围内不得举办大型群众性活动。
单项禁止记录核对
-/
def check_b84bd87824c1_24 : Rule :=
  ⟨"在大足石刻保护范围内", ["不得举办大型群众性活动"]⟩
theorem rule_b84bd87824c1_24 (e : Evidence) :
    (review check_b84bd87824c1_24 e = .noneOccurred ↔
      check_b84bd87824c1_24.prohibitions ≠ [] ∧ e.scope check_b84bd87824c1_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b84bd87824c1_24.prohibitions, e.occurred s = .no) ∧
    (review check_b84bd87824c1_24 e = .prohibitedSeen ↔
      check_b84bd87824c1_24.prohibitions ≠ [] ∧ e.scope check_b84bd87824c1_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b84bd87824c1_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_b84bd87824c1_24 e
example : tests check_b84bd87824c1_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十九条（节选）　森林防火期内，在森林防火区禁止野外用火。
单项禁止记录核对
-/
def check_d4537728a74d_29 : Rule :=
  ⟨"森林防火期内，在森林防火区", ["禁止野外用火"]⟩
theorem rule_d4537728a74d_29 (e : Evidence) :
    (review check_d4537728a74d_29 e = .noneOccurred ↔
      check_d4537728a74d_29.prohibitions ≠ [] ∧ e.scope check_d4537728a74d_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d4537728a74d_29.prohibitions, e.occurred s = .no) ∧
    (review check_d4537728a74d_29 e = .prohibitedSeen ↔
      check_d4537728a74d_29.prohibitions ≠ [] ∧ e.scope check_d4537728a74d_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d4537728a74d_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_d4537728a74d_29 e
example : tests check_d4537728a74d_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
