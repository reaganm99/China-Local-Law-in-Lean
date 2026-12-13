import Std

/- 《漳州市海绵城市建设管理条例》
漳州市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市海绵城市建设管理条例»

/- 原文
第二十条　禁止实施下列危害行为：
（一）向海绵城市设施倾倒生活垃圾、建筑垃圾等易堵塞物；
（二）向海绵城市设施排放、倾倒有毒有害、易燃易爆、腐蚀性废液和废渣；
（三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
（四）将污水排入雨水管道、城区河道、明沟、暗渠等海绵城市设施；
（五）破坏或者擅自移动海绵城市设施警示标识；
（六）其他危害海绵城市设施的行为。
-/

/- 第二十条第三、五项所列设施及标识行为。禁止损毁、穿凿设施及破坏警示标识，拆卸、移动、占压设施或移动标识则涉及是否擅自实施 -/
inductive Article20FacilityAct where
  | damage
  | pierce
  | dismantle
  | moveFacility
  | occupyFacility
  | damageWarningSign
  | moveWarningSign

def article20_prohibitedFacilityAct (act : Article20FacilityAct) (authorized : Bool) : Bool :=
  match act with
  | .damage | .pierce | .damageWarningSign => true
  | .dismantle | .moveFacility | .occupyFacility | .moveWarningSign => !authorized

theorem article20_damageProhibitedRegardlessOfAuthorization (authorized : Bool) :
    article20_prohibitedFacilityAct .damage authorized = true ∧
    article20_prohibitedFacilityAct .damageWarningSign authorized = true :=
  ⟨rfl, rfl⟩

example : article20_prohibitedFacilityAct .moveWarningSign false = true := by decide
example : article20_prohibitedFacilityAct .moveWarningSign true = false := by decide
example : article20_prohibitedFacilityAct .damage true = true := by decide

end LocalLaw.«福建省».«漳州市».«漳州市海绵城市建设管理条例»


/- 《漳州市海绵城市建设管理条例》
漳州市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市海绵城市建设管理条例».Extra29

/- 原文
第二十九条　本条例关于县（区）人民政府的职责，适用于各市属开发区（投资区）管理委员会。
-/

/- 海绵城市建设管理条例所规定的县（区）人民政府职责。将上述职责适用于各市属开发区和投资区管理委员会。 -/
inductive Body where
  | countyOrDistrictGovernment
  | developmentZoneCommittee (municipal : Bool)
  | investmentZoneCommittee (municipal : Bool)
  | other

def countyDutyApplies (isDutyUnderThisOrdinance : Bool) (body : Body) : Bool :=
  isDutyUnderThisOrdinance &&
    match body with
    | .countyOrDistrictGovernment => true
    | .developmentZoneCommittee municipal => municipal
    | .investmentZoneCommittee municipal => municipal
    | .other => false

theorem city_zone_committees_share_county_duties (isDutyUnderThisOrdinance : Bool) :
    countyDutyApplies isDutyUnderThisOrdinance (.developmentZoneCommittee true) =
      countyDutyApplies isDutyUnderThisOrdinance .countyOrDistrictGovernment ∧
    countyDutyApplies isDutyUnderThisOrdinance (.investmentZoneCommittee true) =
      countyDutyApplies isDutyUnderThisOrdinance .countyOrDistrictGovernment := by
  exact ⟨rfl, rfl⟩

example : countyDutyApplies true (.developmentZoneCommittee true) = true := by decide
example : countyDutyApplies true (.investmentZoneCommittee true) = true := by decide
example : countyDutyApplies true (.developmentZoneCommittee false) = false := by decide
example : countyDutyApplies false (.investmentZoneCommittee true) = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市海绵城市建设管理条例».Extra29
