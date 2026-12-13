import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十五条（节选）　本条例第三十三条所列重大事项，除依照有关法律、法规和企业章程的规定由履行出资人职责的机构决定外，国有独资企业由企业负责人集体讨论决定，国有独资公司由董事会决定。
按明文援引核对办理
-/
def check_f2e590ff8ada_35 : Rule :=
  ⟨"本条例第三十三条所列重大事项，除", "依照", "有关法律、法规和企业章程的规定", "由履行出资人职责的机构决定外，国有独资企业由企业负责人集体讨论决定，国有独资公司由董事会决定", .direct⟩
theorem rule_f2e590ff8ada_35 (e : Evidence) :
    review check_f2e590ff8ada_35 e = success check_f2e590ff8ada_35.mode ↔
    e.scope check_f2e590ff8ada_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f2e590ff8ada_35.authority = .yes ∧ e.version check_f2e590ff8ada_35.authority = .yes ∧
    route check_f2e590ff8ada_35 e = .yes ∧ e.performed check_f2e590ff8ada_35.act = .yes ∧
    e.conformity check_f2e590ff8ada_35.authority check_f2e590ff8ada_35.act = .yes :=
  success_iff check_f2e590ff8ada_35 e
example : tests check_f2e590ff8ada_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
