import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二十四条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_53d701852949_24 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_53d701852949_24 (e : Evidence) :
    review check_53d701852949_24 e = .matched ↔ confirmed check_53d701852949_24 e :=
  matched_iff check_53d701852949_24 e
example : tests check_53d701852949_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三十五条（节选）　城市轨道交通建设、运营单位应当对城市轨道交通地面线路、车辆段、停车场实行封闭管理，
对字限定与同案行为核对
-/
def check_b709531ec42e_35 : Rule :=
  ⟨"城市轨道交通建设、运营单位", false, .regarding, "城市轨道交通地面线路、车辆段、停车场", "实行", "封闭管理"⟩
theorem rule_b709531ec42e_35 (e : Evidence) :
    review check_b709531ec42e_35 e = .matched ↔ confirmed check_b709531ec42e_35 e :=
  matched_iff check_b709531ec42e_35 e
example : tests check_b709531ec42e_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
