import Std

/- 《山西省志愿服务条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
-/

namespace LocalLaw.«山西省».«本级».«山西省志愿服务条例»

/- 原文
第十七条　需要志愿服务的组织或者个人，可以通过志愿服务信息系统发布所需志愿服务真实、准确、完整的信息，并说明在志愿服务过程中可能发生的风险，也可以向志愿服务组织提出申请。志愿服务组织对志愿服务需求信息进行核实和风险评估，并及时予以回复。
-/

/- 信息系统发布途径。在信息系统发布需求时，信息须真实、准确、完整并说明可能发生的风险 -/
def eligibleSystemListing (truthful accurate complete riskDisclosed : Bool) : Bool :=
  truthful && accurate && complete && riskDisclosed

theorem eligibleSystemListingDisclosesRisk (truthful accurate complete riskDisclosed : Bool)
    (h : eligibleSystemListing truthful accurate complete riskDisclosed = true) :
    riskDisclosed = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : eligibleSystemListing true true true true = true := by decide
example : eligibleSystemListing true true true false = false := by decide

/- 原文
第二十七条　公共文化场所、交通枢纽场站、旅游景区等场所的管理者或者经营者应当为志愿者开展志愿服务活动提供支持和帮助。
鼓励国家机关、企业事业单位、社会团体以及基层群众性自治组织利用单位职工活动中心等场所，设立志愿服务站，为志愿者开展志愿服务活动提供支持和帮助。
-/

/- 明确列举场所的支持义务。公共文化场所、交通枢纽场站和旅游景区的管理者或经营者应为志愿者在该场所开展志愿服务活动提供支持和帮助 -/
def venueSupportDuty (listedVenue manager operator volunteerActivity : Bool) : Bool :=
  listedVenue && (manager || operator) && volunteerActivity

theorem scenicAreaOperatorMustSupport (manager : Bool) :
    venueSupportDuty true manager true true = true := by
  cases manager <;> decide

example : venueSupportDuty true false true true = true := by decide
example : venueSupportDuty true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省志愿服务条例»
