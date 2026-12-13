import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第十一条（节选）　在国家和省级湿地自然保护区范围内进行的白天鹅栖息地监督管理活动，依照国家、省有关法律、法规和本条例的规定执行。
按明文援引核对办理
-/
def check_2667b19caf67_11 : Rule :=
  ⟨"在国家和省级湿地自然保护区范围内进行的白天鹅栖息地监督管理活动，", "依照", "国家、省有关法律、法规和本条例的规定", "执行", .direct⟩
theorem rule_2667b19caf67_11 (e : Evidence) :
    review check_2667b19caf67_11 e = success check_2667b19caf67_11.mode ↔
    e.scope check_2667b19caf67_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2667b19caf67_11.authority = .yes ∧ e.version check_2667b19caf67_11.authority = .yes ∧
    route check_2667b19caf67_11 e = .yes ∧ e.performed check_2667b19caf67_11.act = .yes ∧
    e.conformity check_2667b19caf67_11.authority check_2667b19caf67_11.act = .yes :=
  success_iff check_2667b19caf67_11 e
example : tests check_2667b19caf67_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
