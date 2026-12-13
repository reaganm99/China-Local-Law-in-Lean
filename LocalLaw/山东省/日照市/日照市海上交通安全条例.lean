import Std

/- 《日照市海上交通安全条例》
日照市人民代表大会常务委员会 · 索引公布日 2026-01-27，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
-/

namespace LocalLaw.«山东省».«日照市».«日照市海上交通安全条例»

/- 原文
第四十八条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。
-/

/- 条例适用范围的排除。本条排除军事管理范围内列明的三类管理事项。 -/
def excludedByArticle48 (listedInternalTrafficManagement militaryNavigationMarkManagement
    militaryPurposeActivityManagement : Bool) : Bool :=
  listedInternalTrafficManagement || militaryNavigationMarkManagement || militaryPurposeActivityManagement

theorem any_listed_category_excludes_application (internalTraffic navigationMarks purposeActivity : Bool)
    (listed : internalTraffic = true ∨ navigationMarks = true ∨ purposeActivity = true) :
    excludedByArticle48 internalTraffic navigationMarks purposeActivity = true := by
  cases internalTraffic <;> cases navigationMarks <;> cases purposeActivity <;>
    simp_all [excludedByArticle48]

example : excludedByArticle48 false true false = true := by decide
example : excludedByArticle48 true false false = true := by decide
example : excludedByArticle48 false false true = true := by decide
example : excludedByArticle48 false false false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市海上交通安全条例»
