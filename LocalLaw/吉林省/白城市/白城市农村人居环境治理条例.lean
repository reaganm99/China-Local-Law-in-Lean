import Std

/- 《白城市农村人居环境治理条例》
白城市人民代表大会常务委员会 · 索引公布日 2024-04-03，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
-/

namespace LocalLaw.«吉林省».«白城市».«白城市农村人居环境治理条例»

/- 原文
第十六条　村（居）民委员会可以召集村（居）民会议，将下列事项纳入村规民约、居民公约：
（一）门前责任区管理的行为规范；
（二）保持自家庭院、房前屋后清洁卫生的行为规范；
（三）垃圾、废弃物处理和综合利用的行为规范；
（四）污水治理的行为规范；
（五）畜禽粪污处置和综合利用的行为规范；
（六）公共空间秩序和环境卫生保护的行为规范；
（七）爱护农村人居环境治理基础设施的行为规范；
（八）其他与农村人居环境治理有关需要纳入的事项。
-/

/- 第一、二、六、七项列举的村规民约及居民公约事项。村（居）民委员会可以召集村（居）民会议，将列举事项纳入相应公约。 -/
inductive ConventionTopic where
  | frontage | householdCleanliness | publicSpace | infrastructure | other

def listedConventionTopic : ConventionTopic → Bool
  | .frontage | .householdCleanliness | .publicSpace | .infrastructure => true
  | .other => false

theorem listedFrontAreaAndInfrastructure (topic : ConventionTopic)
    (h : topic = .frontage ∨ topic = .infrastructure) :
    listedConventionTopic topic = true := by
  rcases h with rfl | rfl <;> rfl

example : listedConventionTopic .publicSpace = true := rfl
example : listedConventionTopic .other = false := rfl

/- 原文
第三十七条　农作物秸秆应当妥善处理，有效利用，不得乱堆乱放和在禁止焚烧区域露天焚烧。
-/

/- 秸秆乱堆乱放和禁烧区域露天焚烧两项禁止行为。乱堆乱放独立构成触发条件，露天焚烧还要求处于禁止焚烧区域。 -/
def prohibitedStrawHandling (disorderlyPiling prohibitedArea openBurning : Bool) : Bool :=
  disorderlyPiling || (prohibitedArea && openBurning)

theorem openBurningInProhibitedArea (disorderlyPiling prohibitedArea openBurning : Bool)
    (area : prohibitedArea = true) (burn : openBurning = true) :
    prohibitedStrawHandling disorderlyPiling prohibitedArea openBurning = true := by
  subst prohibitedArea
  subst openBurning
  cases disorderlyPiling <;> rfl

example : prohibitedStrawHandling true false false = true := rfl
example : prohibitedStrawHandling false false true = false := rfl

end LocalLaw.«吉林省».«白城市».«白城市农村人居环境治理条例»
