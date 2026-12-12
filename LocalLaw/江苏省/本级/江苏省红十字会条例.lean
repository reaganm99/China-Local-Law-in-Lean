import Std

/- 《江苏省红十字会条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
-/

namespace LocalLaw.«江苏省».«本级».«江苏省红十字会条例»

/- 原文
第四十条　县级以上地方红十字会应当加强对红十字会基层组织建设和工作的指导，为其开展活动提供支持。
红十字会基层组织所在单位应当为其开展工作配备专职或者兼职工作人员，提供必要的经费和活动场所。
-/

/- 基层组织所在单位的支持义务。开展工作须配备专职或兼职人员，并提供必要经费与活动场所。 -/
def grassrootsHostSupport (fullTime partTime funding space : Bool) : Bool :=
  (fullTime || partTime) && funding && space

theorem partTimeSupportRequiresFundingAndSpace (funding space : Bool) :
    grassrootsHostSupport false true funding space = (funding && space) := by
  rfl

example : grassrootsHostSupport false true true true = true := by decide
example : grassrootsHostSupport true false true false = false := by decide

/- 原文
第四十一条　机关、团体、企业事业单位和其他组织应当支持红十字会开展公益活动。
文化场所、体育场馆、车站、码头、机场、公园、商场等公共场所应当为红十字会开展公益活动提供便利，减免相关费用。
-/

/- 公共场所对红十字会公益活动的支持。公共场所为红十字会开展公益活动提供便利，并减免相关费用。 -/
def publicVenueActivitySupport
    (publicVenue redCrossPublicBenefit convenience feeRelief : Bool) : Bool :=
  !(publicVenue && redCrossPublicBenefit) || (convenience && feeRelief)

theorem coveredActivityRequiresBothFormsOfSupport (convenience feeRelief : Bool) :
    publicVenueActivitySupport true true convenience feeRelief = (convenience && feeRelief) := by
  rfl

example : publicVenueActivitySupport true true true true = true := by decide
example : publicVenueActivitySupport true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省红十字会条例»
