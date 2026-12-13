import Std

/- 《通化市文明祭祀条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
-/

namespace LocalLaw.«吉林省».«通化市».«通化市文明祭祀条例»

/- 原文
第六条　城市管理行政执法部门负责查处城区内违反本条例规定的焚烧祭祀用品行为。
民政部门负责查处辖区内殡葬场所违反本条例规定的焚烧祭祀用品行为。
林业、公安、应急管理等部门依法履行相关职责。
-/

/- 殡葬场所执法分工。辖区内殡葬场所违反条例焚烧祭祀用品的行为由民政部门查处。 -/
def article6CivilAffairs (inJurisdiction atFuneralSite prohibitedBurning : Bool) : Bool :=
  inJurisdiction && atFuneralSite && prohibitedBurning

theorem article6_civil_affairs_assignment : article6CivilAffairs true true true = true := by decide

example : article6CivilAffairs true true true = true := by decide
example : article6CivilAffairs false true true = false := by decide

/- 原文
第十二条　本条例自2020年1月1日起施行。
-/

/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article12HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20200101)

theorem article12_prior_day : article12HasStarted 2019 12 31 = false := by decide

example : article12HasStarted 2020 1 1 = true := by decide
example : article12HasStarted 2019 12 31 = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市文明祭祀条例»
