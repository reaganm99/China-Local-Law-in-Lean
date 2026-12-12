import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第九条（节选）　市、县（市、区）城市管理和综合执法部门应当会同自然资源、农业农村等相关部门，编制生活垃圾设施布局国土空间专项规划，报本级人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_e5618af11904_9 : Rule := ⟨"市、县（市、区）城市管理和综合执法部门应当会同自然资源、农业农村等相关部门，编制生活垃圾设施布局国土空间专项规划，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_e5618af11904_9 (e : Evidence) : review check_e5618af11904_9 e = .met ↔ inOrder check_e5618af11904_9 e :=
  ordered_iff check_e5618af11904_9 e
example : tests check_e5618af11904_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
