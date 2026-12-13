import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二十五条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_75f964af02f9_25 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_75f964af02f9_25 (e : Evidence) :
    review check_75f964af02f9_25 e = .matched ↔ confirmed check_75f964af02f9_25 e :=
  matched_iff check_75f964af02f9_25 e
example : tests check_75f964af02f9_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十八条（节选）　县（市、区）网格化服务管理主管部门应当为网格化服务管理人员配备必要的装备设备，
为字限定与同案行为核对
-/
def check_e11cdba5adc5_18 : Rule :=
  ⟨"县（市、区）网格化服务管理主管部门", false, .forParty, "网格化服务管理人员", "配备", "必要的装备设备"⟩
theorem rule_e11cdba5adc5_18 (e : Evidence) :
    review check_e11cdba5adc5_18 e = .matched ↔ confirmed check_e11cdba5adc5_18 e :=
  matched_iff check_e11cdba5adc5_18 e
example : tests check_e11cdba5adc5_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
