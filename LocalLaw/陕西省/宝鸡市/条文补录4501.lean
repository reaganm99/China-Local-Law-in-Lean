import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第六条（节选）　市、县（区）市容环卫行政主管部门会同有关单位，根据国土空间总体规划、城市总体规划，以及国家规定的城市容貌、城市环境卫生和文明城市等标准，结合本地实际，编制市容环卫专项规划和年度建设计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_17caea9dfeb5_6 : Rule := ⟨"市、县（区）市容环卫行政主管部门会同有关单位，根据国土空间总体规划、城市总体规划，以及国家规定的城市容貌、城市环境卫生和文明城市等标准，结合本地实际，编制市容环卫专项规划和年度建设计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_17caea9dfeb5_6 (e : Evidence) : review check_17caea9dfeb5_6 e = .met ↔ inOrder check_17caea9dfeb5_6 e :=
  ordered_iff check_17caea9dfeb5_6 e
example : tests check_17caea9dfeb5_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
