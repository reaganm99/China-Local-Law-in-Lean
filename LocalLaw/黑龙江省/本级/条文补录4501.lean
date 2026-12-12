import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第十二条（节选）　县级以上人民政府测绘地理信息主管部门会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_e6885318f8d5_12 : Rule := ⟨"县级以上人民政府测绘地理信息主管部门会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_e6885318f8d5_12 (e : Evidence) : review check_e6885318f8d5_12 e = .met ↔ inOrder check_e6885318f8d5_12 e :=
  ordered_iff check_e6885318f8d5_12 e
example : tests check_e6885318f8d5_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十五条（节选）　预防保护区和治理利用区的具体范围，由沙化土地所在地区县级以上人民政府逐级报省人民政府批准后公布。
报批后单项程序核对
-/
def check_f772b2d3d01d_15 : Rule := ⟨"预防保护区和治理利用区的具体范围，由沙化土地所在地区县级以上人民政府逐级", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_f772b2d3d01d_15 (e : Evidence) : review check_f772b2d3d01d_15 e = .met ↔ inOrder check_f772b2d3d01d_15 e :=
  ordered_iff check_f772b2d3d01d_15 e
example : tests check_f772b2d3d01d_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
