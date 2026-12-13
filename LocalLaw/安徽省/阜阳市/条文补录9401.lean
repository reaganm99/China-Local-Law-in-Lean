import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十六条（节选）　大型户外广告的设置必须征得城管执法部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_9747cfaed074_26 : Rule :=
  ⟨"大型户外广告的设置必须征得城管执法部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_9747cfaed074_26 (e : Evidence) :
    review check_9747cfaed074_26 e = success check_9747cfaed074_26.mode ↔
    e.scope check_9747cfaed074_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9747cfaed074_26.authority = .yes ∧ e.version check_9747cfaed074_26.authority = .yes ∧
    route check_9747cfaed074_26 e = .yes ∧ e.performed check_9747cfaed074_26.act = .yes ∧
    e.conformity check_9747cfaed074_26.authority check_9747cfaed074_26.act = .yes :=
  success_iff check_9747cfaed074_26 e
example : tests check_9747cfaed074_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
