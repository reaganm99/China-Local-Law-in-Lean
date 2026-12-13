import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第五条（节选）　市级按照规定建立以党委宣传部门牵头、有关部门和机构为成员单位的红色资源保护管理利用工作联席会议机制，统筹谋划、研究讨论、协调推进红色文化遗存保护利用工作。
按明文援引核对办理
-/
def check_450d4ff73c7e_5 : Rule :=
  ⟨"市级", "按照", "规定", "建立以党委宣传部门牵头、有关部门和机构为成员单位的红色资源保护管理利用工作联席会议机制，统筹谋划、研究讨论、协调推进红色文化遗存保护利用工作", .direct⟩
theorem rule_450d4ff73c7e_5 (e : Evidence) :
    review check_450d4ff73c7e_5 e = success check_450d4ff73c7e_5.mode ↔
    e.scope check_450d4ff73c7e_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_450d4ff73c7e_5.authority = .yes ∧ e.version check_450d4ff73c7e_5.authority = .yes ∧
    route check_450d4ff73c7e_5 e = .yes ∧ e.performed check_450d4ff73c7e_5.act = .yes ∧
    e.conformity check_450d4ff73c7e_5.authority check_450d4ff73c7e_5.act = .yes :=
  success_iff check_450d4ff73c7e_5 e
example : tests check_450d4ff73c7e_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
