import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第八条（节选）　市人民政府设立历史文化名城保护专家库，专家库由历史、文化、规划、建筑、文物、非遗、土地、社会、经济、法律和国际交流等领域专家组成，负责历史文化名城保护重大事项、重大政策措施论证或者评审，并提供咨询意见。
分句明示机构与承办事项
-/
def check_c36883064121_8 : Rule :=
  ⟨"市人民政府", "设立历史文化名城保护专家库，专家库由历史、文化、规划、建筑、文物、非遗、土地、社会、经济、法律和国际交流等领域专家组成，负责历史文化名城保护重大事项、重大政策措施论证或者评审，并提供咨询意见", .responsible⟩
theorem rule_c36883064121_8 (e : Evidence) :
    review check_c36883064121_8 e = finding check_c36883064121_8.role true ↔ e.sameCase = true ∧
    e.identity check_c36883064121_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c36883064121_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c36883064121_8.office check_c36883064121_8.remit = .yes :=
  seen_iff check_c36883064121_8 e
example : tests check_c36883064121_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内生物多样性保护工作，建立生物多样性保护与乡村振兴相结合，与经济建设、生态文明建设相适应的机制，开展生物多样性保护宣传教育，加强生态环境保护和污染防治，防止生态破坏和环境污染造成生物多样性危害。
分句明示机构与承办事项
-/
def check_6de722df97af_5 : Rule :=
  ⟨"市、县（区）人民政府", "负责本行政区域内生物多样性保护工作，建立生物多样性保护与乡村振兴相结合，与经济建设、生态文明建设相适应的机制，开展生物多样性保护宣传教育，加强生态环境保护和污染防治，防止生态破坏和环境污染造成生物多样性危害", .responsible⟩
theorem rule_6de722df97af_5 (e : Evidence) :
    review check_6de722df97af_5 e = finding check_6de722df97af_5.role true ↔ e.sameCase = true ∧
    e.identity check_6de722df97af_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6de722df97af_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6de722df97af_5.office check_6de722df97af_5.remit = .yes :=
  seen_iff check_6de722df97af_5 e
example : tests check_6de722df97af_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
