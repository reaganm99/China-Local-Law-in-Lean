import Std

/- 《迪庆藏族自治州香格里拉城市管理条例》
迪庆藏族自治州人民代表大会常务委员会 · 索引公布日 2018-10-09，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州香格里拉城市管理条例»

/- 原文
第十一条　建筑施工现场应当符合相关要求，实行封闭施工管理，周边设置围档。围档高度不得低于1.8米，城区主要路段围档高度不得低于2.5米。
建筑施工现场出入口应当设置清洗设施，出入的运输车辆应当保持清洁。运输散装建筑材料、渣土等应当密闭、包扎或者覆盖，避免泄漏、遗撒。
建筑垃圾应当按照要求进行处置。
-/

/- 第一款围挡高度。施工围挡一般至少180厘米，城区主要路段至少250厘米 -/
def minimumEnclosureHeightCm (mainUrbanRoad : Bool) : Nat :=
  if mainUrbanRoad then 250 else 180

def enclosureHeightComplies (mainUrbanRoad : Bool) (heightCm : Nat) : Prop :=
  minimumEnclosureHeightCm mainUrbanRoad ≤ heightCm

theorem main_road_height_meets_general_minimum (height : Nat)
    (h : enclosureHeightComplies true height) : enclosureHeightComplies false height :=
  Nat.le_trans (by decide : 180 ≤ 250) h

example : enclosureHeightComplies true 250 := by
  unfold enclosureHeightComplies minimumEnclosureHeightCm
  decide
example : ¬ enclosureHeightComplies true 249 := by
  unfold enclosureHeightComplies minimumEnclosureHeightCm
  decide

/- 原文
第十八条　城市市容和环境卫生管理实行责任制。
建（构）筑物或者其他设施、场所的所有权人是市容和环境卫生责任人。所有权人、使用人、管理人之间约定管理责任的，从其约定。
市容和环境卫生责任人不明确的，由环境卫生主管部门确定。
-/

/- 市容和环境卫生责任人。有管理责任约定的从约定，责任人明确且无约定时以所有权人为责任人，责任人不明确时由环境卫生主管部门确定 -/
inductive Responsibility where
  | owner | agreedParty | authorityDetermination
  deriving DecidableEq

def sanitationResponsibility (agreement ownerIdentified : Bool) : Responsibility :=
  if agreement then .agreedParty
  else if ownerIdentified then .owner
  else .authorityDetermination

theorem authority_determines_unclear_responsibility :
    sanitationResponsibility false false = .authorityDetermination := rfl

example : sanitationResponsibility true true = .agreedParty := rfl
example : sanitationResponsibility false true ≠ .authorityDetermination := by decide

end LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州香格里拉城市管理条例»
