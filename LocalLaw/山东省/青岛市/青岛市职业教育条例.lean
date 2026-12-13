import Std

/- 《青岛市职业教育条例》
青岛市人民代表大会常务委员会 · 索引公布日 2015-09-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市职业教育条例»

/- 原文
第三条　建立和完善政府推动、市场引导、行业指导、社会参与的职业教育办学体制。
-/

/- 职业教育办学体制。体制包含政府推动、市场引导、行业指导、社会参与。 -/
def educationSystem (government market industry society : Bool) : Bool :=
  government && market && industry && society

theorem noParticipation (government market industry : Bool) :
    educationSystem government market industry false = false := by
  simp [educationSystem]

example : educationSystem true true true true = true := by decide
example : educationSystem true true false true = false := by decide

/- 原文
第五十二条　人力资源社会保障部门应当会同教育部门建立职业教育毕业生就业和创新创业服务体系,有关部门应当为职业教育毕业生提供就业、创新创业等服务。
-/

/- 毕业生服务。人社部门会同教育部门建立服务体系，有关部门为毕业生提供就业、创新创业服务。 -/
def graduateServices (humanResources education employment innovation : Bool) : Bool :=
  humanResources && education && employment && innovation

theorem educationCooperationRequired (hr jobs innovation : Bool) :
    graduateServices hr false jobs innovation = false := by
  simp [graduateServices]

example : graduateServices true true true true = true := by decide
example : graduateServices true true true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市职业教育条例»
