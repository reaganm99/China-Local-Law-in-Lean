import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十三条（节选）　对已列入名录的红色资源，因灭失、损毁等原因致使价值丧失、降低的，由市、县（市、区）红色资源保护利用联席会议提出调整方案，按照规定报市人民政府批准后公布；
报批后单项程序核对
-/
def check_aa0101900a5b_13 : Rule := ⟨"对已列入名录的红色资源，因灭失、损毁等原因致使价值丧失、降低的，由市、县（市、区）红色资源保护利用联席会议提出调整方案，按照规定", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_aa0101900a5b_13 (e : Evidence) : review check_aa0101900a5b_13 e = .met ↔ inOrder check_aa0101900a5b_13 e :=
  ordered_iff check_aa0101900a5b_13 e
example : tests check_aa0101900a5b_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
