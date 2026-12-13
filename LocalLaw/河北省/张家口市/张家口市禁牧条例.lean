import Std

/- 《张家口市禁牧条例》
张家口市人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市禁牧条例»

/- 原文
第十一条　在禁牧范围内禁止从事下列活动：
(一)放养牛、羊等草食牲畜；
(二)擅自移动或者毁坏禁牧标志、界桩、围栏等设施；
(三）法律、法规规定禁止的其他活动。
-/

/- 禁牧范围内放养草食牲畜及擅动禁牧设施。禁牧范围内，放养草食牲畜或擅自移动、毁坏禁牧设施，均属所列禁止活动。 -/
def listedGrazingBanActivity
    (inBanArea grazingHerbivorousLivestock unauthorizedFacilityInterference : Bool) : Bool :=
  inBanArea && (grazingHerbivorousLivestock || unauthorizedFacilityInterference)

theorem unauthorizedFacilityInterferenceProhibited :
    listedGrazingBanActivity true false true = true := rfl

example : listedGrazingBanActivity true true false = true := rfl
example : listedGrazingBanActivity false true true = false := rfl

/- 原文
第十四条　禁牧区域的养殖户应当对牛、羊等草食牲畜实施舍词圈养。
各级人民政府对实施舍饲圈养的养殖户应当给予政策扶持。
-/

/- 禁牧区域养殖户舍饲圈养和政策扶持。以禁牧区域的养殖户为范围，区分草食牲畜圈养义务与实施圈养后的政策扶持。 -/
def mustKeepGrazingLivestockInPens
    (farmInBanArea raisesHerbivorousLivestock : Bool) : Bool :=
  farmInBanArea && raisesHerbivorousLivestock

def owesPenKeepingPolicySupport
    (farmInBanArea raisesHerbivorousLivestock implementsPenKeeping : Bool) : Bool :=
  mustKeepGrazingLivestockInPens farmInBanArea raisesHerbivorousLivestock &&
    implementsPenKeeping

theorem keepingTriggersPolicySupport (farmInBanArea raisesHerbivorousLivestock : Bool) :
    owesPenKeepingPolicySupport farmInBanArea raisesHerbivorousLivestock true =
      mustKeepGrazingLivestockInPens farmInBanArea raisesHerbivorousLivestock := by
  simp [owesPenKeepingPolicySupport]

example : owesPenKeepingPolicySupport true true true = true := rfl
example : owesPenKeepingPolicySupport true true false = false := rfl

end LocalLaw.«河北省».«张家口市».«张家口市禁牧条例»
