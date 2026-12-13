import Std

/- 《汉中市大气污染防治条例》
汉中市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市大气污染防治条例»

/- 原文
第四十五条　市、县（区）人民政府应当依据重污染天气的预警等级，及时启动应对预案，根据应对需要可以采取相应措施，并引导公众做好卫生防护：
（一）责令有关企业停产或者限产；
（二）限制部分机动车行驶和非道路移动机械使用；
（三）禁止燃放烟花爆竹；
（四）停止工地土石方作业和建筑物拆除施工；
（五）停止露天烧烤；
（六）停止幼儿园和学校组织的户外活动；
（七）组织开展人工影响天气作业；
（八）国家和省规定的其他应对措施。
-/

/- 重污染天气预案及部分应对措施。市、县（区）人民政府依据重污染天气预警等级及时启动预案，并引导公众做好卫生防护。应对需要可以支持暂停土石方及建筑物拆除施工、露天烧烤和幼儿园及学校组织的户外活动。 -/
def article45ResponseCompliant
    (heavyPollutionWarning planStartedTimelyByLevel publicGuidanceGiven
      responseNeedsSuspensions constructionSuspended barbecueSuspended
      schoolOutdoorActivitiesSuspended : Bool) : Bool :=
  (!heavyPollutionWarning || (planStartedTimelyByLevel && publicGuidanceGiven)) &&
    (!(constructionSuspended || barbecueSuspended || schoolOutdoorActivitiesSuspended) ||
      responseNeedsSuspensions)

theorem warningRequiresPlanAndGuidanceWithoutSuspensions
    (planStartedTimelyByLevel publicGuidanceGiven responseNeedsSuspensions : Bool) :
    article45ResponseCompliant true planStartedTimelyByLevel publicGuidanceGiven
      responseNeedsSuspensions false false false =
      (planStartedTimelyByLevel && publicGuidanceGiven) := by
  cases planStartedTimelyByLevel <;> cases publicGuidanceGiven <;> rfl

example : article45ResponseCompliant true true true true false true false = true := by
  decide

example : article45ResponseCompliant true true true false false true false = false := by
  decide

example : article45ResponseCompliant true false true false false false false = false := by
  decide

end LocalLaw.«陕西省».«汉中市».«汉中市大气污染防治条例»
