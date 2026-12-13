import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六十条（节选）　市人民代表大会及其常务委员会作出具有地方性法规性质的决定，依照本条例的相关规定执行。
按明文援引核对办理
-/
def check_e412f7978218_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会作出具有地方性法规性质的决定，", "依照", "本条例的相关规定", "执行", .direct⟩
theorem rule_e412f7978218_60 (e : Evidence) :
    review check_e412f7978218_60 e = success check_e412f7978218_60.mode ↔
    e.scope check_e412f7978218_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e412f7978218_60.authority = .yes ∧ e.version check_e412f7978218_60.authority = .yes ∧
    route check_e412f7978218_60 e = .yes ∧ e.performed check_e412f7978218_60.act = .yes ∧
    e.conformity check_e412f7978218_60.authority check_e412f7978218_60.act = .yes :=
  success_iff check_e412f7978218_60 e
example : tests check_e412f7978218_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
