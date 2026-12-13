import Std

/- 《松原市城区养犬管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例»

/- 原文
第八条　城市建成区内不得饲养、繁殖、携带大型犬和烈性犬等本条例禁养犬名录中的犬种。
对本条例施行前已经饲养的禁养犬只，养犬人应当自禁养犬名录公布之日起两个月内自行处理。
-/

/- 城市建成区的禁养犬管理。建成区内的禁养名录犬种不得饲养、繁殖或携带。 -/
inductive ListedDogAction where
  | keep | breed | carry | other

def listedDogActionProhibited (builtUp listed : Bool) (action : ListedDogAction) : Bool :=
  builtUp && listed && (match action with
    | .keep | .breed | .carry => true
    | .other => false)

theorem listed_dog_actions_prohibited :
    listedDogActionProhibited true true .keep = true ∧
    listedDogActionProhibited true true .breed = true ∧
    listedDogActionProhibited true true .carry = true := by decide

example : listedDogActionProhibited true true .carry = true := by decide
example : listedDogActionProhibited false true .carry = false := by decide
example : listedDogActionProhibited true false .keep = false := by decide

/- 原文
第二十三条　城市公园、广场行政管理部门可以在其管理的公园内开设犬只活动公共区域。犬只活动区域应当设立相应的环境卫生设施以及注明区域范围、开放时间、警示事项等内容的告示牌。
鼓励有条件的住宅区设立专门的遛犬场所。遛犬场所应当符合关于动物防疫和环境保护的规定，配备必要的设备设施，设置围栏、标识，并保持场地清洁。
-/

/- 管理部门在所管公园内开设的犬只活动公共区域。公园内开设的犬只活动公共区域须设置环境卫生设施及载明范围、开放时间和警示事项的告示牌。 -/
def publicDogAreaComplies (sanitation sign statesBoundary statesHours statesWarnings : Bool) : Bool :=
  sanitation && sign && statesBoundary && statesHours && statesWarnings

theorem public_dog_area_requires_all_notices (sanitation sign boundary hours warnings : Bool) :
    publicDogAreaComplies sanitation sign boundary hours warnings = true →
      sanitation = true ∧ sign = true ∧ boundary = true ∧ hours = true ∧ warnings = true := by
  cases sanitation <;> cases sign <;> cases boundary <;> cases hours <;> cases warnings <;> decide

example : publicDogAreaComplies true true true true true = true := by decide
example : publicDogAreaComplies true true true false true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例»
