import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十条（节选）　市人民代表大会及其常务委员会作出具有地方性法规性质的决定，依照本条例的相关规定执行。
按明文援引核对办理
-/
def check_75f964af02f9_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会作出具有地方性法规性质的决定，", "依照", "本条例的相关规定", "执行", .direct⟩
theorem rule_75f964af02f9_50 (e : Evidence) :
    review check_75f964af02f9_50 e = success check_75f964af02f9_50.mode ↔
    e.scope check_75f964af02f9_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_75f964af02f9_50.authority = .yes ∧ e.version check_75f964af02f9_50.authority = .yes ∧
    route check_75f964af02f9_50 e = .yes ∧ e.performed check_75f964af02f9_50.act = .yes ∧
    e.conformity check_75f964af02f9_50.authority check_75f964af02f9_50.act = .yes :=
  success_iff check_75f964af02f9_50 e
example : tests check_75f964af02f9_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
