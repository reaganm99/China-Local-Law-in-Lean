import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十二条（节选）　海绵城市建设管理主管部门应会同发展改革、财政、数据和政务服务、自然资源和规划、住房城乡建设、城市管理、水行政、生态环境、交通运输、气象、园林等相关部门和单位，制定海绵城市建设年度计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_a9f786702985_12 : Rule := ⟨"海绵城市建设管理主管部门应会同发展改革、财政、数据和政务服务、自然资源和规划、住房城乡建设、城市管理、水行政、生态环境、交通运输、气象、园林等相关部门和单位，制定海绵城市建设年度计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_a9f786702985_12 (e : Evidence) : review check_a9f786702985_12 e = .met ↔ inOrder check_a9f786702985_12 e :=
  ordered_iff check_a9f786702985_12 e
example : tests check_a9f786702985_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
