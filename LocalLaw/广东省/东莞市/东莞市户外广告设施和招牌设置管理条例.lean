import Std

/- 《东莞市户外广告设施和招牌设置管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2021-05-31，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市户外广告设施和招牌设置管理条例»

/- 原文
第五十二条　按照规定设立的园区管理委员会比照镇人民政府（街道办事处）职责负责辖区范围内户外广告设施和招牌设置管理活动。
-/

/- 依法设立的园区管理委员会在本辖区承担户外广告设施和招牌设置管理职责。。对户外广告设施和招牌两类设置管理活动，核对园区管理委员会是否按规定设立、活动是否在其辖区、事项是否属于镇人民政府或街道办事处的对应职责。 -/
inductive SettingKind where
  | outdoorAdvertisingFacility
  | sign
  | other
  deriving DecidableEq

def parkCommitteeManages (establishedAsPrescribed inJurisdiction townOrStreetDuty : Bool)
    (kind : SettingKind) : Bool :=
  establishedAsPrescribed && inJurisdiction && townOrStreetDuty &&
    (decide (kind = .outdoorAdvertisingFacility) || decide (kind = .sign))

theorem parkCommitteeFollowsTownDuties (townOrStreetDuty : Bool) :
    parkCommitteeManages true true townOrStreetDuty .outdoorAdvertisingFacility = townOrStreetDuty ∧
      parkCommitteeManages true true townOrStreetDuty .sign = townOrStreetDuty := by
  cases townOrStreetDuty <;> decide

example : parkCommitteeManages true true true .sign = true := by decide
example : parkCommitteeManages true false true .outdoorAdvertisingFacility = false := by decide
example : parkCommitteeManages false true true .sign = false := by decide
example : parkCommitteeManages true true true .other = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市户外广告设施和招牌设置管理条例»
