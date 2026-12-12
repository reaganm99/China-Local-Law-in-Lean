import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第六条（节选）　市、县（区）城市市容环境卫生主管部门应当会同规划等部门，根据漯河市国土空间总体规划，编制城市市容和环境卫生专项规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_b10c271d7b12_6 : Rule := ⟨"市、县（区）城市市容环境卫生主管部门应当会同规划等部门，根据漯河市国土空间总体规划，编制城市市容和环境卫生专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_b10c271d7b12_6 (e : Evidence) : review check_b10c271d7b12_6 e = .met ↔ inOrder check_b10c271d7b12_6 e :=
  ordered_iff check_b10c271d7b12_6 e
example : tests check_b10c271d7b12_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十五条（节选）　水行政主管部门拟定河湖名录，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_dca7a61bd553_15 : Rule := ⟨"水行政主管部门拟定河湖名录，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_dca7a61bd553_15 (e : Evidence) : review check_dca7a61bd553_15 e = .met ↔ inOrder check_dca7a61bd553_15 e :=
  ordered_iff check_dca7a61bd553_15 e
example : tests check_dca7a61bd553_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
