import Std

/- 《内蒙古自治区未成年人保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区未成年人保护条例»

/- 原文
第五十二条　自治区人民政府指导、管理专门教育和专门矫治教育工作，将专门学校建设纳入教育发展规划，统筹盟市开展专门学校建设，做到布局合理、资源集中、有效辐射。
旗县级以上人民政府应当根据需要合理设置专门学校，采取措施保障有严重不良行为的未成年人、未达到刑事责任年龄不予刑事处罚的涉罪未成年人接受义务教育。对正在接受专门教育、专门矫治教育的未成年人提供职业技术培训服务。
-/

/- 专门学校建设规划及统筹。自治区人民政府将专门学校建设纳入教育发展规划并统筹盟市建设。 -/
def SpecialSchoolPlanning (inDevelopmentPlan coordinatesConstruction : Bool) : Bool :=
  inDevelopmentPlan && coordinatesConstruction

theorem planningRequiresCoordination (planned coordinated : Bool)
    (h : SpecialSchoolPlanning planned coordinated = true) : coordinated = true := by
  cases planned <;> cases coordinated <;> simp_all [SpecialSchoolPlanning]

example : SpecialSchoolPlanning true true = true := by decide
example : SpecialSchoolPlanning true false = false := by decide

/- 原文
第五十六条　旗县级以上人民政府应当依托12345政务服务便民热线建立未成年人保护热线，及时受理、转介涉及未成年人权益保护的诉求，收集意见建议，提供咨询帮助；发挥12355青少年服务热线、12338妇女维权公益服务热线作用，为未成年人提供心理健康、法律维权、家庭教育指导、安全保护等咨询服务。
-/

/- 未成年人保护热线的诉求处理。就涉及未成年人权益保护的诉求，抽取及时受理和及时转介两项职责。 -/
def HotlineHandling (timelyReceipt timelyReferral : Bool) : Bool :=
  timelyReceipt && timelyReferral

theorem handlingRequiresTimelyReferral (receipt referral : Bool)
    (h : HotlineHandling receipt referral = true) : referral = true := by
  cases receipt <;> cases referral <;> simp_all [HotlineHandling]

example : HotlineHandling true true = true := by decide
example : HotlineHandling true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区未成年人保护条例»
