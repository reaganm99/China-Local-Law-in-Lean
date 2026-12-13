import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十条（节选）　各级人民政府有关部门应当按照规定将政务服务事项纳入政务服务中心集中办理。
按明文援引核对办理
-/
def check_10063d1d9c6d_20 : Rule :=
  ⟨"各级人民政府有关部门应当", "按照", "规定", "将政务服务事项纳入政务服务中心集中办理", .direct⟩
theorem rule_10063d1d9c6d_20 (e : Evidence) :
    review check_10063d1d9c6d_20 e = success check_10063d1d9c6d_20.mode ↔
    e.scope check_10063d1d9c6d_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_10063d1d9c6d_20.authority = .yes ∧ e.version check_10063d1d9c6d_20.authority = .yes ∧
    route check_10063d1d9c6d_20 e = .yes ∧ e.performed check_10063d1d9c6d_20.act = .yes ∧
    e.conformity check_10063d1d9c6d_20.authority check_10063d1d9c6d_20.act = .yes :=
  success_iff check_10063d1d9c6d_20 e
example : tests check_10063d1d9c6d_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
