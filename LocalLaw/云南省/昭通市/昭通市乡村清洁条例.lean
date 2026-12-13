import Std

/- 《昭通市乡村清洁条例》
昭通市人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市乡村清洁条例»

/- 原文
第三条　乡村清洁遵循政府主导、村（居）民自治、因地制宜、多元投入、统筹推进的原则。
-/

/- 乡村清洁五项原则。各项条件同时满足 -/
def cleaningPrinciples (governmentLeadership residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort : Bool) : Bool := governmentLeadership && residentAutonomy && localAdaptation && diversifiedInvestment && coordinatedEffort

theorem cleaningPrinciplesRequiresFirst (residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort : Bool) :
    cleaningPrinciples false residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort = false := by rfl

example : cleaningPrinciples true true true true true = true := by decide
example : cleaningPrinciples false true true true true = false := by decide

/- 原文
第十一条　村（居）民负责其住宅庭院、房屋周边、入户道路以及承包管理的田地、林地、坝塘等区域的清洁，按照要求处置垃圾、污水、废弃物等，保持环境卫生清洁。
-/

/- 居民清洁义务。各项条件同时满足 -/
def residentCleaning (cleansResidenceAndAccess cleansManagedLand handlesWasteAsRequired : Bool) : Bool := cleansResidenceAndAccess && cleansManagedLand && handlesWasteAsRequired

theorem residentCleaningRequiresFirst (cleansManagedLand handlesWasteAsRequired : Bool) :
    residentCleaning false cleansManagedLand handlesWasteAsRequired = false := by rfl

example : residentCleaning true true true = true := by decide
example : residentCleaning false true true = false := by decide

/- 原文
第十六条　乡村范围内集贸市场、旅游景点、商店、餐饮、住宿等公共场所的管理责任人负责做好环境卫生，落实防范和灭杀病媒生物的制度措施。
-/

/- 列举的公共场所卫生责任，编号依次对应集贸市场、旅游景点、商店、餐饮、住宿。按本条列明事项分类 -/
def listedPublicPlace (x : Nat) : Bool :=
  x == 0 || x == 1 || x == 2 || x == 3 || x == 4

theorem listedPublicPlaceExcludesOther : listedPublicPlace 5 = false := by decide

example : listedPublicPlace 4 = true := by decide
example : listedPublicPlace 6 = false := by decide

/- 原文
第二十二条　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强生态文明、乡村清洁和卫生防疫宣传教育，组织开展爱国卫生运动和乡村清洁公益活动，培养文明健康生活方式。
教育体育主管部门、学校负责对学生进行环境保护和健康卫生知识的宣传教育，增强学生参与乡村清洁活动意识。
广播、电视、报刊、互联网等媒体应当依法开展乡村清洁工作的公益宣传和舆论监督。
-/

/- 媒体的公益宣传和舆论监督。各项条件同时满足 -/
def mediaDuties (publicInterestPublicity publicOpinionOversight : Bool) : Bool := publicInterestPublicity && publicOpinionOversight

theorem mediaDutiesRequiresFirst (publicOpinionOversight : Bool) :
    mediaDuties false publicOpinionOversight = false := by rfl

example : mediaDuties true true = true := by decide
example : mediaDuties false true = false := by decide

/- 原文
第二十三条　对违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
-/

/- 处罚依据。条例违反行为依有关法律法规处罚 -/
def refersToPenaltyRules (violatesRegulation legalBasis : Bool) : Bool :=
  violatesRegulation && legalBasis

theorem noBasisNoReferral (v : Bool) : refersToPenaltyRules v false = false := by
  cases v <;> rfl

example : refersToPenaltyRules true true = true := by decide
example : refersToPenaltyRules true false = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市乡村清洁条例»
