import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十三条（节选）　国家机关、人民团体、企业事业单位、社会组织应当将文明行为规范纳入本单位职业规范要求，加强工作人员文明行为教育，将文明行为规范列入工作人员入职培训的内容。教育主管部门和学校应当以立德树人为根本，将文明行为规范纳入教育内容，提高学生文明素养，促进学生德、智、体、美、劳全面发展。
两项义务分句核对
-/
def check_d797307f3cdf_23 : Rule :=
  ⟨⟨"国家机关、人民团体、企业事业单位、社会组织", .must, "将文明行为规范纳入本单位职业规范要求，加强工作人员文明行为教育，将文明行为规范列入工作人员入职培训的内容"⟩, ⟨"教育主管部门和学校", .must, "以立德树人为根本，将文明行为规范纳入教育内容，提高学生文明素养，促进学生德、智、体、美、劳全面发展"⟩⟩
theorem rule_d797307f3cdf_23 (e : Evidence) :
    review check_d797307f3cdf_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d797307f3cdf_23.first = .yes ∧ e.happened true check_d797307f3cdf_23.first = desired .must) ∧
      (e.applies false check_d797307f3cdf_23.second = .yes ∧ e.happened false check_d797307f3cdf_23.second = desired .must) :=
  both_iff check_d797307f3cdf_23 e
example : tests check_d797307f3cdf_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
