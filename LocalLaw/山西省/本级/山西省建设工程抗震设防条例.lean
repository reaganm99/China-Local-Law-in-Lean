import Std

/- 《山西省建设工程抗震设防条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
-/

namespace LocalLaw.«山西省».«本级».«山西省建设工程抗震设防条例»

/- 原文
第十二条　建设工程的项目申请报告或者可行性研究报告应当包含抗震设防要求的内容；未包含经确定的抗震设防要求内容的，项目审批部门不予批复。
-/

/- 项目审批的报告内容。所提交的项目申请报告或可行性研究报告未包含经确定的抗震设防要求时，审批部门不予批复 -/
inductive ProjectReportKind where
  | application
  | feasibilityStudy
  deriving DecidableEq

def article12BarsApproval (kind : ProjectReportKind)
    (containsDeterminedRequirements : Bool) : Bool :=
  ((kind == .application) || (kind == .feasibilityStudy)) &&
    !containsDeterminedRequirements

theorem missingRequirementsBarsBothReportKinds (kind : ProjectReportKind) :
    article12BarsApproval kind false = true := by
  cases kind <;> rfl

example : article12BarsApproval .application false = true := rfl
example : article12BarsApproval .feasibilityStudy true = false := rfl

/- 原文
第十六条　省住房和城乡建设主管部门应当组织抗震设防专家委员会对下列建设工程在初步设计阶段进行抗震设防专项审查：
(一)超限高层建筑工程；
(二)《建筑抗震设计规范》规定以外结构形式的建筑工程；
(三)采用国家标准以外的新技术、新材料的建筑工程；
(四)国家建筑工程抗震设防分类标准中特殊设防类建筑工程。
-/

/- 初步设计专项审查。四类工程任一符合时，省住房和城乡建设主管部门应组织专家委员会在初步设计阶段专项审查 -/
def article16RequiresExpertReview (preliminaryDesign limitExceedingHighRise
    structureOutsideDesignCode technologyOrMaterialOutsideNationalStandard
    specialClassification : Bool) : Bool :=
  preliminaryDesign && (limitExceedingHighRise || structureOutsideDesignCode ||
    technologyOrMaterialOutsideNationalStandard || specialClassification)

theorem specialClassificationTriggersPreliminaryReview (highRise structureForm innovation : Bool) :
    article16RequiresExpertReview true highRise structureForm innovation true = true := by
  cases highRise <;> cases structureForm <;> cases innovation <;> rfl

example : article16RequiresExpertReview true false true false false = true := rfl
example : article16RequiresExpertReview false true true true true = false := rfl
example : article16RequiresExpertReview true false false false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省建设工程抗震设防条例»
