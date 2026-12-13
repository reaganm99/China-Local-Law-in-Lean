import Std

/- 《汕头市电力设施建设与保护条例》
汕头市人民代表大会常务委员会 · 索引公布日 2016-10-14
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市电力设施建设与保护条例»

/- 原文
第十一条　因供电能力不足需要增容改造但无预留公用电力配套设施用地的，经相关权利人同意和城乡规划行政管理部门批准后，由电网经营企业在公共区域增加电力设施布点和电力线路通道。
-/

/- 无预留用地的电力增容。供电不足需要增容改造且未预留用地，经相关权利人同意和规划部门批准后，由电网经营企业在公共区域增设设施布点和线路通道。 -/
def publicGridExpansionAuthorized (approved consent capacityUpgrade noReservedLand : Bool) : Bool :=
  approved && consent && capacityUpgrade && noReservedLand

theorem publicGridExpansionAuthorizedRule (consent capacityUpgrade noReservedLand : Bool) : publicGridExpansionAuthorized false consent capacityUpgrade noReservedLand = false := by
  rfl

example : publicGridExpansionAuthorized true true true true = true := by decide
example : publicGridExpansionAuthorized true false true true = false := by decide

/- 原文
第十七条　在依法批准征收并经公告的电力设施用地上或者依法划定的输电线路走廊范围内，任何单位和个人不得抢种作物或者抢建（含扩建、叠建）建（构）筑物；抢种或者抢建的，不予补偿。
-/

/- 电力设施用地及线路走廊内的抢种抢建。依法批准征收并公告的用地或者依法划定的线路走廊内，抢种、抢建均不得补偿。 -/
def noCompensationForRushedWork (approvedTaking announced designatedCorridor rushedPlanting rushedBuilding : Bool) : Bool :=
  (designatedCorridor || (approvedTaking && announced)) && (rushedPlanting || rushedBuilding)

theorem noCompensationForRushedWorkRule (approvedTaking announced rushedPlanting rushedBuilding : Bool) : noCompensationForRushedWork approvedTaking announced true rushedPlanting rushedBuilding = (rushedPlanting || rushedBuilding) := by
  rfl

example : noCompensationForRushedWork false false true false true = true := by decide
example : noCompensationForRushedWork true false false true false = false := by decide

/- 原文
第二十六条　新建居民住宅建设项目的供配电设施，应当按照城乡规划和电力设施建设规划的要求以及相关标准和规范，与建设项目主体工程同步设计、同步施工、同步投入使用。
-/

/- 新建居民住宅的供配电设施。设施须遵守城乡规划、电力设施建设规划和相关标准规范，并与主体工程同步设计、施工和投入使用。 -/
def residentialGridComplies (commissionedTogether designedTogether builtTogether urbanPlan gridPlan standards : Bool) : Bool :=
  commissionedTogether && designedTogether && builtTogether && urbanPlan && gridPlan && standards

theorem residentialGridCompliesRule (designedTogether builtTogether urbanPlan gridPlan standards : Bool) : residentialGridComplies false designedTogether builtTogether urbanPlan gridPlan standards = false := by
  rfl

example : residentialGridComplies true true true true true true = true := by decide
example : residentialGridComplies false true true true true true = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市电力设施建设与保护条例»
