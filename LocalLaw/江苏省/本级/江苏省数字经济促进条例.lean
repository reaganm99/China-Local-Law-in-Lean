import Std

/- 《江苏省数字经济促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
-/

namespace LocalLaw.«江苏省».«本级».«江苏省数字经济促进条例»

/- 原文
第十四条　支持数字技术创新产品和服务的应用推广，将符合条件的数字技术产品和服务认定为首台（套）装备、首批次新材料、首版次软件，列入创新产品目录。
省人民政府或者其授权的单位可以根据需要，将数字技术产品和服务列入全省集中采购目录。确因数字技术产品和服务应用推广需要，政府采购达到公开招标限额标准的首台（套）装备、首批次新材料、首版次软件的，经依法批准，可以通过非公开招标方式进行采购。
-/

/- 第二款非公开招标采购。将应用推广需要、达到公开招标限额、属于列举的创新产品类别和依法批准作为本款许可条件。 -/
def mayUseNonPublicProcurement
    (promotionNecessary reachesThreshold listedCategory approved : Bool) : Bool :=
  promotionNecessary && reachesThreshold && listedCategory && approved

theorem nonPublicProcurementRequiresApproval (need threshold category : Bool) :
    mayUseNonPublicProcurement need threshold category false = false := by
  simp [mayUseNonPublicProcurement]

example : mayUseNonPublicProcurement true true true true = true := by decide
example : mayUseNonPublicProcurement true true false true = false := by decide

/- 原文
第八十三条　省、设区的市人民政府定期对本级数字经济发展情况进行评估，对下一级人民政府数字经济发展情况开展监督检查。数字经济发展情况评估可以委托第三方机构开展。评估情况向社会公布。
-/

/- 省与设区的市政府的评估和监督职责。省和设区的市政府定期评估本级发展情况，并对下一级政府发展情况开展监督检查。 -/
inductive DigitalGovernmentLevel where
  | province | prefectureCity | county
  deriving DecidableEq

inductive DigitalAssessmentTarget where
  | ownLevel | nextLowerLevel
  deriving DecidableEq

inductive DigitalAssessmentAssignment where
  | periodicAssessment | supervisoryInspection
  deriving DecidableEq

def digitalAssessmentAssignment
    (level : DigitalGovernmentLevel) (target : DigitalAssessmentTarget) :
    Option DigitalAssessmentAssignment :=
  match level, target with
  | .province, .ownLevel | .prefectureCity, .ownLevel => some .periodicAssessment
  | .province, .nextLowerLevel | .prefectureCity, .nextLowerLevel =>
    some .supervisoryInspection
  | .county, _ => none

theorem provinceAndCityShareAssessmentAssignment (target : DigitalAssessmentTarget) :
    digitalAssessmentAssignment .province target =
      digitalAssessmentAssignment .prefectureCity target := by
  cases target <;> rfl

example : digitalAssessmentAssignment .province .nextLowerLevel =
    some .supervisoryInspection := by decide
example : digitalAssessmentAssignment .county .ownLevel = none := by decide

end LocalLaw.«江苏省».«本级».«江苏省数字经济促进条例»
