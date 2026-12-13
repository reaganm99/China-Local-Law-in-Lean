import Std

/- 《福州市历史文化名城保护条例》
福州市人民代表大会常务委员会 · 索引公布日 2021-12-22，施行日 2021-12-22
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
-/

namespace LocalLaw.«福建省».«福州市».«福州市历史文化名城保护条例»

/- 原文
第十二条　市历史文化名城保护管理机构负责组织编制和调整历史文化名城保护名录。
市历史文化名城保护管理机构应当会同自然资源和规划、城乡建设、文化和旅游、文物、住房保障和房产管理等主管部门和园林部门，普查本市的历史文化资源，发现具有保护价值的，及时提出将其列入保护名录的意见。
除国务院和福建省人民政府批准公布的保护项目外，对拟列入保护名录的保护项目，市历史文化名城保护管理机构应当会同有关部门组织专家论证并向社会公示，报市人民政府批准后公布。
-/

/- 拟列入保护名录的市级程序。国务院或省政府批准公布的保护项目除外，其余拟列入项目须组织专家论证、向社会公示并报市政府批准后公布 -/
def requiresMunicipalListingProcedure
    (proposedForListing stateApprovedAndPublished provinceApprovedAndPublished : Bool) : Bool :=
  proposedForListing && !(stateApprovedAndPublished || provinceApprovedAndPublished)

theorem provincialPublicationExemptsMunicipalProcedure (proposed statePublished : Bool) :
    requiresMunicipalListingProcedure proposed statePublished true = false := by
  cases proposed <;> cases statePublished <;> rfl

example : requiresMunicipalListingProcedure true false false = true := rfl
example : requiresMunicipalListingProcedure true true false = false := rfl

/- 原文
第十八条　历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群的保护范围包括核心保护范围、建设控制地带。必要时，可以在建设控制地带外划定环境协调区，具体范围由市历史文化名城保护管理机构会同自然资源和规划、城乡建设、文物等相关主管部门确定，并列入保护规划，依法报经批准后公布。
-/

/- 环境协调区的划定与公布。必要时可在建设控制地带外划定环境协调区，具体范围由有关机构会同确定、列入保护规划并依法报经批准后公布 -/
def canPublishCoordinationZone
    (necessary outsideConstructionControl jointlyDetermined inProtectionPlan approved : Bool) : Prop :=
  necessary = true ∧ outsideConstructionControl = true ∧ jointlyDetermined = true ∧
    inProtectionPlan = true ∧ approved = true

theorem coordinationZonePublicationRequiresApproval
    (necessary outsideControl jointlyDetermined inPlan approved : Bool)
    (conditions : canPublishCoordinationZone necessary outsideControl jointlyDetermined inPlan approved) :
    approved = true :=
  conditions.2.2.2.2

example : canPublishCoordinationZone true true true true true := by
  unfold canPublishCoordinationZone
  decide

example : ¬ canPublishCoordinationZone true false true true true := by
  unfold canPublishCoordinationZone
  decide

end LocalLaw.«福建省».«福州市».«福州市历史文化名城保护条例»
