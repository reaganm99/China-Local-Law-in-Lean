import Std

/- 《周口市城市市容和环境卫生管理条例》
周口市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
-/

namespace LocalLaw.«河南省».«周口市».«周口市城市市容和环境卫生管理条例»

/- 原文
第八条　任何单位和个人享有整洁、优美、宜居的城市市容环境的权利，负有维护市容整洁、保持环境卫生的义务，对违反城市市容和环境卫生规定的行为有权进行劝阻、举报和投诉。
鼓励单位和个人为城市市容和环境卫生工作提供技术、资金支持，开展志愿服务活动。
-/

/- 单位和个人的市容环境权利义务。维护市容整洁和环境卫生是义务，对违规行为可劝阻、举报和投诉，技术、资金支持及志愿服务属于鼓励事项。 -/
def sanitationDutyMet (cleanAppearance sanitaryEnvironment : Bool) : Prop :=
  cleanAppearance = true ∧ sanitaryEnvironment = true

def sanitationResponseProtected (violation : Bool) (response : Fin 3) : Prop :=
  violation = true ∧ (response = 0 ∨ response = 1 ∨ response = 2)

theorem sanitationDutyIndependentOfVolunteering {clean sanitary volunteer : Bool}
    (h : sanitationDutyMet clean sanitary ∧ volunteer = false) : sanitary = true := h.1.2

example : sanitationDutyMet true true ∧ false = false ∧ sanitationResponseProtected true 2 := by
  unfold sanitationDutyMet sanitationResponseProtected
  decide
example : ¬ sanitationDutyMet true false ∧ ¬ sanitationResponseProtected false 1 := by
  unfold sanitationDutyMet sanitationResponseProtected
  decide

/- 原文
第十七条　新建建筑物外墙或者顶部安装的空调外机、太阳能板（管）、防盗网等设施设备，应当规范设置。
-/

/- 新建建筑外墙或顶部的所列设施设备。在新建建筑物外墙或顶部安装本条所指设备时，应规范设置。 -/
def equipmentInstallationDuty (newBuilding exteriorWall roof listedEquipment : Bool) : Prop :=
  newBuilding = true ∧ (exteriorWall = true ∨ roof = true) ∧ listedEquipment = true

theorem roofEquipmentRequiresConformingInstallation (exteriorWall : Bool) :
    equipmentInstallationDuty true exteriorWall true true :=
  ⟨rfl, Or.inr rfl, rfl⟩

example : equipmentInstallationDuty true true false true := by
  unfold equipmentInstallationDuty
  decide
example : ¬ equipmentInstallationDuty false false true true := by
  unfold equipmentInstallationDuty
  decide

end LocalLaw.«河南省».«周口市».«周口市城市市容和环境卫生管理条例»
