import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十一条（节选）　在城市公共供水管网覆盖范围内，城市公共供水能力能够满足需要的，除法律、法规允许的地下取水工程之外，禁止新建、改建、扩建自备水源。
单项禁止记录核对
-/
def check_32a51c9df1f8_21 : Rule :=
  ⟨"在城市公共供水管网覆盖范围内，城市公共供水能力能够满足需要的，除法律、法规允许的地下取水工程之外，", ["禁止新建、改建、扩建自备水源"]⟩
theorem rule_32a51c9df1f8_21 (e : Evidence) :
    (review check_32a51c9df1f8_21 e = .noneOccurred ↔
      check_32a51c9df1f8_21.prohibitions ≠ [] ∧ e.scope check_32a51c9df1f8_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_32a51c9df1f8_21.prohibitions, e.occurred s = .no) ∧
    (review check_32a51c9df1f8_21 e = .prohibitedSeen ↔
      check_32a51c9df1f8_21.prohibitions ≠ [] ∧ e.scope check_32a51c9df1f8_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_32a51c9df1f8_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_32a51c9df1f8_21 e
example : tests check_32a51c9df1f8_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
