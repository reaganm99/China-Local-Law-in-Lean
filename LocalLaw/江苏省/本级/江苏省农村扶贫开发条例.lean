import Std

/- 《江苏省农村扶贫开发条例》
江苏省人民代表大会常务委员会 · 索引公布日 2015-01-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农村扶贫开发条例»

/- 原文
第十三条　县级以上地方人民政府对低收入农户相对集中和经济薄弱村较多的地区，可以作为扶贫开发重点区域，统筹各类涉农资金和社会帮扶资源，实行重点帮扶和连片开发。
-/

/- 重点区域确定权限。县级以上地方人民政府对低收入农户相对集中且经济薄弱村较多的地区，可以将其作为扶贫开发重点区域。 -/
def priorityAreaPermission (localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages : Bool) : Bool :=
  localGovAtOrAboveCounty && lowIncomeConcentrated && manyEconomicallyWeakVillages

theorem priorityAreaPermitted (localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages : Bool) :
    priorityAreaPermission localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages = true ↔
      localGovAtOrAboveCounty = true ∧ lowIncomeConcentrated = true ∧ manyEconomicallyWeakVillages = true := by
  cases localGovAtOrAboveCounty <;> cases lowIncomeConcentrated <;>
    cases manyEconomicallyWeakVillages <;> decide

example : priorityAreaPermission true true true = true := by decide
example : priorityAreaPermission true true false = false := by decide

/- 原文
第二十三条　县级以上地方人民政府应当建立农村扶贫开发资金管理机制，实行统一管理，专款专用，任何单位和个人不得截留、挪用或者侵占。
-/

/- 扶贫开发资金管理与使用。农村扶贫开发资金实行统一管理、专款专用，禁止截留、挪用和侵占。 -/
def fundHandlingCompliant (unified earmarked withheld diverted appropriated : Bool) : Bool :=
  unified && earmarked && !withheld && !diverted && !appropriated

theorem fundHandlingMeetsRequirements (unified earmarked withheld diverted appropriated : Bool) :
    fundHandlingCompliant unified earmarked withheld diverted appropriated = true ↔
      unified = true ∧ earmarked = true ∧ withheld = false ∧ diverted = false ∧ appropriated = false := by
  cases unified <;> cases earmarked <;> cases withheld <;> cases diverted <;>
    cases appropriated <;> decide

example : fundHandlingCompliant true true false false false = true := by decide
example : fundHandlingCompliant true true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省农村扶贫开发条例»
