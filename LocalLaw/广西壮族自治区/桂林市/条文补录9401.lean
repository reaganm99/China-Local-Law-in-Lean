import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第三条（节选）　保护区范围的调整依照有关法律法规规定办理。
按明文援引核对办理
-/
def check_d6a1c16629ae_3 : Rule :=
  ⟨"保护区范围的调整", "依照", "有关法律法规规定", "办理", .direct⟩
theorem rule_d6a1c16629ae_3 (e : Evidence) :
    review check_d6a1c16629ae_3 e = success check_d6a1c16629ae_3.mode ↔
    e.scope check_d6a1c16629ae_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d6a1c16629ae_3.authority = .yes ∧ e.version check_d6a1c16629ae_3.authority = .yes ∧
    route check_d6a1c16629ae_3 e = .yes ∧ e.performed check_d6a1c16629ae_3.act = .yes ∧
    e.conformity check_d6a1c16629ae_3.authority check_d6a1c16629ae_3.act = .yes :=
  success_iff check_d6a1c16629ae_3 e
example : tests check_d6a1c16629ae_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
