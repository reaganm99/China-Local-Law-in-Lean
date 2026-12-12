import Std

/- 《宁夏回族自治区城镇地下管线管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-07-26，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城镇地下管线管理条例»

/- 原文
第七条　设区的市和县（市）人民政府城乡规划主管部门、地下管线综合管理部门应当会同有关行业主管部门，根据空间规划、城市或者镇规划，编制地下管线综合规划和综合管廊建设专项规划，报本级人民政府批准后实施。
经批准的地下管线综合规划和综合管廊建设专项规划，任何单位和个人不得擅自改变；确需改变的，应当报请本级人民政府批准。
-/

/- 已批准的地下管线综合规划和综合管廊建设专项规划的变更。确需变更已批准规划的，应报请本级人民政府批准。 -/
def approvedPlanChange (changeNecessary approvedBySameLevel : Bool) : Bool :=
  changeNecessary && approvedBySameLevel

theorem changeWithoutApprovalFails (necessary : Bool) :
    approvedPlanChange necessary false = false := by
  cases necessary <;> rfl

example : approvedPlanChange true true = true := rfl
example : approvedPlanChange true false = false := rfl

/- 原文
第二十五条　进入综合管廊的地下管线权属单位应当向综合管廊运营单位缴纳入廊费和日常维护费。
收费标准由综合管廊所在地设区的市、县（市）人民政府组织价格、住房城乡建设等主管部门进行协调，通过开展成本调查、专家论证、委托第三方机构评估等形式，为供需双方协商确定收费标准提供参考。
-/

/- 入廊地下管线权属单位的缴费。管线入廊后，权属单位应向运营单位缴纳入廊费和日常维护费。 -/
def corridorFeeCompliance (entered entranceFeePaid maintenanceFeePaid : Bool) : Bool :=
  !entered || (entranceFeePaid && maintenanceFeePaid)

theorem entranceFeeAloneInsufficient (entranceFeePaid : Bool) :
    corridorFeeCompliance true entranceFeePaid false = false := by
  cases entranceFeePaid <;> rfl

example : corridorFeeCompliance true true true = true := rfl
example : corridorFeeCompliance true true false = false := rfl
example : corridorFeeCompliance false false false = true := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城镇地下管线管理条例»
