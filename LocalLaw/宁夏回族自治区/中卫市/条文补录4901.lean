import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第六条（节选）　国家机关、社会团体、企事业单位和其他组织应当结合实际开展文明行为促进工作。国家工作人员应当在遵守文明行为规范中发挥表率作用。
两项义务分句核对
-/
def check_3f5cbf1f075b_6 : Rule :=
  ⟨⟨"国家机关、社会团体、企事业单位和其他组织", .must, "结合实际开展文明行为促进工作"⟩, ⟨"国家工作人员", .must, "在遵守文明行为规范中发挥表率作用"⟩⟩
theorem rule_3f5cbf1f075b_6 (e : Evidence) :
    review check_3f5cbf1f075b_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3f5cbf1f075b_6.first = .yes ∧ e.happened true check_3f5cbf1f075b_6.first = desired .must) ∧
      (e.applies false check_3f5cbf1f075b_6.second = .yes ∧ e.happened false check_3f5cbf1f075b_6.second = desired .must) :=
  both_iff check_3f5cbf1f075b_6 e
example : tests check_3f5cbf1f075b_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
