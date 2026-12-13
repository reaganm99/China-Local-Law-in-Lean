import Std

/- 《邯郸市滏阳河管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612816785d572f
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市滏阳河管理条例»

/- 原文
第十二条　滏阳河堤防、工程设施以及经整治后增加的土地等，未经市人民政府水行政主管部门批准，任何单位和个人不得填堵、拆毁或者占用。
-/

/- 滏阳河堤防、工程设施及整治后增加的土地等。对列明对象实施填堵、拆毁或占用，缺少市水行政主管部门批准即触发本条禁止 -/
def prohibitedWithoutRiverApproval
    (coveredObject filling demolition occupation cityWaterAuthorityApproval : Bool) : Bool :=
  coveredObject && (filling || demolition || occupation) && !cityWaterAuthorityApproval

theorem approval_excludesArticle12Prohibition (filling demolition occupation : Bool) :
    prohibitedWithoutRiverApproval true filling demolition occupation true = false := by
  cases filling <;> cases demolition <;> cases occupation <;> decide

example : prohibitedWithoutRiverApproval true false false true false = true := by decide
example : prohibitedWithoutRiverApproval false false false true false = false := by decide

/- 原文
第二十三条　市人民政府水行政主管部门根据滏阳河流域规划、市水中长期供求计划和各用水单位申报的年度用水计划，制定滏阳河年度水量分配方案和调度计划，并负责监督实施。
供水工程管理单位遇水、旱灾害年份，应当采取应急工程措施和必要的调控手段，保证城市生活和重点企业的基本用水量。所增加费用，经市人民政府核定后，由受益单位负担。
-/

/- 灾害年份供水增加费用负担。以水、旱灾害年份的增加费用为范围，受益单位须在市政府核定后负担 -/
def bearsAdditionalWaterSupplyCosts
    (disasterYear extraSupplyCost cityGovernmentVerified beneficiary : Bool) : Bool :=
  disasterYear && extraSupplyCost && cityGovernmentVerified && beneficiary

theorem unverifiedCosts_doNotTriggerBeneficiaryDuty
    (disasterYear extraSupplyCost beneficiary : Bool) :
    bearsAdditionalWaterSupplyCosts disasterYear extraSupplyCost false beneficiary = false := by
  cases disasterYear <;> cases extraSupplyCost <;> cases beneficiary <;> decide

example : bearsAdditionalWaterSupplyCosts true true true true = true := by decide
example : bearsAdditionalWaterSupplyCosts true true true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市滏阳河管理条例»


/- 《邯郸市滏阳河管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612816785d572f
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市滏阳河管理条例».Extra13

/- 原文
第十三条　滏阳河河道的管理范围包括：
有堤防河段河道的管理范围为两岸堤防、堤防之间的水域、滩地，以及从堤防外堤脚向外延伸30米，市中心城区河段从堤防外堤脚向外延伸50米；
无堤防河道的管理范围为规划河道内的水域、滩地，以及从规划河道两岸上口边缘向外延伸30米，市中心城区河段从规划河道两岸上口边缘向外延伸50米。
安全保护范围为管理范围向外延伸100米。
-/

/- 管理与安全保护距离。按有无堤防确定测量起点，中心城区从该起点向外50米，其余30米，安全保护范围从管理边缘再延伸100米。 -/
def withinManagedRiver13 (inCoreWaterOrBanks centralCity : Bool) (outwardMeters : Nat) : Bool :=
  inCoreWaterOrBanks || decide (outwardMeters ≤ if centralCity then 50 else 30)
def withinBuffer13 (metersBeyondManagement : Nat) : Bool := decide (metersBeyondManagement ≤ 100)
theorem cityRiverBoundary13 : withinManagedRiver13 false true 50 = true := by decide
example : withinManagedRiver13 false true 51 = false := by decide
example : withinManagedRiver13 false false 30 = true := by decide
example : withinManagedRiver13 false false 31 = false := by decide
example : withinBuffer13 100 = true := by decide
example : withinBuffer13 101 = false := by decide

/- 原文
第二十五条　滏阳河防汛和清障工作实行各级人民政府行政首长负责制。沿河有防汛任务的县（区）人民政府在市防汛指挥机构的统一领导下，负责做好本行政区域内滏阳河的防汛工作。
-/

/- 第二句。沿河县区政府有防汛任务时，在市防汛指挥机构统一领导下负责本区域防汛。 -/
def countyFloodDuty25 (countyOrDistrict riverside assignedFloodTask ownTerritory municipalUnifiedLeadership : Bool) : Bool := countyOrDistrict && riverside && assignedFloodTask && ownTerritory && municipalUnifiedLeadership
theorem countyFloodDuty25Positive : countyFloodDuty25 true true true true true = true := rfl
example : countyFloodDuty25 true true true true true = true := rfl
example : countyFloodDuty25 true true false true true = false := rfl

/- 原文
第三十七条　在滏阳河内使用毒品、炸药及禁用渔具非法捕捞水生动物的，由渔业行政主管部门责令其停止违法行为，并依照有关法律法规给予处罚，造成损失的应当承担赔偿责任。
-/

/- 行政处理及赔偿。滏阳河内所列非法捕捞由渔业主管部门责令停止并依法处罚，造成损失承担赔偿责任。 -/
def fishingEnforcement37 (river coveredIllegalFishing fisheriesAuthority : Bool) : Bool := river && coveredIllegalFishing && fisheriesAuthority
theorem fishingEnforcement37Positive : fishingEnforcement37 true true true = true := rfl
example : fishingEnforcement37 true true true = true := rfl
example : fishingEnforcement37 true true false = false := rfl
def fishingDamages37 (coveredViolation lossCaused : Bool) : Bool := coveredViolation && lossCaused
example : fishingDamages37 true true = true := rfl
example : fishingDamages37 true false = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市滏阳河管理条例».Extra13
