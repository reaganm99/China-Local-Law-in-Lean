import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第四十四条（节选）　被认定为文物的工业遗产，按照《中华人民共和国文物保护法》等法律法规的规定执行。
按明文援引核对办理
-/
def check_0f896e9abd33_44 : Rule :=
  ⟨"被认定为文物的工业遗产，", "按照", "《中华人民共和国文物保护法》等法律法规的规定", "执行", .direct⟩
theorem rule_0f896e9abd33_44 (e : Evidence) :
    review check_0f896e9abd33_44 e = success check_0f896e9abd33_44.mode ↔
    e.scope check_0f896e9abd33_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0f896e9abd33_44.authority = .yes ∧ e.version check_0f896e9abd33_44.authority = .yes ∧
    route check_0f896e9abd33_44 e = .yes ∧ e.performed check_0f896e9abd33_44.act = .yes ∧
    e.conformity check_0f896e9abd33_44.authority check_0f896e9abd33_44.act = .yes :=
  success_iff check_0f896e9abd33_44 e
example : tests check_0f896e9abd33_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
