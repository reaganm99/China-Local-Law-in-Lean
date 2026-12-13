import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十八条（节选）　依法需要强制拆除的，依照本条例的规定执行。
按明文援引核对办理
-/
def check_fc9e81568cf3_18 : Rule :=
  ⟨"依法需要强制拆除的，", "依照", "本条例的规定", "执行", .direct⟩
theorem rule_fc9e81568cf3_18 (e : Evidence) :
    review check_fc9e81568cf3_18 e = success check_fc9e81568cf3_18.mode ↔
    e.scope check_fc9e81568cf3_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fc9e81568cf3_18.authority = .yes ∧ e.version check_fc9e81568cf3_18.authority = .yes ∧
    route check_fc9e81568cf3_18 e = .yes ∧ e.performed check_fc9e81568cf3_18.act = .yes ∧
    e.conformity check_fc9e81568cf3_18.authority check_fc9e81568cf3_18.act = .yes :=
  success_iff check_fc9e81568cf3_18 e
example : tests check_fc9e81568cf3_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
