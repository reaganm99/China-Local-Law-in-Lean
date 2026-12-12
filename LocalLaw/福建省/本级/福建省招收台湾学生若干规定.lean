import Std

/- 《福建省招收台湾学生若干规定》
福建省人民代表大会常务委员会 · 索引公布日 2010-09-30，施行日 2010-09-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
-/

namespace LocalLaw.«福建省».«本级».«福建省招收台湾学生若干规定»

/- 原文
第八条　报考福建省高等学校的台湾学生，可以按国家规定参加全国联合招生考试，也可以参加经国家批准的本省单独招生考试或者院校自主招生考试。考试合格的，予以录取。
有关部门和学校单独招收台湾学生，应当在报名、考试、录取、入学等方面简化手续，提供便利。
-/

/- 台湾学生报考福建省高等学校的考试与录取。按规定参加三类考试之一且考试合格的，予以录取。 -/
inductive EntranceRoute where
  | nationalJoint
  | provincialSeparate (stateApproved : Bool)
  | institutionIndependent

def meetsAdmissionRule (route : EntranceRoute) (passed : Bool) : Bool :=
  passed && (match route with
    | .nationalJoint => true
    | .provincialSeparate approved => approved
    | .institutionIndependent => true)

theorem passed_approved_provincial_exam :
    meetsAdmissionRule (.provincialSeparate true) true = true := rfl

example : meetsAdmissionRule .institutionIndependent true = true := rfl
example : meetsAdmissionRule (.provincialSeparate false) true = false := rfl
example : meetsAdmissionRule .nationalJoint false = false := rfl

/- 原文
第九条　参加招生考试未被录取的台湾学生，符合条件的可以进入有关学校开设的预科班学习。
-/

/- 参加招生考试的台湾学生进入预科班。参加招生考试、未被录取且符合预科班条件的，可以到开设该班的有关学校学习。 -/
def mayEnterPreparatoryClass
    (satExam admitted meetsConditions schoolOffersClass : Bool) : Bool :=
  satExam && !admitted && meetsConditions && schoolOffersClass

theorem admitted_examinee_outside_preparatory_route
    (satExam meetsConditions schoolOffersClass : Bool) :
    mayEnterPreparatoryClass satExam true meetsConditions schoolOffersClass = false := by
  cases satExam <;> rfl

example : mayEnterPreparatoryClass true false true true = true := rfl
example : mayEnterPreparatoryClass true false true false = false := rfl

end LocalLaw.«福建省».«本级».«福建省招收台湾学生若干规定»
