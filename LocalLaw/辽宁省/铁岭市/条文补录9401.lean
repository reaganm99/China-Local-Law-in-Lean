import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第十条（节选）　电动车所有权转移、登记内容变更、注销及被盗被抢备案登记，按照法律法规及本条例规定办理。
按明文援引核对办理
-/
def check_9eb4f95aee79_10 : Rule :=
  ⟨"电动车所有权转移、登记内容变更、注销及被盗被抢备案登记，", "按照", "法律法规及本条例规定", "办理", .direct⟩
theorem rule_9eb4f95aee79_10 (e : Evidence) :
    review check_9eb4f95aee79_10 e = success check_9eb4f95aee79_10.mode ↔
    e.scope check_9eb4f95aee79_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9eb4f95aee79_10.authority = .yes ∧ e.version check_9eb4f95aee79_10.authority = .yes ∧
    route check_9eb4f95aee79_10 e = .yes ∧ e.performed check_9eb4f95aee79_10.act = .yes ∧
    e.conformity check_9eb4f95aee79_10.authority check_9eb4f95aee79_10.act = .yes :=
  success_iff check_9eb4f95aee79_10 e
example : tests check_9eb4f95aee79_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
