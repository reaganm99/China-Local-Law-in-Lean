import Std

/- 《张掖市城市道路交通管理条例》
张掖市人民代表大会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市城市道路交通管理条例»

/- 原文
第七条　对严重道路交通违法行为实行有奖举报制度，举报属实的，公安机关依照相关规定给予举报人奖励。
-/

/- 严重道路交通违法举报。举报属实方触发公安机关依规奖励。 -/
def rewardDue (serious reportVerified : Bool) : Bool :=
  serious && reportVerified

theorem rewardDueCases : rewardDue true true = true ∧ rewardDue true false = false := by decide

example : rewardDue true true = true := by decide
example : rewardDue true false = false := by decide

/- 原文
第二十四条　机动车、非机动车在城市道路上发生仅涉及轻微财产损失的交通事故，未造成人员伤亡和建筑物、公共设施或者其他设施损坏，且基本事实清楚、车辆可以移动的，当事人应当在确保安全的情况下，对现场采取拍照、录像或者标划事故车辆位置等方式固定证据后迅速撤离现场，将车辆移至不妨碍交通的安全地点，自行协商处理或者报警等候处理。
-/

/- 城市道路轻微财产事故现场撤离。当且仅当符合所列事故条件且能够安全地固定证据后，触发此条迅速撤离程序。 -/
def promptRemovalDue (urbanRoad minorPropertyOnly noInjuries noFacilityDamage factsClear movable safe evidenceRecorded : Bool) : Bool :=
  urbanRoad && minorPropertyOnly && noInjuries && noFacilityDamage && factsClear && movable && safe && evidenceRecorded

theorem promptRemovalDueCases : promptRemovalDue true true true true true true true true = true ∧ promptRemovalDue true true true true true false true true = false := by decide

example : promptRemovalDue true true true true true true true true = true := by decide
example : promptRemovalDue true true true true true false true true = false := by decide

/- 原文
第三十五条　住房和城乡建设部门会同公安机关交通管理部门建立城市停车引导系统，鼓励社会资本建设智慧停车系统，方便群众在线查询和预约停车。
-/

/- 城市停车引导系统建设机关。住建部门会同公安机关交通管理部门建立系统。 -/
def parkingGuidanceCoordination (housingDepartment trafficPolice : Bool) : Bool :=
  housingDepartment && trafficPolice

theorem parkingGuidanceCoordinationCases : parkingGuidanceCoordination true true = true ∧ parkingGuidanceCoordination true false = false := by decide

example : parkingGuidanceCoordination true true = true := by decide
example : parkingGuidanceCoordination true false = false := by decide

/- 原文
第四十二条　属于非机动车的电动车应当在非机动车道行驶，最高时速不得超过十五公里。属于机动车的电动车应当在机动车道最右侧行驶，最高时速不得超过四十公里。
-/

/- 电动车行驶车道及速度。机动车类限机动车道最右侧且时速至多四十，非机动车类限非机动车道且时速至多十五。 -/
def electricTravelAllowed (motor rightmostMotorLane nonMotorLane : Bool) (speedKmh : Nat) : Bool :=
  if motor then rightmostMotorLane && decide (speedKmh ≤ 40) else nonMotorLane && decide (speedKmh ≤ 15)

theorem electricTravelAllowedCases : electricTravelAllowed true true false 40 = true ∧ electricTravelAllowed true true false 41 = false := by decide

example : electricTravelAllowed true true false 40 = true := by decide
example : electricTravelAllowed true true false 41 = false := by decide

/- 原文
第四十四条　二轮电动车参照非机动车停放规定停放，三轮、四轮及以上车轮的电动车参照机动车停放规定停放。
-/

/- 二轮及以上电动车停车参照规则。二轮参照非机动车，三轮及以上参照机动车。 -/
def usesMotorParkingRules (wheels : Nat) : Bool :=
  decide (3 ≤ wheels)

theorem usesMotorParkingRulesCases : usesMotorParkingRules 3 = true ∧ usesMotorParkingRules 2 = false := by decide

example : usesMotorParkingRules 3 = true := by decide
example : usesMotorParkingRules 2 = false := by decide

/- 原文
第四十八条　警务辅助人员在公安民警的指导和监督下，协助疏导交通，劝阻、纠正交通违法行为，维护交通事故现场秩序，采集交通违法信息，开展交通安全宣传教育及其他辅助性警务活动。
城市管理综合执法协管人员在执法人员的指导和监督下，协助做好劝阻、纠正违法建设、占道经营、非机动车乱停乱放及其他影响市容市貌和交通秩序的违法行为，开展城市管理的宣传教育及其他执法辅助事务。
-/

/- 城管综合执法协管人员辅助活动。城管协管人员开展辅助活动须受执法人员指导和监督。 -/
def urbanAssistantOversight (guided supervised : Bool) : Bool :=
  guided && supervised

theorem urbanAssistantOversightCases : urbanAssistantOversight true true = true ∧ urbanAssistantOversight true false = false := by decide

example : urbanAssistantOversight true true = true := by decide
example : urbanAssistantOversight true false = false := by decide

/- 原文
第五十二条　违反本条例第十三条第二款规定的，由公安机关交通管理部门责令停止违法行为，恢复原状，拒不改正的，可以按照设置、撤除、影响使用泊位的数量，处每个泊位一千元罚款。
-/

/- 第十三条第二款按泊位数量计罚。违反所引条款且拒不改正的，公安交管部门可以按每泊位一千元罚款，零表示未触发本项罚款。 -/
def parkingSpacePermittedFine (violation refusalToCorrect : Bool) (spaces : Nat) : Nat :=
  if violation && refusalToCorrect then 1000 * spaces else 0

theorem parkingSpacePermittedFineCases : parkingSpacePermittedFine true true 3 = 3000 ∧ parkingSpacePermittedFine true false 3 = 0 := by decide

example : parkingSpacePermittedFine true true 3 = 3000 := by decide
example : parkingSpacePermittedFine true false 3 = 0 := by decide

/- 原文
第五十三条　违反本条例第十六条第二款规定的，由公安机关交通管理部门责令限期改正，拒不执行的，处一千元罚款。
-/

/- 第十六条第二款拒不执行限期改正。违反所引条款并拒不执行限期改正命令，处一千元罚款。 -/
def deadlineRefusalFine (violation refusalToComply : Bool) : Nat :=
  if violation && refusalToComply then 1000 else 0

theorem deadlineRefusalFineCases : deadlineRefusalFine true true = 1000 ∧ deadlineRefusalFine true false = 0 := by decide

example : deadlineRefusalFine true true = 1000 := by decide
example : deadlineRefusalFine true false = 0 := by decide

/- 原文
第五十四条　违反本条例第十八条第二款规定的，由公安机关交通管理部门对机动车驾驶人给予口头警告，对拒绝改正或驾驶人不在现场的，处一百元罚款。
-/

/- 第十八条第二款罚款条件。违反所引条款时，拒绝改正或驾驶人不在现场的罚款一百元。 -/
def driverCorrectionFine (violation refused driverPresent : Bool) : Nat :=
  if violation && (refused || !driverPresent) then 100 else 0

theorem driverCorrectionFineCases : driverCorrectionFine true false false = 100 ∧ driverCorrectionFine true false true = 0 := by decide

example : driverCorrectionFine true false false = 100 := by decide
example : driverCorrectionFine true false true = 0 := by decide

/- 原文
第五十七条　违反本条例第二十二条第（一）、（二）项规定的，由公安机关交通管理部门对机动车驾驶人处二百元罚款；
违反本条例第二十二条第（三）项规定，在禁止鸣喇叭区域或者路段鸣喇叭的，由公安机关交通管理部门对机动车驾驶人依法给予处罚；
违反本条例第二十二条第（四）项规定的，由公安机关交通管理部门对机动车驾驶人处一百元罚款。
-/

/- 第二十二条第一、二、四项定额罚款。第一项和第二项处二百元，第四项处一百元。其他项用零表示未规定定额。 -/
def article22FixedFine (clause : Nat) : Nat :=
  if clause == 1 || clause == 2 then 200 else if clause == 4 then 100 else 0

theorem article22FixedFineCases : article22FixedFine 1 = 200 ∧ article22FixedFine 3 = 0 := by decide

example : article22FixedFine 1 = 200 := by decide
example : article22FixedFine 3 = 0 := by decide

/- 原文
第五十九条　违反本条例第二十四条规定，执法人员到达现场后，对应当自行撤离而未撤离的，记录事故情况后责令当事人撤离现场；对拒不撤离的，依法强制撤离；造成交通堵塞的，对驾驶人处二百元罚款。
-/

/- 应撤未撤事故中的责令撤离。执法人员到场后，对应自行撤离而未撤离的，记录事故情况后责令撤离。 -/
def removalOrderDue (officerArrived removalRequired alreadyRemoved accidentRecorded : Bool) : Bool :=
  officerArrived && removalRequired && !alreadyRemoved && accidentRecorded

theorem removalOrderDueCases : removalOrderDue true true false true = true ∧ removalOrderDue true true false false = false := by decide

example : removalOrderDue true true false true = true := by decide
example : removalOrderDue true true false false = false := by decide

/- 原文
第六十三条　违反本条例第四十三条第（一）、（二）、（三）项规定的，由公安机关交通管理部门对属于非机动车的电动车驾驶人处五十元罚款，对属于机动车的电动车驾驶人处二百元罚款。
-/

/- 第四十三条前三项电动车驾驶人罚款。违反第四十三条第一至第三项时，非机动车类五十元，机动车类二百元。 -/
def electricDriverFine (violation motor : Bool) : Nat :=
  if violation then (if motor then 200 else 50) else 0

theorem electricDriverFineCases : electricDriverFine true false = 50 ∧ electricDriverFine false false = 0 := by decide

example : electricDriverFine true false = 50 := by decide
example : electricDriverFine false false = 0 := by decide

/- 原文
第六十四条　车辆驾驶人因违反本条例相关规定被依法扣留车辆的，应当场出具扣留凭证，并告知当事人在法定期限内到公安机关交通管理部门接受处理。
公安机关交通管理部门对扣留车辆及随车物品应当妥善保管，不得使用。
-/

/- 依法扣留车辆时的现场手续。扣留时应当场出具凭证并告知法定期限内向公安交管部门接受处理。 -/
def detentionProcedureMet (onsiteReceipt noticeWithDeadlineAndAgency : Bool) : Bool :=
  onsiteReceipt && noticeWithDeadlineAndAgency

theorem detentionProcedureMetCases : detentionProcedureMet true true = true ∧ detentionProcedureMet true false = false := by decide

example : detentionProcedureMet true true = true := by decide
example : detentionProcedureMet true false = false := by decide

/- 原文
第六十五条　本条例所涉行政执法部门及其工作人员违法行使职权，侵犯公民、法人和非法人组织合法权益的，由所在单位或上级主管部门对直接负责的主管人员和其他责任人员给予纪律处分，构成犯罪的，依法追究刑事责任。
-/

/- 行政执法违法行使职权的纪律处分。违法行使职权且侵犯合法权益时，对直接负责的主管人员和其他责任人员给予纪律处分。 -/
def disciplineTriggered (unlawfulExercise lawfulInterestsViolated : Bool) : Bool :=
  unlawfulExercise && lawfulInterestsViolated

theorem disciplineTriggeredCases : disciplineTriggered true true = true ∧ disciplineTriggered true false = false := by decide

example : disciplineTriggered true true = true := by decide
example : disciplineTriggered true false = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖市城市道路交通管理条例»
