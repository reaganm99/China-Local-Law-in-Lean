import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十二条（节选）　采煤塌陷区新生湿地的认定和公布，由湿地所在地县（市、区）人民政府自然资源主管部门征求利益相关方意见后，会同有关部门提出，报本级人民政府批准后公布，
报批后单项程序核对
-/
def check_868d250f2187_22 : Rule := ⟨"采煤塌陷区新生湿地的认定和公布，由湿地所在地县（市、区）人民政府自然资源主管部门征求利益相关方意见后，会同有关部门提出，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_868d250f2187_22 (e : Evidence) : review check_868d250f2187_22 e = .met ↔ inOrder check_868d250f2187_22 e :=
  ordered_iff check_868d250f2187_22 e
example : tests check_868d250f2187_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
