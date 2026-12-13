import Std

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612875c21633a5
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国农业技术推广法》办法»

/- 原文
第四条　县级以上人民政府农业、林业、水利、畜牧、水产、农业机械等行政部门（以下统称农业技术推广行政部门）按照各自的职责，负责本行政区域内有关的农业技术推广工作。同级人民政府科学技术行政部门对农业技术推广工作进行指导。
-/

/- 本行政区域内的农业技术推广职责及同级科技指导。县级以上农业技术推广行政部门按职责负责本行政区推广工作，同级科技行政部门承担指导职责。 -/
def promotionResponsibility (atLeastCounty promotionDepartment inTerritory withinRemit : Bool) : Bool :=
  atLeastCounty && promotionDepartment && inTerritory && withinRemit

def scienceGuidance (sameLevel scienceDepartment : Bool) : Bool :=
  sameLevel && scienceDepartment

theorem localMatterHasPromotionAndGuidance (inTerritory withinRemit : Bool)
    (hLocal : inTerritory = true) (hRemit : withinRemit = true) :
    promotionResponsibility true true inTerritory withinRemit = true ∧
      scienceGuidance true true = true := by
  simp [promotionResponsibility, scienceGuidance, hLocal, hRemit]

example : promotionResponsibility true true true true = true := by decide
example : promotionResponsibility true true false true = false := by decide
example : scienceGuidance false true = false := by decide

/- 原文
第十七条　农业技术推广行政部门和农业技术推广机构应当与农业科研单位、有关学校密切协作，实行"农科教"结合，普及农业技术知识，推广农业科技成果，开展技术咨询、技术服务、技术开发，对农业生产中的技术难题，应当列入科研课题联合攻关。
-/

/- 推广协作及农业生产技术难题联合攻关。农业技术推广行政部门和机构与农业科研单位、有关学校协作，并将农业生产中的技术难题列入科研课题联合攻关。 -/
def collaborationDuties (promotionDepartment promotionInstitution agriculturalProduction technicalProblem : Bool) :
    Bool × Bool :=
  let covered := promotionDepartment || promotionInstitution
  (covered, covered && agriculturalProduction && technicalProblem)

theorem promotionBodyMustCollaborateAndAddressTechnicalProblem
    (department institution : Bool) (hBody : (department || institution) = true) :
    collaborationDuties department institution true true = (true, true) := by
  simp [collaborationDuties, hBody]

example : collaborationDuties false true true true = (true, true) := by decide
example : collaborationDuties true false true false = (true, false) := by decide
example : collaborationDuties false false true true = (false, false) := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国农业技术推广法》办法»
