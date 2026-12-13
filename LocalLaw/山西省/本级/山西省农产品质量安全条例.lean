import Std

/- 《山西省农产品质量安全条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
-/

namespace LocalLaw.«山西省».«本级».«山西省农产品质量安全条例»

/- 原文
第十二条　县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门对下列农产品产地进行重点监测：
（一）作为粮食生产功能区、特色农产品优势区的；
（二）位于城市郊区、工矿企业周边的；
（三）位于国道、省道等重要交通干线两旁的；
（四）其他依法需要重点监测的。
-/

/- 农产品产地重点监测范围。功能区、优势区、城市郊区、工矿企业周边、重要交通干线两旁或其他依法需要重点监测的产地纳入重点监测 -/
structure OriginCharacteristics where
  grainProductionZone : Bool
  specialtyAdvantageZone : Bool
  urbanOutskirts : Bool
  nearIndustrialOrMiningEnterprise : Bool
  besideMajorTransportRoute : Bool
  otherLegalGround : Bool

def requiresPriorityMonitoring (origin : OriginCharacteristics) : Bool :=
  origin.urbanOutskirts || origin.grainProductionZone || origin.specialtyAdvantageZone ||
    origin.nearIndustrialOrMiningEnterprise || origin.besideMajorTransportRoute ||
    origin.otherLegalGround

theorem urbanOutskirtsRequirePriorityMonitoring (origin : OriginCharacteristics)
    (h : origin.urbanOutskirts = true) : requiresPriorityMonitoring origin = true := by
  simp [requiresPriorityMonitoring, h]

example : requiresPriorityMonitoring ⟨false, false, false, false, false, true⟩ = true := by decide
example : requiresPriorityMonitoring ⟨false, false, false, false, false, false⟩ = false := by decide

/- 原文
第十六条　县级以上人民政府农业农村、林业草原主管部门应当根据本地区实际情况，制定保障农产品质量安全的生产技术要求和操作规程并组织实施，加强对农产品生产经营者的培训、指导和监督。
-/

/- 主管部门的组织与服务职责。农业农村及林业草原主管部门应结合本地实际制定要求与规程、组织实施，并加强对生产经营者的培训、指导和监督 -/
structure AdministrativeMeasures where
  adaptedToLocalConditions : Bool
  setsProductionRequirements : Bool
  setsOperatingRules : Bool
  organizesImplementation : Bool
  strengthensTraining : Bool
  strengthensGuidance : Bool
  strengthensSupervision : Bool

def fulfillsAdministrativeDuties (measures : AdministrativeMeasures) : Bool :=
  measures.adaptedToLocalConditions && measures.setsProductionRequirements &&
    measures.setsOperatingRules && measures.organizesImplementation &&
    measures.strengthensTraining && measures.strengthensGuidance &&
    measures.strengthensSupervision

theorem allAdministrativeElementsSuffice (m : AdministrativeMeasures)
    (hLocal : m.adaptedToLocalConditions = true)
    (hRequirements : m.setsProductionRequirements = true)
    (hRules : m.setsOperatingRules = true)
    (hImplementation : m.organizesImplementation = true)
    (hTraining : m.strengthensTraining = true)
    (hGuidance : m.strengthensGuidance = true)
    (hSupervision : m.strengthensSupervision = true) :
    fulfillsAdministrativeDuties m = true := by
  simp [fulfillsAdministrativeDuties, hLocal, hRequirements, hRules, hImplementation,
    hTraining, hGuidance, hSupervision]

example : fulfillsAdministrativeDuties ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : fulfillsAdministrativeDuties ⟨true, true, true, false, true, true, true⟩ = false := by decide

end LocalLaw.«山西省».«本级».«山西省农产品质量安全条例»
