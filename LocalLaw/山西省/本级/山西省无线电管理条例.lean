import Std

/- 《山西省无线电管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2017-05-19，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
-/

namespace LocalLaw.«山西省».«本级».«山西省无线电管理条例»

/- 原文
第二十一条　广播电视、公安、气象、民航、铁路、电力、轨道交通、公众移动通信等设台较多的单位，应当确定专职人员，做好本单位无线电管理工作。
-/

/- 设台较多单位的内部管理。以是否设台较多判定是否负有确定专职人员的义务，专职人员负责本单位无线电管理 -/
inductive RadioSector where
  | broadcasting | meteorology | railway | electricity | other

structure RadioOrganization where
  sector : RadioSector
  operatesManyStations : Bool

def requiresDedicatedRadioStaff (organization : RadioOrganization) : Bool :=
  organization.operatesManyStations

theorem radioSectorAloneDoesNotRequireStaff (sector : RadioSector) :
    requiresDedicatedRadioStaff ⟨sector, false⟩ = false := by
  rfl

example : requiresDedicatedRadioStaff ⟨.railway, true⟩ = true := by decide
example : requiresDedicatedRadioStaff ⟨.broadcasting, false⟩ = false := by decide

/- 原文
第二十二条　除微功率短距离无线电发射设备外，生产或者进口其他无线电发射设备的，应当按照国家规定取得型号核准证，设备应当具有型号核准代码。
-/

/- 无线电发射设备型号核准。对生产、进口的无线电发射设备适用型号核准证及型号核准代码要求，微功率短距离无线电发射设备除外 -/
inductive EquipmentActivity where
  | manufacture | importation | other

def radioTypeApprovalRequired (activity : EquipmentActivity)
    (isLowPowerShortRange : Bool) : Bool :=
  match activity with
  | .manufacture | .importation => !isLowPowerShortRange
  | .other => false

def satisfiesRadioTypeApproval (activity : EquipmentActivity)
    (isLowPowerShortRange hasCertificate hasApprovalCode : Bool) : Bool :=
  !radioTypeApprovalRequired activity isLowPowerShortRange ||
    (hasCertificate && hasApprovalCode)

theorem shortRangeLowPowerExemption :
    radioTypeApprovalRequired .manufacture true = false ∧
    radioTypeApprovalRequired .importation true = false := by
  decide

example : satisfiesRadioTypeApproval .importation false true true = true := by decide
example : satisfiesRadioTypeApproval .manufacture false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省无线电管理条例»
