import Std

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
台州市人民代表大会常务委员会 · 索引公布日 2024-04-03，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
-/

namespace LocalLaw.«浙江省».«台州市».«台州市提高技术工人待遇扩大中等收入群体 若干规定»

/- 原文
第十二条　鼓励企业在福利待遇、学习进修、岗位聘任、职务职级晋升、评优评奖、科研项目申报等方面，保障技术工人和其他职类人员享受同等待遇。
-/

/- 同等待遇。分别刻画福利待遇和进修等列明事项的企业同等待遇措施 -/
inductive TreatmentArea where
  | welfare | continuingStudy | postAppointment | promotion | commendation | researchApplications
  deriving DecidableEq

def encouragedMeasure (isEnterprise : Bool) (_area : TreatmentArea)
    (ensuresEqualTreatment : Bool) : Bool :=
  isEnterprise && ensuresEqualTreatment

theorem encouragedEqualTreatment :
    (∀ area, encouragedMeasure true area true = true) ∧
    (∀ area, encouragedMeasure true area false = false) := by
  exact ⟨fun _ => rfl, fun _ => rfl⟩

example : encouragedMeasure true .researchApplications true = true := by decide
example : encouragedMeasure false .welfare true = false := by decide
example : encouragedMeasure true .promotion false = false := by decide

/- 原文
第十三条　技工院校高级工班、技师学院技师班毕业生，取得相应职业技能等级证书的，按照规定分别享受大专、本科学历同等待遇，在公务员录用、企事业单位公开招聘、确定工资起点标准、职业资格考试、职称评定、职位晋升等方面与同等学历人员相同对待。
取得相应职业高级工、技师、高级技师、特级技师、首席技师职业资格的人员，可以按照有关规定分别申报助理级、中级、高级职称评审。
-/

/- 第一款。高级工班和技师班毕业生取得相应证书后，分别按照规定享受大专和本科学历同等待遇 -/
inductive GraduateClass where
  | advancedWorker | technician

inductive EquivalentEducation where
  | juniorCollege | bachelors
  deriving DecidableEq

def equivalentTreatment (course : GraduateClass) (hasCorrespondingCertificate : Bool) :
    Option EquivalentEducation :=
  if hasCorrespondingCertificate then
    match course with
    | .advancedWorker => some .juniorCollege
    | .technician => some .bachelors
  else none

theorem certifiedGraduateEquivalence :
    equivalentTreatment .advancedWorker true = some .juniorCollege ∧
    equivalentTreatment .technician true = some .bachelors := by decide

example : equivalentTreatment .advancedWorker true = some .juniorCollege := by decide
example : equivalentTreatment .technician false = none := by decide

end LocalLaw.«浙江省».«台州市».«台州市提高技术工人待遇扩大中等收入群体 若干规定»
