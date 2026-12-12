import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十三条（节选）　市、县（市、区）人民政府、有关部门应当根据气象灾害防御规划，结合气象灾害特点和可能造成的危害，组织气象主管机构和有关部门制定气象灾害应急预案，报上一级人民政府、有关部门备案，向社会公布，并定期开展气象灾害应急演练，提高应急救援能力。教育、自然资源、生态环境、住建、交通运输、水利、农业农村、文旅广电、应急等有关部门应当将本部门的应急预案与本级人民政府气象灾害应急预案相衔接，分灾种、分等级制定基于气象灾害预警信息的应对措施。
两项义务分句核对
-/
def check_fb081004fcea_13 : Rule :=
  ⟨⟨"市、县（市、区）人民政府、有关部门", .must, "根据气象灾害防御规划，结合气象灾害特点和可能造成的危害，组织气象主管机构和有关部门制定气象灾害应急预案，报上一级人民政府、有关部门备案，向社会公布，并定期开展气象灾害应急演练，提高应急救援能力"⟩, ⟨"教育、自然资源、生态环境、住建、交通运输、水利、农业农村、文旅广电、应急等有关部门", .must, "将本部门的应急预案与本级人民政府气象灾害应急预案相衔接，分灾种、分等级制定基于气象灾害预警信息的应对措施"⟩⟩
theorem rule_fb081004fcea_13 (e : Evidence) :
    review check_fb081004fcea_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fb081004fcea_13.first = .yes ∧ e.happened true check_fb081004fcea_13.first = desired .must) ∧
      (e.applies false check_fb081004fcea_13.second = .yes ∧ e.happened false check_fb081004fcea_13.second = desired .must) :=
  both_iff check_fb081004fcea_13 e
example : tests check_fb081004fcea_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
