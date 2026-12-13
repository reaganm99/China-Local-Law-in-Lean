import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第二条（节选）　景区具体范围由钟山区人民政府根据有关规定划定。
按明文援引核对办理
-/
def check_d6174c76a2a0_2 : Rule :=
  ⟨"景区具体范围由钟山区人民政府", "根据", "有关规定", "划定", .direct⟩
theorem rule_d6174c76a2a0_2 (e : Evidence) :
    review check_d6174c76a2a0_2 e = success check_d6174c76a2a0_2.mode ↔
    e.scope check_d6174c76a2a0_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d6174c76a2a0_2.authority = .yes ∧ e.version check_d6174c76a2a0_2.authority = .yes ∧
    route check_d6174c76a2a0_2 e = .yes ∧ e.performed check_d6174c76a2a0_2.act = .yes ∧
    e.conformity check_d6174c76a2a0_2.authority check_d6174c76a2a0_2.act = .yes :=
  success_iff check_d6174c76a2a0_2 e
example : tests check_d6174c76a2a0_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
