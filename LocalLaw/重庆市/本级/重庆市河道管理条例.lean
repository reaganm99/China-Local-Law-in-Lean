import Std

/- 《重庆市河道管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
-/

namespace LocalLaw.«重庆市».«本级».«重庆市河道管理条例»

/- 原文
第二条　本市行政区域内的河道（包括湖泊、人工水道、行洪区）规划、保护、治理和利用等活动适用本条例，但是属于国家权限的事项除外。
-/

/- 河道管理条例的地域、事项及权限范围。重庆市行政区域内的河道及明确列举的水域，相关规划、保护、治理和利用等事项适用，国家权限事项除外。 -/
inductive WaterArea where
  | river | lake | artificialWaterway | floodConveyanceArea | other

def withinScope (inCity relevantActivity nationalJurisdiction : Bool) : WaterArea → Bool
  | .river | .lake | .artificialWaterway | .floodConveyanceArea =>
    inCity && relevantActivity && !nationalJurisdiction
  | .other => false

theorem national_jurisdiction_excluded (inCity activity : Bool) (area : WaterArea) :
    withinScope inCity activity true area = false := by
  cases area <;> cases inCity <;> cases activity <;> rfl

example : withinScope true true false .lake = true := rfl
example : withinScope true true false .other = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市河道管理条例»
