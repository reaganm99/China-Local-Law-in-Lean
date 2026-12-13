import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第二十四条（节选）　民政部门做好基本生活救助，按照规定将符合条件的生活困难对象纳入基本生活保障范围。
按明文援引核对办理
-/
def check_1cb202aeb7f6_24 : Rule :=
  ⟨"民政部门做好基本生活救助，", "按照", "规定", "将符合条件的生活困难对象纳入基本生活保障范围", .direct⟩
theorem rule_1cb202aeb7f6_24 (e : Evidence) :
    review check_1cb202aeb7f6_24 e = success check_1cb202aeb7f6_24.mode ↔
    e.scope check_1cb202aeb7f6_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1cb202aeb7f6_24.authority = .yes ∧ e.version check_1cb202aeb7f6_24.authority = .yes ∧
    route check_1cb202aeb7f6_24 e = .yes ∧ e.performed check_1cb202aeb7f6_24.act = .yes ∧
    e.conformity check_1cb202aeb7f6_24.authority check_1cb202aeb7f6_24.act = .yes :=
  success_iff check_1cb202aeb7f6_24 e
example : tests check_1cb202aeb7f6_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
