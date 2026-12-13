import Std

/- 《秦皇岛市海水浴场管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市海水浴场管理条例»

/- 原文
第十六条　海水浴场的经营管理单位由县、区人民政府根据海水浴场的建设方式和本县、区实际情况确定。鼓励采用招标投标等公开透明的方式确定经营管理单位，并签订书面经营协议。
书面经营协议除一般合同条款外，还应当包括移交的过渡期、海水浴场沙滩修复、水体清理、移交设施设备质量保障以及更衣、冲淋等主要服务项目的价格和调价机制等条款。
-/

/- 第二款明示的经营协议专门条款。经营协议应分别载明移交过渡期、沙滩修复、水体清理、移交设施设备质量保障以及主要服务的价格和调价机制 -/
structure Article16Terms where
  transitionPeriod : Bool
  beachRestoration : Bool
  waterCleanup : Bool
  transferredEquipmentQuality : Bool
  mainServicePrices : Bool
  priceAdjustmentMechanism : Bool

def article16ListedTermsPresent (terms : Article16Terms) : Bool :=
  terms.transitionPeriod && terms.beachRestoration && terms.waterCleanup &&
    terms.transferredEquipmentQuality && terms.mainServicePrices &&
    terms.priceAdjustmentMechanism

theorem article16_missing_adjustment (terms : Article16Terms)
    (missing : terms.priceAdjustmentMechanism = false) :
    article16ListedTermsPresent terms = false := by
  simp [article16ListedTermsPresent, missing]

example : article16ListedTermsPresent ⟨true, true, true, true, true, true⟩ = true := by
  decide

example : article16ListedTermsPresent ⟨true, true, true, true, true, false⟩ = false := by
  decide

/- 原文
第十八条　海水浴场应当免费开放。
海水浴场提供游泳服务的时间由县、区人民政府海水浴场主管部门规定并公告。
夜间开放的海水浴场应当具备适宜的照明条件。
-/

/- 第一款和第二款的开放收费与游泳服务时间公告。海水浴场免费开放，游泳服务时间由县、区人民政府海水浴场主管部门规定并公告 -/
def article18PublicAccessAndHours
    (freeEntry hoursSetByCompetentDepartment hoursAnnounced : Bool) : Bool :=
  freeEntry && hoursSetByCompetentDepartment && hoursAnnounced

theorem article18_unannounced_hours (freeEntry hoursSetByCompetentDepartment : Bool) :
    article18PublicAccessAndHours freeEntry hoursSetByCompetentDepartment false =
      false := by
  simp [article18PublicAccessAndHours]

example : article18PublicAccessAndHours true true true = true := by decide
example : article18PublicAccessAndHours true true false = false := by decide
example : article18PublicAccessAndHours false true true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市海水浴场管理条例»
