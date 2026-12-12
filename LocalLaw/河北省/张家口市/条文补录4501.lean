import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第六条（节选）　市容环境卫生主管部门根据城市总体规划，依法组织编制城市市容和环境卫生专业规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_7241e41a0088_6 : Rule := ⟨"市容环境卫生主管部门根据城市总体规划，依法组织编制城市市容和环境卫生专业规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_7241e41a0088_6 (e : Evidence) : review check_7241e41a0088_6 e = .met ↔ inOrder check_7241e41a0088_6 e :=
  ordered_iff check_7241e41a0088_6 e
example : tests check_7241e41a0088_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十条（节选）　河道和水库名录由市、县级人民政府水行政主管部门依据本省编制标准拟定，经上一级水行政主管部门审查，报本级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_2d43a677dec4_10 : Rule := ⟨"河道和水库名录由市、县级人民政府水行政主管部门依据本省编制标准拟定，经上一级水行政主管部门审查，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_2d43a677dec4_10 (e : Evidence) : review check_2d43a677dec4_10 e = .met ↔ inOrder check_2d43a677dec4_10 e :=
  ordered_iff check_2d43a677dec4_10 e
example : tests check_2d43a677dec4_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
