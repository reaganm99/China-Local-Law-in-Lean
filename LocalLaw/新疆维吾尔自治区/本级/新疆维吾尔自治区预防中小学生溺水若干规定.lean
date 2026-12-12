import Std

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区预防中小学生溺水若干规定»

/- 原文
第五条　父母或者其他监护人是中小学生校外或者非教育教学期间预防溺水的第一责任人，应当对子女进行经常性预防溺水安全教育，切实履行监护责任，加强安全监管。父母或者其他监护人因外出务工等原因不能履行监护义务的，应当委托具有完全民事行为能力人代为监护。
-/

/- 家长或现任监护人无法履行监护义务时的委托。需要委托具有完全民事行为能力的人代为监护 -/
def delegationSatisfied (cannotPerform delegationMade fullCivilCapacity : Bool) : Bool :=
  !cannotPerform || (delegationMade && fullCivilCapacity)

theorem incapableDelegateFailsRequirement (delegationMade : Bool) :
    delegationSatisfied true delegationMade false = false := by
  cases delegationMade <;> rfl

example : delegationSatisfied true true true = true := rfl
example : delegationSatisfied true false true = false := rfl
example : delegationSatisfied false false false = true := rfl

/- 原文
第九条　对在预防中小学生溺水工作中表现突出的单位和个人，依照有关规定给予表彰奖励。
违反本规定未履行预防中小学生溺水工作职责的，由具有管理权限的单位责令改正；造成严重后果的，对负有责任的领导人员和直接责任人员依法给予处分或者处理；应当承担法律责任的，依法追究责任。
-/

/- 未履行规定职责后的责任处理。由有管理权限的单位责令改正，造成严重后果时依法处理负有责任的领导人员和直接责任人员 -/
def correctionRequired (omittedDuty managingAuthority : Bool) : Bool :=
  omittedDuty && managingAuthority

def personnelActionRequired (omittedDuty seriousConsequence responsiblePerson : Bool) : Bool :=
  omittedDuty && seriousConsequence && responsiblePerson

theorem seriousOmissionRequiresPersonnelAction
    (omittedDuty seriousConsequence responsiblePerson : Bool)
    (hDuty : omittedDuty = true) (hSerious : seriousConsequence = true)
    (hPerson : responsiblePerson = true) :
    personnelActionRequired omittedDuty seriousConsequence responsiblePerson = true := by
  simp [personnelActionRequired, hDuty, hSerious, hPerson]

example : correctionRequired true true = true := rfl
example : personnelActionRequired true true true = true := rfl
example : personnelActionRequired true false true = false := rfl
example : personnelActionRequired true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区预防中小学生溺水若干规定»
