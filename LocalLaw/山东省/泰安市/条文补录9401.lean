import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第六十一条（节选）　地方性法规的修改和废止程序，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_deea71102baa_61 : Rule :=
  ⟨"地方性法规的修改和废止程序，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_deea71102baa_61 (e : Evidence) :
    review check_deea71102baa_61 e = success check_deea71102baa_61.mode ↔
    e.scope check_deea71102baa_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_deea71102baa_61.authority = .yes ∧ e.version check_deea71102baa_61.authority = .yes ∧
    route check_deea71102baa_61 e = .yes ∧ e.performed check_deea71102baa_61.act = .yes ∧
    e.conformity check_deea71102baa_61.authority check_deea71102baa_61.act = .yes :=
  success_iff check_deea71102baa_61 e
example : tests check_deea71102baa_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
