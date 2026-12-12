import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第六条（节选）　市科技部门会同市发展改革、工业和信息化等部门组织编制智能传感产业发展规划，报市人民政府批准后实施，
报批后单项程序核对
-/
def check_7617de8bee8e_6 : Rule := ⟨"市科技部门会同市发展改革、工业和信息化等部门组织编制智能传感产业发展规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_7617de8bee8e_6 (e : Evidence) : review check_7617de8bee8e_6 e = .met ↔ inOrder check_7617de8bee8e_6 e :=
  ordered_iff check_7617de8bee8e_6 e
example : tests check_7617de8bee8e_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第七条（节选）　市人民政府公共资源交易综合监督管理部门会同有关行业主管部门，根据国家和省有关规定制定并适时调整公共资源交易目录，明确项目范围、规模标准，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_394f4cc1c28f_7 : Rule := ⟨"市人民政府公共资源交易综合监督管理部门会同有关行业主管部门，根据国家和省有关规定制定并适时调整公共资源交易目录，明确项目范围、规模标准，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_394f4cc1c28f_7 (e : Evidence) : review check_394f4cc1c28f_7 e = .met ↔ inOrder check_394f4cc1c28f_7 e :=
  ordered_iff check_394f4cc1c28f_7 e
example : tests check_394f4cc1c28f_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
