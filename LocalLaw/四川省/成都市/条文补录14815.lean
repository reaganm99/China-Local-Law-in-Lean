import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十四条（节选）　市和区(市)县相关部门、群团组织应当开展多种形式的送就业岗位、送技能培训、送创业项目等就业巡回服务活动。
机构身份与应办事项记录
-/
def check_b038cac912cf_44 : Rule :=
  ⟨"市和区(市)县相关部门、群团组织", "开展多种形式的送就业岗位、送技能培训、送创业项目等就业巡回服务活动", .duty⟩
theorem rule_b038cac912cf_44 (e : Evidence) :
    review check_b038cac912cf_44 e = finding check_b038cac912cf_44.role true ↔ e.sameCase = true ∧
    e.identity check_b038cac912cf_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b038cac912cf_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b038cac912cf_44.office check_b038cac912cf_44.remit = .yes :=
  seen_iff check_b038cac912cf_44 e
example : tests check_b038cac912cf_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七条（节选）　社区发展治理部门负责建立健全公开透明、开放参与、信用为本的物业管理联动机制，指导建立基层党组织领导下，多方主体共同参与的治理构架。
机构身份与职责记录
-/
def check_82d30cd49249_7 : Rule :=
  ⟨"社区发展治理部门", "建立健全公开透明、开放参与、信用为本的物业管理联动机制，指导建立基层党组织领导下，多方主体共同参与的治理构架", .responsible⟩
theorem rule_82d30cd49249_7 (e : Evidence) :
    review check_82d30cd49249_7 e = finding check_82d30cd49249_7.role true ↔ e.sameCase = true ∧
    e.identity check_82d30cd49249_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_82d30cd49249_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_82d30cd49249_7.office check_82d30cd49249_7.remit = .yes :=
  seen_iff check_82d30cd49249_7 e
example : tests check_82d30cd49249_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
