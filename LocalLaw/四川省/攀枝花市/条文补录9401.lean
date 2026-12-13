import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十二条（节选）　设置大型户外广告应当征得城市市容和环境卫生主管部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_f6dbdcda5567_22 : Rule :=
  ⟨"设置大型户外广告应当征得城市市容和环境卫生主管部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_f6dbdcda5567_22 (e : Evidence) :
    review check_f6dbdcda5567_22 e = success check_f6dbdcda5567_22.mode ↔
    e.scope check_f6dbdcda5567_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f6dbdcda5567_22.authority = .yes ∧ e.version check_f6dbdcda5567_22.authority = .yes ∧
    route check_f6dbdcda5567_22 e = .yes ∧ e.performed check_f6dbdcda5567_22.act = .yes ∧
    e.conformity check_f6dbdcda5567_22.authority check_f6dbdcda5567_22.act = .yes :=
  success_iff check_f6dbdcda5567_22 e
example : tests check_f6dbdcda5567_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
