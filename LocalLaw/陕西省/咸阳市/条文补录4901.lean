import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第九条（节选）　市、县（市、区）人民政府及有关部门应当坚持权利平等、机会平等、规则平等的原则，平等保护各类市场主体，不得制定或者实施歧视性政策。
先义务后禁止分句核对
-/
def check_5ba6611f49a4_9 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及有关部门", .must, "坚持权利平等、机会平等、规则平等的原则，平等保护各类市场主体"⟩, ⟨"市、县（市、区）人民政府及有关部门", .mustNot, "制定或者实施歧视性政策"⟩⟩
theorem rule_5ba6611f49a4_9 (e : Evidence) :
    review check_5ba6611f49a4_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5ba6611f49a4_9.first = .yes ∧ e.happened true check_5ba6611f49a4_9.first = desired .must) ∧
      (e.applies false check_5ba6611f49a4_9.second = .yes ∧ e.happened false check_5ba6611f49a4_9.second = desired .mustNot) :=
  both_iff check_5ba6611f49a4_9 e
example : tests check_5ba6611f49a4_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
