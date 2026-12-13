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
