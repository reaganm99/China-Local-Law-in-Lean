import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第二十二条（节选）　市城乡规划主管部门应当推行规划行政审批与技术审查分离制度，加强规划管理政策研究和规划管理系统信息化建设，建立电子报建审查平台，提高城乡规划管理工作效能。市城乡规划主管部门应当依据国家有关规范，结合厦门市实际，制定城乡规划管理技术规定，报市人民政府批准。
两项义务分句核对
-/
def check_480b70ef33e5_22 : Rule :=
  ⟨⟨"市城乡规划主管部门", .must, "推行规划行政审批与技术审查分离制度，加强规划管理政策研究和规划管理系统信息化建设，建立电子报建审查平台，提高城乡规划管理工作效能"⟩, ⟨"市城乡规划主管部门", .must, "依据国家有关规范，结合厦门市实际，制定城乡规划管理技术规定，报市人民政府批准"⟩⟩
theorem rule_480b70ef33e5_22 (e : Evidence) :
    review check_480b70ef33e5_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_480b70ef33e5_22.first = .yes ∧ e.happened true check_480b70ef33e5_22.first = desired .must) ∧
      (e.applies false check_480b70ef33e5_22.second = .yes ∧ e.happened false check_480b70ef33e5_22.second = desired .must) :=
  both_iff check_480b70ef33e5_22 e
example : tests check_480b70ef33e5_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
