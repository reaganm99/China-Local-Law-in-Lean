import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第七条（节选）　机关应当在文明行为促进活动中发挥示范作用。企业事业单位、社会团体、其他组织和个人应当参与文明行为促进活动。
两项义务分句核对
-/
def check_f0eecf66679a_7 : Rule :=
  ⟨⟨"机关", .must, "在文明行为促进活动中发挥示范作用"⟩, ⟨"企业事业单位、社会团体、其他组织和个人", .must, "参与文明行为促进活动"⟩⟩
theorem rule_f0eecf66679a_7 (e : Evidence) :
    review check_f0eecf66679a_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f0eecf66679a_7.first = .yes ∧ e.happened true check_f0eecf66679a_7.first = desired .must) ∧
      (e.applies false check_f0eecf66679a_7.second = .yes ∧ e.happened false check_f0eecf66679a_7.second = desired .must) :=
  both_iff check_f0eecf66679a_7 e
example : tests check_f0eecf66679a_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
