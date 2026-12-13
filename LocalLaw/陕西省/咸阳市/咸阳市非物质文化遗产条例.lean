import Std

/- 《咸阳市非物质文化遗产条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2023-10-29，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市非物质文化遗产条例»

/- 原文
第四条　非物质文化遗产保护、保存工作坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地和分级管理相结合的原则，注重其真实性、整体性和传承性。巩固党委领导、政府负责、部门协同、社会参与的工作格局。
-/

/- 非遗保护保存的管理原则。条文规定属地与分级管理相结合，并要求关注真实性、整体性、传承性。 -/
def has_heritage_management_elements (territorialManagement tieredManagement authenticity integrity transmission : Bool) : Bool :=
  territorialManagement && tieredManagement && authenticity && integrity && transmission

theorem has_heritage_management_elements_requires_transmission (territorialManagement tieredManagement authenticity integrity : Bool) :
    has_heritage_management_elements territorialManagement tieredManagement authenticity integrity false = false := by
  simp [has_heritage_management_elements, Bool.and_assoc]

example : has_heritage_management_elements true true true true true = true := by decide
example : has_heritage_management_elements true true true true false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市非物质文化遗产条例»
