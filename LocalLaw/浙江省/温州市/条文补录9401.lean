import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十三条（节选）　轨道交通票价依法实行政府定价，并按照规定实行票价优惠政策。
按明文援引核对办理
-/
def check_c206b574bfef_23 : Rule :=
  ⟨"轨道交通票价依法实行政府定价，并", "按照", "规定", "实行票价优惠政策", .direct⟩
theorem rule_c206b574bfef_23 (e : Evidence) :
    review check_c206b574bfef_23 e = success check_c206b574bfef_23.mode ↔
    e.scope check_c206b574bfef_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c206b574bfef_23.authority = .yes ∧ e.version check_c206b574bfef_23.authority = .yes ∧
    route check_c206b574bfef_23 e = .yes ∧ e.performed check_c206b574bfef_23.act = .yes ∧
    e.conformity check_c206b574bfef_23.authority check_c206b574bfef_23.act = .yes :=
  success_iff check_c206b574bfef_23 e
example : tests check_c206b574bfef_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
