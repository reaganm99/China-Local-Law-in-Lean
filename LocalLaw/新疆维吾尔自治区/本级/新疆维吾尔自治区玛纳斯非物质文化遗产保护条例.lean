import Std

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-03-29，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区玛纳斯非物质文化遗产保护条例»

/- 原文
第十条　将玛纳斯史诗列入本级非物质文化遗产代表性项目名录的县级以上人民政府文化和旅游主管部门，应当组织编制本行政区域的玛纳斯非物质文化遗产保护规划。
-/

/- 本级保护规划的编制。县级以上人民政府文化和旅游主管部门将玛纳斯史诗列入本级代表性项目名录时，应当组织编制本行政区域的保护规划。 -/
def protectionPlanDuty (competentDepartmentAtOrAboveCounty listedAtOwnLevel : Bool) : Bool :=
  competentDepartmentAtOrAboveCounty && listedAtOwnLevel

theorem noPlanDutyWithoutLocalListing (competentDepartmentAtOrAboveCounty : Bool) :
    protectionPlanDuty competentDepartmentAtOrAboveCounty false = false := by
  cases competentDepartmentAtOrAboveCounty <;> rfl

example : protectionPlanDuty true true = true := by decide
example : protectionPlanDuty false true = false := by decide

/- 原文
第十八条　鼓励和支持公民、法人和其他组织依法开展玛纳斯非物质文化遗产的挖掘、记录、整理、研究和翻译，合理利用玛纳斯非物质文化遗产资源，开发文化产品，提供文化服务。
玛纳斯非物质文化遗产翻译工作应当尊重文化传统和语言特色，确保译文的真实性、准确性、完整性。
-/

/- 玛纳斯非遗翻译要求。翻译应尊重文化传统和语言特色，并确保译文真实、准确、完整。 -/
def translationComplies (respectsTradition respectsLanguage authentic accurate complete : Bool) : Bool :=
  respectsTradition && respectsLanguage && authentic && accurate && complete

theorem incompleteTranslationFails (respectsTradition respectsLanguage authentic accurate : Bool) :
    translationComplies respectsTradition respectsLanguage authentic accurate false = false := by
  simp [translationComplies]

example : translationComplies true true true true true = true := by decide
example : translationComplies true false true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区玛纳斯非物质文化遗产保护条例»
