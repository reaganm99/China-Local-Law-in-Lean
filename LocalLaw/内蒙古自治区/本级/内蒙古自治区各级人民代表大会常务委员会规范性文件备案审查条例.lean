import Std

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十条　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：
（一）旗县级以上人民代表大会及其常务委员会制定的规范性文件；
（二）苏木乡级人民代表大会制定的规范性文件；
（三）设区的市人民政府制定的规章；
（四）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
盟辖旗县级人民代表大会及其常务委员会制定的规范性文件应当同时报送自治区人民代表大会常务委员会、自治区人民代表大会常务委员会盟工作委员会备案。
-/

/- 常委会备案报送。第一款列举应向上一级人大常委会备案的四类文件。盟辖旗县级人大及其常委会制定的规范性文件还应同时报送自治区人大常委会及其盟工作委员会。 -/
inductive FilingCategory where
  | bannerOrCountyCongressUnderLeague
  | otherCongressAtOrAboveBannerCounty
  | sumuTownshipCongress
  | districtDividedCityGovernmentRule
  | otherwiseRequiredByLaw
  | outsideListedCategories
  deriving DecidableEq

def upperStandingCommitteeFiling : FilingCategory → Bool
  | .outsideListedCategories => false
  | _ => true

def filingRecipients (category : FilingCategory) : Bool × Bool × Bool :=
  (upperStandingCommitteeFiling category,
   decide (category = .bannerOrCountyCongressUnderLeague),
   decide (category = .bannerOrCountyCongressUnderLeague))

theorem bannerUnderLeagueRequiresBothRecipients :
    filingRecipients .bannerOrCountyCongressUnderLeague = (true, true, true) := by decide

example : filingRecipients .districtDividedCityGovernmentRule = (true, false, false) := by decide
example : filingRecipients .outsideListedCategories = (false, false, false) := by decide

/- 原文
第三十二条　备案审查工作机构、相关机构认为规范性文件有本条例第二十四条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
-/

/- 备案审查中的沟通权限。备案审查工作机构或相关机构认为存在第二十四条所列情形之一时，可以通过会议等方式与制定机关交换意见，也可以书面询问。 -/
inductive ReviewCommunication where
  | discussion
  | briefing
  | otherOpinionExchange
  | writtenInquiry
  | outsideSpecifiedCommunications

def mayCommunicate (eligibleOffice believesListedSituationExists : Bool) :
    ReviewCommunication → Bool
  | .outsideSpecifiedCommunications => false
  | _ => eligibleOffice && believesListedSituationExists

theorem writtenInquiryRequiresAssessment (office assessment : Bool)
    (h : mayCommunicate office assessment .writtenInquiry = true) :
    assessment = true := by
  simp [mayCommunicate] at h
  exact h.2

example : mayCommunicate true true .briefing = true := by decide
example : mayCommunicate true false .writtenInquiry = false := by decide
example : mayCommunicate false true .discussion = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例»
