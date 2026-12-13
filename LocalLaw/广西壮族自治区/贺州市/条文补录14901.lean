import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第六条（节选）　市、县（区）人民政府城市管理主管部门应当与市场监督管理、行政审批、公安、交通运输等主管部门建立户外广告设置信息共享和联动协作机制，及时互通许可、备案、监督检查等信息，协同开展监督管理工作。
明示主体的整句履行义务
-/
def check_dbce7bd39cdd_6 : Rule :=
  ⟨"市、县（区）人民政府城市管理主管部门", "市、县（区）人民政府城市管理主管部门", "", "与市场监督管理、行政审批、公安、交通运输等主管部门建立户外广告设置信息共享和联动协作机制，及时互通许可、备案、监督检查等信息，协同开展监督管理工作", .duty⟩
theorem rule_dbce7bd39cdd_6 (e : Evidence) :
    review check_dbce7bd39cdd_6 e = outcome check_dbce7bd39cdd_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbce7bd39cdd_6.context = .yes ∧ e.party check_dbce7bd39cdd_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbce7bd39cdd_6.action = .yes ∧ qualification check_dbce7bd39cdd_6 e = .yes :=
  review_iff check_dbce7bd39cdd_6 e
example : tests check_dbce7bd39cdd_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十五条（节选）　保护范围内的单位和个人应当按照有关消防要求做好消防安全工作。
明示主体的整句履行义务
-/
def check_ce885d2d1320_25 : Rule :=
  ⟨"保护范围内的单位和个人", "保护范围内的单位和个人", "", "按照有关消防要求做好消防安全工作", .duty⟩
theorem rule_ce885d2d1320_25 (e : Evidence) :
    review check_ce885d2d1320_25 e = outcome check_ce885d2d1320_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce885d2d1320_25.context = .yes ∧ e.party check_ce885d2d1320_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce885d2d1320_25.action = .yes ∧ qualification check_ce885d2d1320_25 e = .yes :=
  review_iff check_ce885d2d1320_25 e
example : tests check_ce885d2d1320_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
