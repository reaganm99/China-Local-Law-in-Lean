import Std

/- 《山西省食品小作坊小经营店小摊点管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
-/

namespace LocalLaw.«山西省».«本级».«山西省食品小作坊小经营店小摊点管理条例»

/- 原文
第九条　任何组织和个人有权投诉、举报食品小作坊、小经营店和小摊点违反食品安全法律、法规的行为，依法向有关部门了解食品安全信息，提出监督管理和便民服务的意见和建议。
县级以上人民政府市场监督管理部门和其他有关部门应当公布举报电话、电子邮箱，接受咨询、投诉、举报，及时核实、处理、答复，对举报人的信息予以保密。
-/

/- 县级以上相关部门的举报渠道公开义务。县级以上市场监督管理部门和其他有关部门均须公布举报电话及电子邮箱 -/
def reportingChannelsComply (countyLevelOrAbove relevantAgency phonePublished
    emailPublished : Bool) : Bool :=
  !(countyLevelOrAbove && relevantAgency) || (phonePublished && emailPublished)

theorem responsible_agency_must_publish_both_channels (phone email : Bool) :
    reportingChannelsComply true true phone email = (phone && email) := rfl

example : reportingChannelsComply true true true true = true := by decide
example : reportingChannelsComply true true true false = false := by decide

/- 原文
第十五条　取得食品小作坊许可证、食品小经营店备案证的食品生产经营者，可以通过第三方平台或者自建网站经营食品，并遵守网络食品经营的相关规定。
-/

/- 持证食品小作坊通过第三方平台或自建网站经营。取得食品小作坊许可证的经营者可以使用规定的两类渠道经营食品，仍应遵守网络食品经营相关规定 -/
def workshopOnlineConditions (licensed thirdPartyPlatform ownWebsite
    followsOnlineRules : Bool) : Bool :=
  licensed && (thirdPartyPlatform || ownWebsite) && followsOnlineRules

theorem licensed_workshop_online_channels (thirdParty ownSite followsRules : Bool) :
    workshopOnlineConditions true thirdParty ownSite followsRules = true ↔
      (thirdParty = true ∨ ownSite = true) ∧ followsRules = true := by
  simp [workshopOnlineConditions]

example : workshopOnlineConditions true false true true = true := by decide
example : workshopOnlineConditions true true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省食品小作坊小经营店小摊点管理条例»
