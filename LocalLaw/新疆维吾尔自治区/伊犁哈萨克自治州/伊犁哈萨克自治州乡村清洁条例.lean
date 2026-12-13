import Std

/- 《伊犁哈萨克自治州乡村清洁条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-01-06，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州乡村清洁条例»

/- 原文
第五条　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、社会资金参与的乡村清洁经费投入机制。
自治州鼓励和支持社会投资主体参与乡村垃圾、畜禽粪便、废弃物、污水等无害化处理设施建设、运营管理和资源化利用。
自治州鼓励有关部门、社会组织和个人通过捐资捐物、结对帮扶等形式，支持乡村清洁工作。
-/

/- 乡村清洁经费投入机制。各级人民政府建立的经费机制涵盖政府扶持、村集体经济组织投入和社会资金参与 -/
def fundingMechanism (governmentSupport collectiveInvestment socialParticipation : Bool) : Bool :=
  governmentSupport && collectiveInvestment && socialParticipation

theorem fundingRequiresSocialParticipation (governmentSupport collectiveInvestment : Bool) :
    fundingMechanism governmentSupport collectiveInvestment false = false := by
  cases governmentSupport <;> cases collectiveInvestment <;> decide

example : fundingMechanism true true true = true := by decide
example : fundingMechanism true true false = false := by decide

/- 原文
第二十三条　村民委员会应当对本村环境整治和清洁负责，通过召集村民会议或者村民代表会议，制定并组织实施本村环境整治和清洁的村规民约。
-/

/- 村民委员会制定和实施环境整治与清洁村规民约。村民委员会通过村民会议或村民代表会议制定村规民约，并组织实施 -/
def villageConventionDuty
    (villagerMeeting representativeMeeting conventionMade implemented : Bool) : Bool :=
  (villagerMeeting || representativeMeeting) && conventionMade && implemented

theorem representativeMeetingStillRequiresImplementation :
    villageConventionDuty false true true false = false := by decide

example : villageConventionDuty false true true true = true := by decide
example : villageConventionDuty false false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州乡村清洁条例»


/- 《伊犁哈萨克自治州乡村清洁条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-01-06，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州乡村清洁条例».Extra33

/- 原文
第三十三条　禁止将国家明令禁止的严重污染环境的生产工艺、设备和产品向乡村转移。
-/

/- 全文。禁止将国家明令禁止的严重污染工艺、设备、产品向乡村转移。 -/
def ruralPollutingTransferBan33 (ruralDestination nationalExpressBan severePollution productionProcess equipment product : Bool) : Bool := ruralDestination && nationalExpressBan && severePollution && (productionProcess || equipment || product)
theorem ruralPollutingTransferBan33Positive : ruralPollutingTransferBan33 true true true false true false = true := rfl
example : ruralPollutingTransferBan33 true true true false true false = true := rfl
example : ruralPollutingTransferBan33 true false true false true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州乡村清洁条例».Extra33
