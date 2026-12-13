import Std

/- 《临沧市南汀河保护管理条例》
临沧市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市南汀河保护管理条例»

/- 原文
第九条　南汀河流域保护管理实行目标责任制和市、县区、乡（镇、街道）、村（社区）四级河（湖）长制，各级河（湖）长负责协调相应的保护管理工作。
-/

/- 南汀河流域保护管理。保护管理同时实行目标责任制和四级河（湖）长制，各级河（湖）长协调对应层级的工作。 -/
def article9Requirements (targets city county township village : Bool) : Bool :=
  targets && city && county && township && village

theorem missing_target_responsibility (city county township village : Bool) :
    article9Requirements false city county township village = false := by
  rfl

example : article9Requirements true true true true true = true := by decide
example : article9Requirements true true true true false = false := by decide

/- 原文
第二十七条　在南汀河保护管理范围内从事生产、经营、储存、运输危险化学品等可能发生水污染事故的单位和个人，应当制定水污染事故应急方案，并报所在县区行业行政部门备案。
-/

/- 南汀河保护管理范围内可能发生水污染事故的单位和个人的方案备案。在保护管理范围内开展可能发生水污染事故的活动时，须制定应急方案，并向所在县区行业行政部门备案。 -/
def article27Requirements (inScope pollutionRisk plan filedWithLocalSectorOffice : Bool) : Bool :=
  !(inScope && pollutionRisk) || (plan && filedWithLocalSectorOffice)

theorem plan_alone_insufficient :
    article27Requirements true true true false = false := by decide

example : article27Requirements true true true true = true := by decide
example : article27Requirements true true false true = false := by decide
example : article27Requirements false true false false = true := by decide

end LocalLaw.«云南省».«临沧市».«临沧市南汀河保护管理条例»
