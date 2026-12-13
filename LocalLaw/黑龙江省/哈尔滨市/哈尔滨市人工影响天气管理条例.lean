import Std

/- 《哈尔滨市人工影响天气管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市人工影响天气管理条例»

/- 原文
第一条　为了加强人工影响天气的管理，防御和减轻气象灾害，促进农业发展，根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def weatherStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem weatherStatedPurposePositive : weatherStatedPurpose 2 = true := by decide

example : weatherStatedPurpose 2 = true := by decide
example : weatherStatedPurpose 3 = false := by decide

/- 原文
第三条　本条例所称人工影响天气，是指为避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨雪、防雹、消雨、消雾、防霜等目的的活动。
-/

/- 定义中的目的组。仅判断活动是否具有避免或减轻气象灾害或者合理利用气候资源的目的，不表示其满足完整定义。 -/
def weatherPurpose (disasterMitigation climateResourceUse : Bool) : Bool :=
  disasterMitigation || climateResourceUse

theorem weatherPurposePositive : weatherPurpose false true = true := by decide

example : weatherPurpose false true = true := by decide
example : weatherPurpose false false = false := by decide

/- 原文
第八条　按照市和区、县（市）人民政府批准的人工影响天气工作计划开展的人工影响天气工作属于公益事业，所需经费应当纳入同级人民政府财政预算，专款专用。
前款经费包括作业站建设、设备和弹药购置、维护管理及作业人员工资、劳动保护和培训等费用。
对经费严重不足的区、县（市），市财政可以给予适当补贴。
-/

/- 财政预算与专款专用。依政府批准计划开展的工作经费须列入同级财政预算并专款专用。 -/
def weatherFundingCompliant (approvedPlan inSameLevelBudget earmarked : Bool) : Bool :=
  !approvedPlan || (inSameLevelBudget && earmarked)

theorem weatherFundingCompliantPositive : weatherFundingCompliant true true true = true := by decide

example : weatherFundingCompliant true true true = true := by decide
example : weatherFundingCompliant true true false = false := by decide

/- 原文
第十一条　人工影响天气作业站应当建设发射平台、作业装备库、临时弹药库，并设有值班室、休息室，配备通讯设备。
作业站应当修建围墙（围栏），保证安全。
-/

/- 作业站值班与休息设施。作业站应设值班室和休息室。 -/
def stationStaffRoomsPresent (dutyRoom restRoom : Bool) : Bool :=
  dutyRoom && restRoom

theorem stationStaffRoomsPresentPositive : stationStaffRoomsPresent true true = true := by decide

example : stationStaffRoomsPresent true true = true := by decide
example : stationStaffRoomsPresent true false = false := by decide

/- 原文
第二十一条　高射炮、火箭发射装置、炮弹、火箭弹需要报废的，由区、县（市）人工影响天气主管机构提出申请，经市气象主管机构组织专家鉴定确认后，按照规定统一处理。政府投资购置的，应当报同级国有资产管理部门备案。
-/

/- 政府投资购置资产的报废备案。政府投资购置的相关资产报废时，应报同级国有资产管理部门备案。 -/
def disposalFilingRequired (disposal governmentFunded : Bool) : Bool :=
  disposal && governmentFunded

theorem disposalFilingRequiredPositive : disposalFilingRequired true true = true := by decide

example : disposalFilingRequired true true = true := by decide
example : disposalFilingRequired true false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市人工影响天气管理条例»


/- 《哈尔滨市人工影响天气管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市人工影响天气管理条例».Extra17

/- 原文
第十七条　人工影响天气作业期内，在临时弹药库内存放的每门高射炮炮弹不得超过二百发，每部火箭发射装置的火箭弹不得超过五十发。
人工影响天气作业期结束后，剩余炮弹、火箭弹应当按照相关规定送符合民用爆炸物品存储标准的专用库房存储。
-/

/- 作业结束后的剩余物品管理职责。作业期结束后，列明剩余物品须按有关规定移交符合标准的专用库房存储 -/
def endOfWeatherOperationCustodyRequirement (weatherOperationEnded remainingRegulatedProperty custodyTransferUnderNationalRequirements : Bool) : Bool :=
  weatherOperationEnded && remainingRegulatedProperty && custodyTransferUnderNationalRequirements

theorem endOfWeatherOperationCustodyRequirementBoundary :
    endOfWeatherOperationCustodyRequirement true true true = true ∧ endOfWeatherOperationCustodyRequirement true true false = false := by decide

example : endOfWeatherOperationCustodyRequirement true true true = true := by decide
example : endOfWeatherOperationCustodyRequirement true true false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市人工影响天气管理条例».Extra17
