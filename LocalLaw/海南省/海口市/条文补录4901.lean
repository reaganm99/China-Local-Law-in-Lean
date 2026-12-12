import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十五条（节选）　市人大常委会办事机构、工作机构或者有关机关、组织应当在当年年底前分别将代表建议、批评和意见办理情况向市人大常委会报告；市人大常委会应当将本年度的办理情况的报告印发下一年度召开的市人民代表大会会议。
两项义务分句核对
-/
def check_d452c2f4128a_25 : Rule :=
  ⟨⟨"市人大常委会办事机构、工作机构或者有关机关、组织", .must, "在当年年底前分别将代表建议、批评和意见办理情况向市人大常委会报告"⟩, ⟨"市人大常委会", .must, "将本年度的办理情况的报告印发下一年度召开的市人民代表大会会议"⟩⟩
theorem rule_d452c2f4128a_25 (e : Evidence) :
    review check_d452c2f4128a_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d452c2f4128a_25.first = .yes ∧ e.happened true check_d452c2f4128a_25.first = desired .must) ∧
      (e.applies false check_d452c2f4128a_25.second = .yes ∧ e.happened false check_d452c2f4128a_25.second = desired .must) :=
  both_iff check_d452c2f4128a_25 e
example : tests check_d452c2f4128a_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
