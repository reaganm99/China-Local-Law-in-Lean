import Std

/- 《徐州市老年教育条例》
徐州市人民代表大会常务委员会 · 索引公布日 2007-07-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市老年教育条例»

/- 原文
第八条　镇人民政府、街道办事处应当鼓励和扶持社区、村组设置老年教育场所或者与老年教育机构联合设置老年教育辅导站，方便老年人就近学习、活动。
-/

/- 基层老年教育设施的鼓励和扶持。镇人民政府和街道办事处应当鼓励和扶持社区、村组设置老年教育场所，或者与老年教育机构联合设置辅导站。 -/
inductive LocalOrganizer where
  | community | villageGroup | other
  deriving DecidableEq

def setupSupportDuty (organizer : LocalOrganizer)
    (educationVenue jointTutoringStation : Prop) : Prop :=
  (organizer = .community ∨ organizer = .villageGroup) ∧
    (educationVenue ∨ jointTutoringStation)

theorem jointTutoringStationSupported (organizer : LocalOrganizer)
    (educationVenue jointTutoringStation : Prop)
    (eligible : organizer = .community ∨ organizer = .villageGroup)
    (joint : jointTutoringStation) :
    setupSupportDuty organizer educationVenue jointTutoringStation :=
  ⟨eligible, Or.inr joint⟩

example : setupSupportDuty .villageGroup False True := by
  unfold setupSupportDuty
  decide
example : ¬ setupSupportDuty .community False False := by
  unfold setupSupportDuty
  decide

/- 原文
第十三条　新建、改建、扩建老年教育机构，有关部门应当比照中小学校建设规费减免的规定减免相关费用。
有关部门和单位向老年教育机构收取的煤（气）、水、电、供热及检验、检测、鉴定等费用，应当比照向中小学校收费的标准收取。
老年教育机构的设施和场所不用于老年教育的，不享受前两款规定的优惠待遇。
-/

/- 老年教育机构建设规费和服务收费优惠。用于老年教育的设施、场所，新建、改建或扩建机构的相关建设规费比照中小学校减免，列明的服务收费比照中小学校收费标准；非老年教育用途排除两类优惠。 -/
def elderEducationConstructionPreference (educationUse constructionProject : Prop) : Prop :=
  educationUse ∧ constructionProject

def elderEducationServiceRate (educationUse coveredService : Prop) : Prop :=
  educationUse ∧ coveredService

theorem nonEducationUseExcludesPreferences (educationUse constructionProject coveredService : Prop)
    (noUse : ¬ educationUse) :
    ¬ elderEducationConstructionPreference educationUse constructionProject ∧
      ¬ elderEducationServiceRate educationUse coveredService :=
  ⟨fun qualifies => noUse qualifies.1, fun qualifies => noUse qualifies.1⟩

example : elderEducationConstructionPreference True True := by
  unfold elderEducationConstructionPreference
  decide
example : ¬ elderEducationServiceRate False True := by
  unfold elderEducationServiceRate
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市老年教育条例»


/- 《徐州市老年教育条例》
徐州市人民代表大会常务委员会 · 索引公布日 2007-07-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市老年教育条例».Extra3

/- 原文
第三条　老年教育是社会公益性事业，是终身教育体系和老龄事业的重要组成部分。
-/

/- 老年教育的公益属性和体系归属。老年教育是社会公益性事业，并且是终身教育体系和老龄事业的重要组成部分 -/
inductive EducationAttribute where
  | publicWelfareUndertaking
  | essentialPartOfLifelongEducation
  | essentialPartOfOlderPersonsAffairs
  | commercialUndertaking

def elderEducationAttributes (category : EducationAttribute) : Bool :=
  match category with
  | .publicWelfareUndertaking
  | .essentialPartOfLifelongEducation
  | .essentialPartOfOlderPersonsAffairs => true
  | .commercialUndertaking => false

theorem elderEducationHasAllThreeAttributes :
    elderEducationAttributes .publicWelfareUndertaking = true ∧
    elderEducationAttributes .essentialPartOfLifelongEducation = true ∧
    elderEducationAttributes .essentialPartOfOlderPersonsAffairs = true := by decide

example : elderEducationAttributes .essentialPartOfOlderPersonsAffairs = true := by decide
example : elderEducationAttributes .commercialUndertaking = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市老年教育条例».Extra3
