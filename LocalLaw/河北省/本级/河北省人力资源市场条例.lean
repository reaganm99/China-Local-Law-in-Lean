import Std

/- 《河北省人力资源市场条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
-/

namespace LocalLaw.«河北省».«本级».«河北省人力资源市场条例»

/- 原文
第十五条　县级以上人民政府应当制定完善相关扶持政策，鼓励和支持人力资源服务机构提供人才供求对接服务，人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，可以根据引进人才的层次、数量按照规定给予补助。
-/

/- 引才补助。引进三类人才之一的人力资源服务机构可依规按人才层次和数量获得补助 -/
def talentTypeEligible (highLevel highSkill urgentShortage : Bool) : Bool :=
  highLevel || highSkill || urgentShortage

theorem urgentTalentSuffices (highLevel highSkill : Bool) :
    talentTypeEligible highLevel highSkill true = true := by
  cases highLevel <;> cases highSkill <;> decide

example : talentTypeEligible false true false = true := by decide
example : talentTypeEligible false false false = false := by decide

/- 原文
第四十三条　经营性人力资源服务机构应当在服务场所明示营业执照、服务项目、收费标准、监督机关和监督电话。从事职业中介活动的，还应当在服务场所明示人力资源服务许可证。
从事网络招聘服务的，应当依法在其网站、移动互联网应用程序等首页显著位置，持续公示营业执照、人力资源服务许可证等信息，或者上述信息的链接标识。
-/

/- 服务场所明示。经营性机构应明示基本信息，从事职业中介还须明示许可证 -/
def venueDisplayCompliant
    (intermediary businessLicense services fees supervisor phone permit : Bool) : Bool :=
  (businessLicense && services && fees && supervisor && phone) && (!intermediary || permit)

theorem intermediaryDisplayIff (businessLicense services fees supervisor phone permit : Bool) :
    venueDisplayCompliant true businessLicense services fees supervisor phone permit = true ↔
    businessLicense = true ∧ services = true ∧ fees = true ∧ supervisor = true ∧
      phone = true ∧ permit = true := by
  simp [venueDisplayCompliant, Bool.and_eq_true, and_assoc]

example : venueDisplayCompliant false true true true true true false = true := by decide
example : venueDisplayCompliant true true true true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人力资源市场条例»
