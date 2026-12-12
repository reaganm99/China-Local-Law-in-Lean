import Std

/- 《泰州市养老服务条例》
泰州市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市养老服务条例»

/- 原文
第十九条　市、县级市（区）人民政府应当支持为老年人提供家庭适老化改造、适老产品安装、康复辅助器具配备和使用指导，安装必要的一键呼叫、信息传输和安全监控等智慧设备。
符合条件的老年人家庭进行适老化改造，由民政部门按照规定给予补贴。
-/

/- 老年人家庭适老化改造补贴。符合条件的老年人家庭进行适老化改造，由民政部门按照规定给予补贴。 -/
def homeAdaptationSubsidyDue (eligibleOlderHousehold conductsHomeAdaptation : Bool) : Bool :=
  eligibleOlderHousehold && conductsHomeAdaptation

theorem eligibilityAloneDoesNotTriggerSubsidy :
    homeAdaptationSubsidyDue true false = false := rfl

example : homeAdaptationSubsidyDue true true = true := rfl
example : homeAdaptationSubsidyDue false true = false := rfl

/- 原文
第四十三条　市、县级市（区）人民政府应当统筹发展银发经济，推进大健康产业和养老服务事业的深度融合，重点发展与老年人日常生活密切相关的食品、药品以及老年用品行业，扩大多层次、多样化、个性化的养老服务和产品供给。
-/

/- 市、县级市（区）人民政府发展银发经济。市、县级市（区）人民政府应重点发展与老年人日常生活密切相关的食品、药品以及老年用品行业。 -/
inductive SilverEconomyIndustry where
  | food
  | medicine
  | olderPersonsGoods
  | other

def listedPriorityIndustry (industry : SilverEconomyIndustry) (closelyRelatedToDailyLife : Bool) :
    Bool :=
  closelyRelatedToDailyLife && (match industry with
    | .food | .medicine | .olderPersonsGoods => true
    | .other => false)

theorem dailyRelevanceAloneDoesNotDetermineListedPriority :
    listedPriorityIndustry .other true = false := rfl

example : listedPriorityIndustry .olderPersonsGoods true = true := rfl
example : listedPriorityIndustry .food false = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市养老服务条例»
