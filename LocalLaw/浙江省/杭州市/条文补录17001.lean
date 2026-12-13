import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十五条（节选）　在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，建设单位应当持建设项目批准、核准、备案文件向市、县（市）人民政府城乡规划主管部门提出建设用地规划许可申请，市、县（市）人民政府城乡规划主管部门依据控制性详细规划和相关规划，核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证。
同一主体整组行为的履行义务
-/
def check_6e1d1f706004_25 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目", "建设单位", "", "持建设项目批准、核准、备案文件向市、县（市）人民政府城乡规划主管部门提出建设用地规划许可申请，市、县（市）人民政府城乡规划主管部门依据控制性详细规划和相关规划，核定建设用地的位置、面积、允许建设的范围，核发建设用地规划许可证", .duty⟩
theorem rule_6e1d1f706004_25 (e : Evidence) :
    review check_6e1d1f706004_25 e = outcome check_6e1d1f706004_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e1d1f706004_25.context = .yes ∧ e.party check_6e1d1f706004_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e1d1f706004_25.action = .yes ∧ qualification check_6e1d1f706004_25 e = .yes :=
  review_iff check_6e1d1f706004_25 e
example : tests check_6e1d1f706004_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十条（节选）　区、县（市）人民政府应当根据布局规划和规范，负责急救点的建设。
同一主体整组行为的履行义务
-/
def check_599f0ad5879f_10 : Rule :=
  ⟨"本条适用范围与共同条件", "区、县（市）人民政府", "", "根据布局规划和规范，负责急救点的建设", .duty⟩
theorem rule_599f0ad5879f_10 (e : Evidence) :
    review check_599f0ad5879f_10 e = outcome check_599f0ad5879f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_599f0ad5879f_10.context = .yes ∧ e.party check_599f0ad5879f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599f0ad5879f_10.action = .yes ∧ qualification check_599f0ad5879f_10 e = .yes :=
  review_iff check_599f0ad5879f_10 e
example : tests check_599f0ad5879f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十条（节选）　急救中心应当在接收完呼救信息后一分钟内发出调度指令，并对伤病员或者现场其他人员给予必要的急救指导。
同一主体整组行为的履行义务
-/
def check_599f0ad5879f_20 : Rule :=
  ⟨"本条适用范围与共同条件", "急救中心", "", "在接收完呼救信息后一分钟内发出调度指令，并对伤病员或者现场其他人员给予必要的急救指导", .duty⟩
theorem rule_599f0ad5879f_20 (e : Evidence) :
    review check_599f0ad5879f_20 e = outcome check_599f0ad5879f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_599f0ad5879f_20.context = .yes ∧ e.party check_599f0ad5879f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599f0ad5879f_20.action = .yes ∧ qualification check_599f0ad5879f_20 e = .yes :=
  review_iff check_599f0ad5879f_20 e
example : tests check_599f0ad5879f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
