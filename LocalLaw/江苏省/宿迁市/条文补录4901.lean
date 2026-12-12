import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第八条（节选）　施工单位应当制定并落实具体的施工扬尘污染防治实施方案，将扬尘污染防治费用用于扬尘污染防护用具及设施的采购和更新、施工扬尘条件的改善等，不得挪作他用。
先义务后禁止分句核对
-/
def check_b1c05b6a9296_8 : Rule :=
  ⟨⟨"施工单位", .must, "制定并落实具体的施工扬尘污染防治实施方案，将扬尘污染防治费用用于扬尘污染防护用具及设施的采购和更新、施工扬尘条件的改善等"⟩, ⟨"施工单位", .mustNot, "挪作他用"⟩⟩
theorem rule_b1c05b6a9296_8 (e : Evidence) :
    review check_b1c05b6a9296_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b1c05b6a9296_8.first = .yes ∧ e.happened true check_b1c05b6a9296_8.first = desired .must) ∧
      (e.applies false check_b1c05b6a9296_8.second = .yes ∧ e.happened false check_b1c05b6a9296_8.second = desired .mustNot) :=
  both_iff check_b1c05b6a9296_8 e
example : tests check_b1c05b6a9296_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
