import Std

/- 《开都河流域生态环境保护条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2019-04-26，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«开都河流域生态环境保护条例»

/- 原文
第八条　流域内各级人民政府和兵团第二师各团镇应当将流域生态环境保护工作经费纳入同级政府财政预算。
-/

/- 流域生态环保工作经费。流域内各级人民政府或兵团第二师团镇须将流域生态环境保护工作经费纳入同级政府财政预算。 -/
def fundingDuty (inBasin peopleGovernment secondDivisionTown protectionExpense : Bool) : Bool :=
  inBasin && (peopleGovernment || secondDivisionTown) && protectionExpense

def budgetDutySatisfied (duty included sameLevel : Bool) : Bool :=
  !duty || (included && sameLevel)

theorem otherBudgetLevelDoesNotSatisfy :
    budgetDutySatisfied true true false = false := by decide

example : budgetDutySatisfied (fundingDuty true false true true) true true = true := by decide
example : budgetDutySatisfied (fundingDuty true true false true) false true = false := by decide

/- 原文
第九条　任何单位和个人有保护流域生态环境的义务，有权对破坏流域生态环境的行为进行监督和举报。
流域内各级人民政府和兵团第二师各团镇应当对流域生态环境保护做出突出贡献的单位和个人给予表彰和奖励，鼓励投资、捐资或者以其他方式参与保护流域生态环境。
-/

/- 突出贡献表彰和奖励。流域内各级人民政府与兵团第二师团镇应当对为流域生态环境保护作出突出贡献的单位和个人给予表彰及奖励。 -/
def recognitionAndRewardRequired (inBasin peopleGovernment secondDivisionTown
    organization individual outstandingContribution : Bool) : Bool :=
  inBasin && (peopleGovernment || secondDivisionTown) &&
    (organization || individual) && outstandingContribution

theorem ordinaryContributionDoesNotTriggerReward (a b c d e : Bool) :
    recognitionAndRewardRequired a b c d e false = false := by
  simp [recognitionAndRewardRequired]

example : recognitionAndRewardRequired true false true false true true = true := by decide
example : recognitionAndRewardRequired false true false true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«开都河流域生态环境保护条例»


/- 《开都河流域生态环境保护条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2019-04-26，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«开都河流域生态环境保护条例».Extra17

/- 原文
第十七条　禁止向流域内水体倾倒矿渣、有毒有害物质、垃圾、农业投入品废弃物以及其他污染水体的废弃物，禁止向水体丢弃禽畜动物尸体和排放油类或者含病原体的污水及残液。
-/

/- 开都河流域水体污染禁令。禁止向流域水体倾倒条示污染废弃物、丢弃禽畜尸体或排放油类和所列污水 -/
def kaiduWaterDisposalProhibition (basinWaterBody dumping listedPollutingWaste discardsLivestockCarcass discharge listedPollutingLiquid : Bool) : Bool :=
  basinWaterBody && ((dumping && listedPollutingWaste) || discardsLivestockCarcass || (discharge && listedPollutingLiquid))

theorem kaiduWaterDisposalProhibitionBoundary :
    kaiduWaterDisposalProhibition true true true true true true = true ∧ kaiduWaterDisposalProhibition false true true true true true = false := by decide

example : kaiduWaterDisposalProhibition true true true true true true = true := by decide
example : kaiduWaterDisposalProhibition false true true true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«开都河流域生态环境保护条例».Extra17
