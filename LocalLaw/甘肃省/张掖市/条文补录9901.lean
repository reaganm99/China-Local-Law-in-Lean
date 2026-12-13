import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十九条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织开展行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批等业务，可以向信用服务机构购买社会信用咨询、社会信用评价等信用服务产品。
可选行为记录
-/
def check_409d5a319aa2_49 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织开展行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批等业务，", "向信用服务机构购买社会信用咨询、社会信用评价等信用服务产品", .ordinary⟩
theorem rule_409d5a319aa2_49 (e : Evidence) :
    (review check_409d5a319aa2_49 e = success check_409d5a319aa2_49.mode ↔
      e.scope check_409d5a319aa2_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_409d5a319aa2_49 e = .yes ∧ e.actionRecord check_409d5a319aa2_49.action = .yes) ∧
    (review check_409d5a319aa2_49 e = .unused ↔
      e.scope check_409d5a319aa2_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_409d5a319aa2_49 e, unused_iff check_409d5a319aa2_49 e⟩
example : tests check_409d5a319aa2_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
