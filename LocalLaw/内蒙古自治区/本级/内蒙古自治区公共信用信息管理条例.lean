import Std

/- 《内蒙古自治区公共信用信息管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-03-30，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公共信用信息管理条例»

/- 原文
第十三条　增信信息是指可以提升信息主体信誉和社会认可度的信息，包括下列内容：
（一）参与志愿服务、慈善捐赠等公益活动的信息；
（二）依法获得表彰奖励的信息；
（三）国家和自治区级诚信单位或者诚信个人的信息；
（四）监督管理部门按照行业监督管理制度和程序认定的增信信息；
（五）法律、法规规定的其他增信信息。
-/

/- 增信信息的类别。列举公益活动、依法表彰奖励、国家或自治区级诚信认定、依行业制度程序认定，以及法律法规规定的其他信息。 -/
structure CreditEnhancement where
  publicInterestActivity : Bool
  lawfulAward : Bool
  nationalOrRegionalIntegrity : Bool
  recognizedByRegulator : Bool
  followsIndustryRules : Bool
  followsIndustryProcedure : Bool
  otherStatutoryGround : Bool

def isCreditEnhancing (info : CreditEnhancement) : Bool :=
  info.publicInterestActivity || info.lawfulAward || info.nationalOrRegionalIntegrity ||
    (info.recognizedByRegulator && info.followsIndustryRules && info.followsIndustryProcedure) ||
    info.otherStatutoryGround

theorem industryRecognitionQualifies (info : CreditEnhancement)
    (hRegulator : info.recognizedByRegulator = true)
    (hRules : info.followsIndustryRules = true)
    (hProcedure : info.followsIndustryProcedure = true) :
    isCreditEnhancing info = true := by
  simp [isCreditEnhancing, hRegulator, hRules, hProcedure]

example : isCreditEnhancing ⟨false, false, false, true, true, true, false⟩ = true := by decide
example : isCreditEnhancing ⟨false, false, false, true, true, false, false⟩ = false := by decide

/- 原文
第三十四条　信息主体有权知晓与其相关的公共信用信息的归集、应用等情况，以及公共信用信息报告载明的信息来源和变动理由。
向信息主体提供相关服务，不得捆绑信息归集、采集事项，强迫信息主体接受。
-/

/- 信息主体服务中的捆绑强迫。提供相关服务时，禁止捆绑信息归集、采集事项并强迫信息主体接受。 -/
def prohibitedServiceBundling (providesService bundlesAggregation bundlesCollection
    forcesAcceptance : Bool) : Bool :=
  providesService && (bundlesAggregation || bundlesCollection) && forcesAcceptance

theorem forcedCollectionBundleProhibited (bundlesAggregation : Bool) :
    prohibitedServiceBundling true bundlesAggregation true true = true := by
  simp [prohibitedServiceBundling]

example : prohibitedServiceBundling true false true true = true := by decide
example : prohibitedServiceBundling true true false false = false := by decide
example : prohibitedServiceBundling false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公共信用信息管理条例»
