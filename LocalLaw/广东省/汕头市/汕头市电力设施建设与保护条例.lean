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


/- 《汕头市电力设施建设与保护条例》
汕头市人民代表大会常务委员会 · 索引公布日 2016-10-14
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市电力设施建设与保护条例».Extra29

/- 原文
第二十九条　架空电力线路的保护区：导线边线向外侧水平延伸并垂直于地面所形成的两平行面内的区域。在一般地区，各级电压等级导线的边线向外侧延伸的距离为：1---10千伏5米、35---110千伏10米、220千伏15米、500千伏20米。
在厂矿、城镇等人口密集地区，各电压等级导线的边线在计算导线最大风偏情况下，距离建筑物的最短水平安全距离为：10千伏1.5米、10千伏绝缘线路0.75米、35千伏3.0米、66---110千伏4.0米、154---220千伏5.0米、500千伏8.5米。
-/

/- 架空电力线路保护区及人口密集地区安全距离。一般地区从导线边线向外水平计量，人口密集地区按最大风偏时的建筑物水平距离计量，均以厘米表示 -/
def overheadExtensionCm (kv : Nat) : Option Nat :=
  if 1 ≤ kv ∧ kv ≤ 10 then some 500
  else if 35 ≤ kv ∧ kv ≤ 110 then some 1000
  else if kv = 220 then some 1500
  else if kv = 500 then some 2000
  else none

def denseAreaMinClearanceCm (kv : Nat) (insulated : Bool) : Option Nat :=
  if kv = 10 then some (if insulated then 75 else 150)
  else if kv = 35 then some 300
  else if 66 ≤ kv ∧ kv ≤ 110 then some 400
  else if 154 ≤ kv ∧ kv ≤ 220 then some 500
  else if kv = 500 then some 850
  else none

theorem overheadAt110 : overheadExtensionCm 110 = some 1000 := by decide
example : denseAreaMinClearanceCm 10 true = some 75 := by decide
example : overheadExtensionCm 34 = none := by decide

/- 原文
第三十条　电力电缆线路的保护区：
1.  地下电缆为电缆线路地面标桩两侧各0．75米所形成的两平行线内的区域；
2.  海底电缆一般为线路两侧各500米（海湾等狭窄海域为两侧各100米，海港区内为两侧各50米）所形成的两平行线内的海域；
3.  江河电缆一般不小于线路两侧各100米（中、小河流一般不小于各50米）所形成的两平行线内的水域。
-/

/- 地下、海底及江河电缆保护区边界。地下以地面标桩计量，海域和江河以线路计量，江河数值为每侧一般下限，均以厘米表示 -/
inductive CableLocation where
  | underground | ordinarySea | narrowSea | harbor | ordinaryRiver | smallOrMediumRiver

def cableSideWidthCm : CableLocation → Nat
  | .underground => 75
  | .ordinarySea => 50000
  | .narrowSea => 10000
  | .harbor => 5000
  | .ordinaryRiver => 10000
  | .smallOrMediumRiver => 5000

def meetsOrdinaryRiverMinimum (smallOrMedium : Bool) (sideWidthCm : Nat) : Bool :=
  decide (cableSideWidthCm (if smallOrMedium then .smallOrMediumRiver else .ordinaryRiver)
    ≤ sideWidthCm)

theorem harborCableWidth : cableSideWidthCm .harbor = 5000 := rfl
example : meetsOrdinaryRiverMinimum true 5000 = true := by decide
example : meetsOrdinaryRiverMinimum false 9999 = false := by decide

/- 原文
第三十一条　风力发电设施保护区为合理划定的风场区域。
-/

/- 风电保护区划定范围。以合理划定的风场区域为保护区 -/
def inWindProtectionZone (insideWindField reasonablyDelineated : Bool) : Bool :=
  insideWindField && reasonablyDelineated

theorem windZoneRequiresDelineation (inside : Bool) :
    inWindProtectionZone inside false = false := by simp [inWindProtectionZone]

example : inWindProtectionZone true true = true := rfl
example : inWindProtectionZone false true = false := rfl

/- 原文
第三十二条　电力设施附属的输水、输油、输煤、排灰、供热、送气管道保护区为发电厂、变电站外专用电力管道侧面向外延伸3米所形成的区域。
-/

/- 电力设施附属专用电力管道保护区。发电厂或变电站外的专用电力管道从侧面向外延伸三米 -/
def inAncillaryPipeProtectionZone
    (dedicatedPowerPipe outsidePlantOrStation : Bool) (sideOffsetCm : Nat) : Bool :=
  dedicatedPowerPipe && outsidePlantOrStation && decide (sideOffsetCm ≤ 300)

theorem pipeAtBoundary : inAncillaryPipeProtectionZone true true 300 = true := by decide
example : inAncillaryPipeProtectionZone true true 299 = true := by decide
example : inAncillaryPipeProtectionZone true true 301 = false := by decide

/- 原文
第四十六条　符合电力设施安全距离的相邻建（构）筑物及其他设施，因扩建、改建而影响电力设施安全，需采取必要的防护措施或者迁移电力设施的，建设单位应当与电力设施所有人或者其委托的管理人就所需费用等事项达成协议后，方可施工。
-/

/- 改扩建施工前的协议条件。相邻设施原符合安全距离，改扩建后影响安全且有必要防护或迁移时，须与所有人或受托管理人就费用等达成协议 -/
def meetsPreWorkAgreementCondition
    (initiallyCompliant expansionOrAlteration safetyAffected protectionOrMoveNeeded
      agreementWithOwnerOrDelegateOnCosts : Bool) : Bool :=
  !(initiallyCompliant && expansionOrAlteration && safetyAffected && protectionOrMoveNeeded) ||
    agreementWithOwnerOrDelegateOnCosts

theorem agreementRequiredBeforeWork :
    meetsPreWorkAgreementCondition true true true true false = false := rfl
example : meetsPreWorkAgreementCondition true true true true true = true := rfl
example : meetsPreWorkAgreementCondition true true false true false = true := rfl

end LocalLaw.«广东省».«汕头市».«汕头市电力设施建设与保护条例».Extra29
