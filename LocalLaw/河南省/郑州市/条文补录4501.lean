import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第六条（节选）　市、县（市）、上街区市容和环境卫生行政主管部门应当会同自然资源和规划部门，根据国土空间规划，编制本地区的市容和环境卫生专项规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_6c397e3ba8c3_6 : Rule := ⟨"市、县（市）、上街区市容和环境卫生行政主管部门应当会同自然资源和规划部门，根据国土空间规划，编制本地区的市容和环境卫生专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_6c397e3ba8c3_6 (e : Evidence) : review check_6c397e3ba8c3_6 e = .met ↔ inOrder check_6c397e3ba8c3_6 e :=
  ordered_iff check_6c397e3ba8c3_6 e
example : tests check_6c397e3ba8c3_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第五条（节选）　市、县（市）、上街区房地产行政主管部门应当会同有关部门，根据房地产开发规划和年度建设用地计划，制定房地产开发年度计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_5ff23682b654_5 : Rule := ⟨"市、县（市）、上街区房地产行政主管部门应当会同有关部门，根据房地产开发规划和年度建设用地计划，制定房地产开发年度计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_5ff23682b654_5 (e : Evidence) : review check_5ff23682b654_5 e = .met ↔ inOrder check_5ff23682b654_5 e :=
  ordered_iff check_5ff23682b654_5 e
example : tests check_5ff23682b654_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十二条（节选）　列入名录的湿地应当划定保护范围，由市林业行政部门会同有关部门按照规定的标准和规范进行划定，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_2f7b9219ebfa_22 : Rule := ⟨"列入名录的湿地应当划定保护范围，由市林业行政部门会同有关部门按照规定的标准和规范进行划定，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_2f7b9219ebfa_22 (e : Evidence) : review check_2f7b9219ebfa_22 e = .met ↔ inOrder check_2f7b9219ebfa_22 e :=
  ordered_iff check_2f7b9219ebfa_22 e
example : tests check_2f7b9219ebfa_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第六条（节选）　燃气发展规划由市、县（市、区）燃气行政主管部门、城乡规划行政主管部门会同有关部门依据城市总体规划编制，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_c436ee3d9097_6 : Rule := ⟨"燃气发展规划由市、县（市、区）燃气行政主管部门、城乡规划行政主管部门会同有关部门依据城市总体规划编制，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_c436ee3d9097_6 (e : Evidence) : review check_c436ee3d9097_6 e = .met ↔ inOrder check_c436ee3d9097_6 e :=
  ordered_iff check_c436ee3d9097_6 e
example : tests check_c436ee3d9097_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
