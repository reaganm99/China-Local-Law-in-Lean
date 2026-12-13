import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十一条（节选）　河砂开采权招标应当由有许可权的水行政部门组织，或者委托下级水行政部门组织，并按照招标投标法律法规的规定，与中标人订立河砂开采权出让合同。
按明文援引核对办理
-/
def check_bb723ed03acb_11 : Rule :=
  ⟨"河砂开采权招标应当由有许可权的水行政部门组织，或者委托下级水行政部门组织，并", "按照", "招标投标法律法规的规定", "与中标人订立河砂开采权出让合同", .direct⟩
theorem rule_bb723ed03acb_11 (e : Evidence) :
    review check_bb723ed03acb_11 e = success check_bb723ed03acb_11.mode ↔
    e.scope check_bb723ed03acb_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bb723ed03acb_11.authority = .yes ∧ e.version check_bb723ed03acb_11.authority = .yes ∧
    route check_bb723ed03acb_11 e = .yes ∧ e.performed check_bb723ed03acb_11.act = .yes ∧
    e.conformity check_bb723ed03acb_11.authority check_bb723ed03acb_11.act = .yes :=
  success_iff check_bb723ed03acb_11 e
example : tests check_bb723ed03acb_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
