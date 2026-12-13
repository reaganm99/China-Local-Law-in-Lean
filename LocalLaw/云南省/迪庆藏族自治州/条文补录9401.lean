import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第四十三条（节选）　自治州人民代表大会闭会期间，先向常务委员会提出自治条例、单行条例案的由民宗与外侨委员会参照本节的规定进行审议。
按参照援引核对办理
-/
def check_301026d082de_43 : Rule :=
  ⟨"自治州人民代表大会闭会期间，先向常务委员会提出自治条例、单行条例案的由民宗与外侨委员会", "参照", "本节的规定", "进行审议", .analogous⟩
theorem rule_301026d082de_43 (e : Evidence) :
    review check_301026d082de_43 e = success check_301026d082de_43.mode ↔
    e.scope check_301026d082de_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_301026d082de_43.authority = .yes ∧ e.version check_301026d082de_43.authority = .yes ∧
    route check_301026d082de_43 e = .yes ∧ e.performed check_301026d082de_43.act = .yes ∧
    e.conformity check_301026d082de_43.authority check_301026d082de_43.act = .yes :=
  success_iff check_301026d082de_43 e
example : tests check_301026d082de_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
