import Std

/- 《资阳市安岳石刻保护条例》
资阳市人民代表大会常务委员会 · 索引公布日 2018-12-18，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市安岳石刻保护条例»

/- 原文
第二条　本条例适用于安岳石刻的保护、管理、研究和合理利用。\
本条例所称安岳石刻，是指安岳县行政区域内县级以上文物保护单位中的石刻文物及其附属文物。
-/

/- 安岳石刻的适用范围。安岳县内且属县级以上文物保护单位的石刻及附属文物纳入定义，并且活动须属保护、管理、研究或合理利用。 -/
inductive Activity where
  | protection | management | research | reasonableUse | other

def covered (inCounty protectedUnit carvingOrAccessory : Bool) (activity : Activity) : Bool :=
  inCounty && protectedUnit && carvingOrAccessory &&
    (match activity with
     | .other => false
     | _ => true)

theorem outOfCountyExcluded (u k : Bool) (a : Activity) :
    covered false u k a = false := rfl

example : covered true true true .research = true := rfl
example : covered true false true .management = false := rfl

/- 原文
第二十六条　安岳县人民政府文物、旅游等主管部门应当科学核定安岳石刻景区的游客承载量，制定突发事件应急预案和旅游旺季游客疏导方案，保证文物安全和游客安全。
-/

/- 景区游客承载量核定。县级文物、旅游等主管部门对安岳石刻景区负有科学核定游客承载量的职责。本模型限于该项行政职责。 -/
def capacityDuty (countyCompetentDepartment anyueScenicArea : Bool) : Bool :=
  countyCompetentDepartment && anyueScenicArea

theorem outsideScenicAreaNoCapacityDuty (d : Bool) : capacityDuty d false = false := by
  cases d <;> rfl

example : capacityDuty true true = true := rfl
example : capacityDuty false true = false := rfl

end LocalLaw.«四川省».«资阳市».«资阳市安岳石刻保护条例»
