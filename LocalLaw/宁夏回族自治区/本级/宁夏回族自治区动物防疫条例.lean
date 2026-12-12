import Std

/- 《宁夏回族自治区动物防疫条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2021-11-30
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区动物防疫条例»

/- 原文
第四条　县级以上人民政府应当将动物防疫工作纳入国民经济和社会发展规划，加强乡（镇）、街道办事处动物防疫组织和村级防疫员队伍建设，将动物疫病的监测、预防、控制、净化、消灭、检疫和病死动物的无害化处理，以及监督管理所需经费列入本级财政预算。
-/

/- 规划、组织与预算管理。县级以上政府统筹规划、基层组织建设及本级经费预算。 -/
def administrativeSupport (planned townshipOrganization villageStaffing budgeted : Bool) : Bool :=
  planned && townshipOrganization && villageStaffing && budgeted

theorem villageStaffingRequired (townshipOrganization : Bool) :
    administrativeSupport true townshipOrganization false true = false := by
  cases townshipOrganization <;> decide

example : administrativeSupport true true true true = true := by decide
example : administrativeSupport true true true false = false := by decide

/- 原文
第四十六条　当事人对具体行政行为不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
-/

/- 具体行政行为的救济途径。当事人对具体行政行为不服时，可以依法申请行政复议，也可以向人民法院提起行政诉讼。 -/
def selectedAdministrativeRemedy (objects review litigation : Bool) : Bool :=
  objects && (review || litigation)

theorem eitherRemedySuffices (review litigation : Bool)
    (h : review = true ∨ litigation = true) :
    selectedAdministrativeRemedy true review litigation = true := by
  rcases h with h | h
  · simp [selectedAdministrativeRemedy, h]
  · simp [selectedAdministrativeRemedy, h]

example : selectedAdministrativeRemedy true false true = true := by decide
example : selectedAdministrativeRemedy true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区动物防疫条例»
