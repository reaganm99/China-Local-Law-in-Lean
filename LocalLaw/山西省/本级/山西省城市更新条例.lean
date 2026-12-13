import Std

/- 《山西省城市更新条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-04-14，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
-/

namespace LocalLaw.«山西省».«本级».«山西省城市更新条例»

/- 原文
第十五条　列入历史文化街区、不可移动文物、历史建筑、工业遗产、古树名木等保护名录的历史文化资源，应当按照有关法律、法规和经批准的保护规划实施保护。
对未列入保护名录的老城区、老街区、建（构）筑物、历史环境要素等历史文化资源，应当在城市更新专项规划、片区策划中明确相应的保护措施。
-/

/- 城市更新中的历史文化资源保护。列入名录的资源依照有关法律法规及经批准的保护规划实施保护，未列入名录的资源在专项规划、片区策划中明确相应保护措施 -/
def article15Protection (listed compliesWithLaw followsApprovedPlan
    specifiedInSpecialPlan specifiedInAreaPlan : Bool) : Bool :=
  if listed then compliesWithLaw && followsApprovedPlan
  else specifiedInSpecialPlan && specifiedInAreaPlan

theorem article15ListedResourceRequirements (area special : Bool) :
    article15Protection true true false special area = false := rfl

example : article15Protection false false false true true = true := rfl
example : article15Protection false true true true false = false := rfl

/- 原文
第二十条　城市更新项目应当按照以下规定确定实施主体：
（一）涉及单一物业权利人的，由物业权利人自行确定实施主体；
（二）涉及两个以上物业权利人的，通过协商或者表决的方式确定实施主体；
（三）涉及公共利益确需实施的城市更新项目，无法依据前两项规定确定实施主体的，由设区的市、县级人民政府充分征询物业权利人、利害关系人意见，依法确定实施主体，并通过政府门户网站公示。
-/

/- 城市更新中政府依法确定项目实施主体的分支。公共利益确需实施且无法通过权利人自行确定、协商或表决确定时，政府须充分征询权利人、利害关系人意见，依法确定并在政府门户网站公示 -/
def article20GovernmentRoute (necessaryForPublicInterest ownerRouteAvailable
    ownersConsulted interestedPartiesConsulted lawfullyDetermined publishedOnPortal : Bool) : Bool :=
  necessaryForPublicInterest && !ownerRouteAvailable && ownersConsulted &&
    interestedPartiesConsulted && lawfullyDetermined && publishedOnPortal

theorem article20OwnerRouteBarsGovernmentRoute (necessary owners parties lawful published : Bool) :
    article20GovernmentRoute necessary true owners parties lawful published = false := by
  cases necessary <;> rfl

example : article20GovernmentRoute true false true true true true = true := rfl
example : article20GovernmentRoute true false true false true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省城市更新条例»
