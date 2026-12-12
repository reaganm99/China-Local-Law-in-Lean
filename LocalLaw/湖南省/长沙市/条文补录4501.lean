import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十三条（节选）　因历史原因、气候变化、自然灾害、公共利益等原因退化、受损，经科学论证确需修复的湿地，由林业管理部门组织有关部门编制修复方案，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_b8f0e46ee953_13 : Rule := ⟨"因历史原因、气候变化、自然灾害、公共利益等原因退化、受损，经科学论证确需修复的湿地，由林业管理部门组织有关部门编制修复方案，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_b8f0e46ee953_13 (e : Evidence) : review check_b8f0e46ee953_13 e = .met ↔ inOrder check_b8f0e46ee953_13 e :=
  ordered_iff check_b8f0e46ee953_13 e
example : tests check_b8f0e46ee953_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第六条（节选）　市蔬菜行政主管部门按照城镇人口人均面积0.033亩的标准测算全市蔬菜基地的面积，并制定各区、县（市）面积指标分解方案，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_3da03c6a3dc5_6 : Rule := ⟨"市蔬菜行政主管部门按照城镇人口人均面积0.033亩的标准测算全市蔬菜基地的面积，并制定各区、县（市）面积指标分解方案，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_3da03c6a3dc5_6 (e : Evidence) : review check_3da03c6a3dc5_6 e = .met ↔ inOrder check_3da03c6a3dc5_6 e :=
  ordered_iff check_3da03c6a3dc5_6 e
example : tests check_3da03c6a3dc5_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
