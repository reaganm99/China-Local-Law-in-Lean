import Std

/- 《青岛市城市地下管线管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2020-03-26，施行日 2020-03-26
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城市地下管线管理条例»

/- 原文
第六条　地下管线产权单位和依法管理使用地下管线的单位（以下简称地下管线管理维护单位），负责所属地下管线的日常管理和运行维护工作。
-/

/- 所属地下管线的管理维护责任。产权单位和依法管理使用单位负责所属管线日常管理和运行维护。 -/
def owesRoutineCare (owner lawfulUser associatedPipeline : Bool) : Bool :=
  (owner || lawfulUser) && associatedPipeline

theorem lawfulUserResponsibleForOwnPipeline (owner : Bool) :
    owesRoutineCare owner true true = true := by simp [owesRoutineCare]

example : owesRoutineCare true false true = true := by decide
example : owesRoutineCare true true false = false := by decide

/- 原文
第四十六条　综合管廊本体及其附属设施的养护和运营管理由综合管廊运营管理单位负责，纳入综合管廊的地下管线养护以及日常管理由其管理维护单位负责，另有约定的除外。
-/

/- 综合管廊与入廊管线的默认责任主体。对管廊本体和附属设施分配运营管理责任，对入廊管线分配养护和日常管理责任。另有约定时交由约定确定。 -/
inductive ManagedAsset where
  | gallery
  | ancillaryFacility
  | enclosedPipeline

inductive ResponsibleParty where
  | galleryOperator
  | pipelineMaintainer
  deriving DecidableEq

def assignedParty (asset : ManagedAsset) (agreement : Option ResponsibleParty) :
    ResponsibleParty :=
  match agreement, asset with
  | some party, _ => party
  | none, .gallery => .galleryOperator
  | none, .ancillaryFacility => .galleryOperator
  | none, .enclosedPipeline => .pipelineMaintainer

theorem enclosedPipelineDefaultResponsibleParty :
    assignedParty .enclosedPipeline none = .pipelineMaintainer := rfl

example : assignedParty .ancillaryFacility none = .galleryOperator := by decide
example : assignedParty .enclosedPipeline (some .galleryOperator) ≠ .pipelineMaintainer := by decide

/- 原文
第五十六条　军事专用地下管线、工业企业内自备地下管线管理，按照国家有关规定执行。
-/

/- 工业企业内自备地下管线的规范转介。仅建模工业企业内自备地下管线的管理适用国家有关规定。 -/
inductive GoverningRules where
  | national
  deriving DecidableEq

def industrialPipelineReferral (withinIndustrialEnterprise selfProvided : Bool) :
    Option GoverningRules :=
  if withinIndustrialEnterprise && selfProvided then some .national else none

theorem industrialOwnPipelineRefersToNationalRules :
    industrialPipelineReferral true true = some .national := rfl

example : industrialPipelineReferral true true = some .national := by decide
example : industrialPipelineReferral true false = none := by decide

end LocalLaw.«山东省».«青岛市».«青岛市城市地下管线管理条例»
