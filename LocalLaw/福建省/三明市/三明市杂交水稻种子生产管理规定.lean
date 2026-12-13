import Std

/- 《三明市杂交水稻种子生产管理规定》
三明市人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
-/

namespace LocalLaw.«福建省».«三明市».«三明市杂交水稻种子生产管理规定»

/- 原文
第四条　市、县（市、区）人民政府应当科学规划、布局种子生产基地，按照规模化、机械化、集约化、标准化和信息化的要求推进种子生产基地集中连片建设和管理。
鼓励发挥基层组织作用，促进种子生产经营者、农业产业化龙头企业与村集体经济组织开展合作，推广整村推进、一村一企等合作模式，推动集中连片土地有序流转，建立长期稳定的种子生产基地。
种子生产基地应当具有与种子生产相适应的生产条件、设施，具备符合技术规范要求的隔离与培育条件，无检疫性有害生物。
-/

/- 第一款政府规划管理。市、县级政府推进基地集中连片建设和管理须遵循五项要求 -/
def basePlanningAligned (scale mechanization integration standardization information : Bool) : Bool :=
  scale && mechanization && integration && standardization && information

theorem basePlanningRequiresStandardization (scale mechanization integration information : Bool) :
    basePlanningAligned scale mechanization integration false information = false := by
  cases scale <;> cases mechanization <;> cases integration <;> rfl

example : basePlanningAligned true true true true true = true := by decide
example : basePlanningAligned true true true true false = false := by decide

end LocalLaw.«福建省».«三明市».«三明市杂交水稻种子生产管理规定»
