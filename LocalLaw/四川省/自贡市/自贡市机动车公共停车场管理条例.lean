import Std

/- 《自贡市机动车公共停车场管理条例》
自贡市人民代表大会常务委员会 · 索引公布日 2026-05-29，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市机动车公共停车场管理条例»

/- 原文
第二条　自贡市城镇开发边界内以及市、县级人民政府确定实行城市化管理区域内的机动车公共停车场的规划、建设和管理等活动适用本条例。
公共交通、道路客（货）运、危险物品运输等车辆专用的停车场，以及仅供本单位、本住宅区等特定对象停放车辆的专用停车场（站、泊位）的规划、建设和管理等活动不适用本条例。
-/

/- 公共停车场适用范围。一般公共停车场须位于规定区域，专用停车场排除 -/
inductive Article2Facility where
  | publicParking | dedicatedTransport | dedicatedUsers
  deriving DecidableEq

def article2Applies (insideUrbanBoundary urbanManagementArea : Bool)
    (facility : Article2Facility) : Bool :=
  (insideUrbanBoundary || urbanManagementArea) && decide (facility = .publicParking)

theorem dedicatedFacilityExcludedInEitherArea (inside managed : Bool)
    (facility : Article2Facility) (dedicated : facility ≠ .publicParking) :
    article2Applies inside managed facility = false := by
  cases facility with
  | publicParking => exact False.elim (dedicated rfl)
  | dedicatedTransport => simp [article2Applies]
  | dedicatedUsers => simp [article2Applies]

example : article2Applies false true .publicParking = true := by decide
example : article2Applies false false .publicParking = false := by decide
example : article2Applies true true .dedicatedUsers = false := by decide

end LocalLaw.«四川省».«自贡市».«自贡市机动车公共停车场管理条例»
