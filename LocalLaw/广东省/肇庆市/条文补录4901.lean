import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十九条（节选）　燃气经营企业应当在经营场所公开燃气价格及收费清单，公示收费项目、项目内容、收费标准、计价单位、收费依据、定价方式、举报电话等，不得收取未予公示的费用。
先义务后禁止分句核对
-/
def check_bffdb70d1a41_19 : Rule :=
  ⟨⟨"燃气经营企业", .must, "在经营场所公开燃气价格及收费清单，公示收费项目、项目内容、收费标准、计价单位、收费依据、定价方式、举报电话等"⟩, ⟨"燃气经营企业", .mustNot, "收取未予公示的费用"⟩⟩
theorem rule_bffdb70d1a41_19 (e : Evidence) :
    review check_bffdb70d1a41_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bffdb70d1a41_19.first = .yes ∧ e.happened true check_bffdb70d1a41_19.first = desired .must) ∧
      (e.applies false check_bffdb70d1a41_19.second = .yes ∧ e.happened false check_bffdb70d1a41_19.second = desired .mustNot) :=
  both_iff check_bffdb70d1a41_19 e
example : tests check_bffdb70d1a41_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
