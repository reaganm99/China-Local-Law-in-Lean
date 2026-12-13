import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第四十九条（节选）　法规解释的报批与公布，依照本条例第三章第四节的规定执行。
按明文援引核对办理
-/
def check_c51bdda93d44_49 : Rule :=
  ⟨"法规解释的报批与公布，", "依照", "本条例第三章第四节的规定", "执行", .direct⟩
theorem rule_c51bdda93d44_49 (e : Evidence) :
    review check_c51bdda93d44_49 e = success check_c51bdda93d44_49.mode ↔
    e.scope check_c51bdda93d44_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c51bdda93d44_49.authority = .yes ∧ e.version check_c51bdda93d44_49.authority = .yes ∧
    route check_c51bdda93d44_49 e = .yes ∧ e.performed check_c51bdda93d44_49.act = .yes ∧
    e.conformity check_c51bdda93d44_49.authority check_c51bdda93d44_49.act = .yes :=
  success_iff check_c51bdda93d44_49 e
example : tests check_c51bdda93d44_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
