import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十一条（节选）　邵水河道管理范围由县级以上人民政府依照前款规定划定，并设置标识。
按明文援引核对办理
-/
def check_324d4842daa0_21 : Rule :=
  ⟨"邵水河道管理范围由县级以上人民政府", "依照", "前款规定", "划定，并设置标识", .direct⟩
theorem rule_324d4842daa0_21 (e : Evidence) :
    review check_324d4842daa0_21 e = success check_324d4842daa0_21.mode ↔
    e.scope check_324d4842daa0_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_324d4842daa0_21.authority = .yes ∧ e.version check_324d4842daa0_21.authority = .yes ∧
    route check_324d4842daa0_21 e = .yes ∧ e.performed check_324d4842daa0_21.act = .yes ∧
    e.conformity check_324d4842daa0_21.authority check_324d4842daa0_21.act = .yes :=
  success_iff check_324d4842daa0_21 e
example : tests check_324d4842daa0_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
