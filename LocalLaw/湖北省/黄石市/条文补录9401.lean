import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十四条（节选）　对已认定为文物的工业遗存，可以按照前款规定，认定为工业遗产。
按明文援引核对办理
-/
def check_50efdab57984_14 : Rule :=
  ⟨"对已认定为文物的工业遗存，可以", "按照", "前款规定", "认定为工业遗产", .direct⟩
theorem rule_50efdab57984_14 (e : Evidence) :
    review check_50efdab57984_14 e = success check_50efdab57984_14.mode ↔
    e.scope check_50efdab57984_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_50efdab57984_14.authority = .yes ∧ e.version check_50efdab57984_14.authority = .yes ∧
    route check_50efdab57984_14 e = .yes ∧ e.performed check_50efdab57984_14.act = .yes ∧
    e.conformity check_50efdab57984_14.authority check_50efdab57984_14.act = .yes :=
  success_iff check_50efdab57984_14 e
example : tests check_50efdab57984_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
