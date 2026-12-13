import Std

/- 《吕梁市志愿服务条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市志愿服务条例»

/- 原文
第二条　本条例适用于在本市行政区域内开展的志愿服务以及与志愿服务有关的活动。
-/

/- 地域和活动范围。市内开展的志愿服务及相关活动适用本条例 -/
def inScope (withinCity volunteerService relatedActivity : Bool) : Bool :=
  withinCity && (volunteerService || relatedActivity)

theorem local_activity_in_scope (withinCity volunteerService relatedActivity : Bool) :
    inScope withinCity volunteerService relatedActivity = true ↔
      withinCity = true ∧ (volunteerService = true ∨ relatedActivity = true) := by
  simp [inScope]

example : inScope true false true = true := by decide
example : inScope false true true = false := by decide
example : inScope true false false = false := by decide

/- 原文
第十二条　志愿服务组织、提供志愿服务的其他组织开展志愿服务活动时，应当为志愿者提供下列保障：
（一）公开志愿服务项目内容及其相关信息，保障志愿者知情权和选择权；
（二）指导和帮助志愿者完成注册，如实记录志愿服务信息；
（三）开展相关知识、技能培训和安全教育；
（四）必要的卫生、医疗、交通、餐饮、住宿、通讯等保障；
（五）开展应急救援或者其他有安全风险的志愿服务活动前，购买相应人身意外伤害保险；
（六）法律法规规定的其他保障。
-/

/- 第二项的注册及记录保障。开展志愿服务活动的组织应指导和帮助注册，并如实记录志愿服务信息 -/
def registrationSafeguard (guidesAndHelpsRegistration truthfulRecord : Bool) : Bool :=
  guidesAndHelpsRegistration && truthfulRecord

theorem registration_without_record_insufficient (guidesAndHelpsRegistration : Bool) :
    registrationSafeguard guidesAndHelpsRegistration false = false := by
  simp [registrationSafeguard]

example : registrationSafeguard true true = true := by decide
example : registrationSafeguard true false = false := by decide
example : registrationSafeguard false true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市志愿服务条例»
