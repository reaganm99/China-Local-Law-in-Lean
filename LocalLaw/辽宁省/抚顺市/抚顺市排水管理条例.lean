import Std

/- 《抚顺市排水管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2020-11-24，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市排水管理条例»

/- 原文
第三条　本条例所称排水是指对排入排水设施的产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放的行为。
本条例所称排水设施，包括排水管网、泵站、污水处理厂及其附属设施。排水设施分为公共排水设施和自用排水设施。公共排水设施是指提供公共服务的排水设施；自用排水设施是指供本区域特定单位或者个体经营者专用的排水设施。
本条例所称排水户，包括工业、建筑、餐饮、医疗等排放产业废水、生活污水活动的企业事业机关单位、个体工商户。
-/

/- 第三条的排水户定义。从事产业废水或生活污水排放活动的企业事业机关单位或个体工商户属于排水户 -/
def DrainageUser (organization individualBusiness industrial domestic : Prop) : Prop :=
  (organization ∨ individualBusiness) ∧ (industrial ∨ domestic)

theorem householdBusinessWithDomesticWastewaterIsDischarger
    {organization individualBusiness industrial domestic : Prop}
    (hBusiness : individualBusiness) (hDomestic : domestic) :
    DrainageUser organization individualBusiness industrial domestic :=
  ⟨Or.inr hBusiness, Or.inr hDomestic⟩

example : DrainageUser False True False True := by
  unfold DrainageUser
  decide

example : ¬ DrainageUser True False False False := by
  unfold DrainageUser
  decide

/- 原文
第二十四条　禁止下列损害排水与污水处理设施的行为:
（一）损毁、盗窃排水与污水处理设施；
（二）穿凿、堵塞排水与污水处理设施；
（三）向排水与污水处理设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（四）向排水与污水处理设施倾倒垃圾、渣土、施工泥浆等废弃物；
（五）建设占压排水与污水处理设施的建筑物、构筑物或者其他设施；
（六）其他危及排水与污水处理设施安全的活动。
-/

/- 第二十四条第四项和第五项。禁止向设施倾倒所列废弃物，也禁止建设占压设施的建筑物、构筑物等设施 -/
def ProhibitedWasteDumpOrConstruction (dumpedWasteIntoFacility builtOverFacility : Prop) : Prop :=
  dumpedWasteIntoFacility ∨ builtOverFacility

theorem buildingOverFacilityIsProhibited {dumpedWasteIntoFacility builtOverFacility : Prop}
    (h : builtOverFacility) : ProhibitedWasteDumpOrConstruction dumpedWasteIntoFacility builtOverFacility :=
  Or.inr h

example : ProhibitedWasteDumpOrConstruction True False := by
  unfold ProhibitedWasteDumpOrConstruction
  decide

example : ¬ ProhibitedWasteDumpOrConstruction False False := by
  unfold ProhibitedWasteDumpOrConstruction
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市排水管理条例»


/- 《抚顺市排水管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2020-11-24，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市排水管理条例».Extra28

/- 原文
第二十八条　排水和污水处理运行设备应配备备用电源，确保相应设备正常运行。
-/

/- 全文。排水与污水处理运行设备应配备备用电源保障运行。 -/
def drainageBackupPower28 (drainageEquipment sewageTreatmentEquipment backupPower continuedOperation : Bool) : Bool := (drainageEquipment || sewageTreatmentEquipment) && backupPower && continuedOperation
theorem drainageBackupPower28Positive : drainageBackupPower28 false true true true = true := rfl
example : drainageBackupPower28 false true true true = true := rfl
example : drainageBackupPower28 false true false true = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市排水管理条例».Extra28
