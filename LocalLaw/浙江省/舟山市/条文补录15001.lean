import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十二条（节选）　保护区管理机构应当根据海洋资源与生态环境状况定期监测的结果，拟定保护区的禁渔期、禁渔区，由保护区所在地县（区）人民政府报省渔业行政主管部门批准后公布执行。
报批后两项程序核对
-/
def check_8ea69aa23dd1_12 : Rule := ⟨"保护区管理机构应当根据海洋资源与生态环境状况定期监测的结果，拟定保护区的禁渔期、禁渔区，由保护区所在地县（区）人民政府", "报", "省渔业行政主管部门", .approval, .publish, some .execute⟩
theorem rule_8ea69aa23dd1_12 (e : Evidence) : review check_8ea69aa23dd1_12 e = .met ↔ inOrder check_8ea69aa23dd1_12 e :=
  ordered_iff check_8ea69aa23dd1_12 e
example : tests check_8ea69aa23dd1_12 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
