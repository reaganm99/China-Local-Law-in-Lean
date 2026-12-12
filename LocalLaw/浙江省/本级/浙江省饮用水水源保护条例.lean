import Std

/- 《浙江省饮用水水源保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
-/

namespace LocalLaw.«浙江省».«本级».«浙江省饮用水水源保护条例»

/- 原文
第十一条　设区的市、县（市）的饮用水水源地，由设区的市、县（市）水行政主管部门会同发展改革、生态环境、自然资源、住房城乡建设、疾病预防控制、交通运输等部门进行科学论证，提出意见，经本级人民政府同意后报省水行政主管部门确定；跨行政区域的，由相关人民政府协商后提出意见，报省水行政主管部门确定；协商不成的，由省水行政主管部门会同同级发展改革、生态环境、自然资源、住房城乡建设、疾病预防控制、交通运输等部门提出意见，报省人民政府批准。
-/

/- 全条的意见报送及决定机关。区分本行政区域、跨区域协商成功及协商不成三种路径 -/
inductive SourceConsultation where
  | withinJurisdiction
  | crossRegionAgreed
  | crossRegionUnresolved
  deriving DecidableEq

inductive SourceDecisionRoute where
  | localConsentThenProvincialWaterDetermination
  | agreedOpinionThenProvincialWaterDetermination
  | jointProvincialOpinionThenGovernmentApproval
  deriving DecidableEq

def sourceDecisionRoute : SourceConsultation → SourceDecisionRoute
  | .withinJurisdiction => .localConsentThenProvincialWaterDetermination
  | .crossRegionAgreed => .agreedOpinionThenProvincialWaterDetermination
  | .crossRegionUnresolved => .jointProvincialOpinionThenGovernmentApproval

theorem failedConsultationRequiresProvincialApproval (consultation : SourceConsultation) :
    sourceDecisionRoute consultation = .jointProvincialOpinionThenGovernmentApproval ↔
      consultation = .crossRegionUnresolved := by
  cases consultation <;> simp [sourceDecisionRoute]

example : sourceDecisionRoute .crossRegionAgreed =
    .agreedOpinionThenProvincialWaterDetermination := rfl
example : sourceDecisionRoute .withinJurisdiction ≠
    .jointProvincialOpinionThenGovernmentApproval := by decide

/- 原文
第十四条　开采地下水作为饮用水水源的，应当遵守国家和省有关地下水保护和开采的规定，防止水体污染、水源枯竭和地面沉降、地面塌陷等地质灾害的发生。除发生特别严重干旱或者供水安全事故需要应急用水外，禁止开采深层承压地下水。
-/

/- 深层承压地下水开采的禁止及例外。禁令例外需同时具有应急用水需求和特别严重干旱或供水安全事故之一 -/
def deepConfinedExtractionProhibited
    (exceptionalDrought supplySafetyIncident emergencyWaterNeeded : Bool) : Bool :=
  !((exceptionalDrought || supplySafetyIncident) && emergencyWaterNeeded)

theorem emergencyNeedAloneDoesNotLiftBan (emergencyWaterNeeded : Bool) :
    deepConfinedExtractionProhibited false false emergencyWaterNeeded = true := by
  cases emergencyWaterNeeded <;> rfl

example : deepConfinedExtractionProhibited true false false = true := rfl
example : deepConfinedExtractionProhibited false true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省饮用水水源保护条例»
