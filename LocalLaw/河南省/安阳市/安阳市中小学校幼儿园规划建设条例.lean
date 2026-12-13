import Std

/- 《安阳市中小学校幼儿园规划建设条例》
安阳市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市中小学校幼儿园规划建设条例»

/- 原文
第九条　中小学校、幼儿园布局专项规划报送审批前，市、县（市）教育行政部门应当依法予以公告，并采取论证会、听证会等方式征求相关单位、专家和公众的意见。公告时间不得少于三十日。
市、县（市）人民政府应当在中小学校、幼儿园布局专项规划批准后三十日内向社会公布，公布内容包括规划批准文件、规划文本的主要内容和图纸等。
-/

/- 专项规划公告与公布时限。报批前的公告不少于三十日，批准后应在三十日内向社会公布。 -/
def publicationDeadlines (noticeDays afterApprovalDays : Nat) : Prop :=
  30 ≤ noticeDays ∧ afterApprovalDays ≤ 30

theorem publication_deadline_boundary : publicationDeadlines 30 30 := by
  unfold publicationDeadlines
  decide

example : publicationDeadlines 40 10 := by
  unfold publicationDeadlines
  decide

example : ¬ publicationDeadlines 29 10 := by
  unfold publicationDeadlines
  decide

example : ¬ publicationDeadlines 40 31 := by
  unfold publicationDeadlines
  decide

/- 原文
第十五条　因中小学校幼儿园布局专项规划变更确需占用中小学校、幼儿园校舍和场地的，应当经教育行政部门同意，报本级人民政府批准，并按照先建设后拆迁原则，在不降低规划标准的前提下，就近补偿建设或者重新建设。
-/

/- 规划变更占用后的重建条件。规划变更确需占用校舍和场地时，应经教育行政部门同意和本级政府批准，先建后拆，就近建设且不得降低规划标准。 -/
def occupationConditions (educationConsent governmentApproval buildBeforeDemolition
    nearbyReplacement standardsMaintained : Bool) : Bool :=
  educationConsent && governmentApproval && buildBeforeDemolition &&
    nearbyReplacement && standardsMaintained

theorem occupation_requires_government_approval (consent ordering nearby standards : Bool) :
    occupationConditions consent false ordering nearby standards = false := by
  simp [occupationConditions]

example : occupationConditions true true true true true = true := by decide
example : occupationConditions true true false true true = false := by decide

/- 原文
第二十六条　配套建设的中小学校、幼儿园应当与居住区建设项目同步设计、同步施工、同步验收、同步交付使用。
居住区建设项目分期建设的，应当与首期居住区建设项目同步设计、同步施工、同步验收、同步交付使用。
配套建设的中小学校、幼儿园建设方案，应当书面征求教育行政部门意见。
-/

/- 居住区配建同步与征求意见。按是否分期确定同步参照工程，核查设计、施工、验收和交付是否同步，并核查是否书面征求教育行政部门意见。 -/
structure ProjectSynchrony where
  design : Bool
  construction : Bool
  acceptance : Bool
  handover : Bool

def supportingSchoolConditions (phased : Bool) (wholeProject firstPhase : ProjectSynchrony)
    (writtenConsultation : Bool) : Bool :=
  let reference := if phased then firstPhase else wholeProject
  reference.design && reference.construction && reference.acceptance &&
    reference.handover && writtenConsultation

theorem phased_project_requires_first_phase (whole : ProjectSynchrony) :
    supportingSchoolConditions true whole ⟨false, false, false, false⟩ true = false := by
  rfl

example : supportingSchoolConditions true ⟨false, false, false, false⟩
    ⟨true, true, true, true⟩ true = true := by decide
example : supportingSchoolConditions false ⟨true, true, true, true⟩
    ⟨true, true, true, true⟩ false = false := by decide

end LocalLaw.«河南省».«安阳市».«安阳市中小学校幼儿园规划建设条例»
