import Std

/- 《上海市人口与计划生育条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
-/

namespace LocalLaw.«上海市».«本级».«上海市人口与计划生育条例»

/- 原文
第十三条　户籍所在地与现居住地不一致的，计划生育工作由其户籍所在地和现居住地的人民政府共同负责，以现居住地管理为主。
-/

/- 第十三条，行政管理职责。户籍所在地与现居住地不一致时，两地政府共责，以现居住地管理为主。 -/
inductive LocalResponsibility where
  | joint | primary
  deriving DecidableEq

def responsibilityWhenSeparate (locationsDiffer isResidence : Bool) :
    Option LocalResponsibility :=
  if locationsDiffer then
    some (if isResidence then .primary else .joint)
  else none

theorem jointResponsibilityWhenLocationsDiffer :
    responsibilityWhenSeparate true false = some .joint ∧
    responsibilityWhenSeparate true true = some .primary := by decide

example : responsibilityWhenSeparate true true = some .primary := by decide
example : responsibilityWhenSeparate false true = none := by decide

/- 原文
第三十八条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的公民，在子女十六周岁以前，由区卫生健康部门按照有关规定向其颁发《独生子女父母光荣证》（以下简称《光荣证》）。
-/

/- 第三十八条，光荣证颁发。以历史政策期间、自愿终身只生育一个子女、子女不足十六周岁及其他有关规定为颁证条件。 -/
def certificateConditions
    (duringOneChildPolicy voluntaryLifetimeOneChild meetsOtherRules : Bool)
    (childAge : Nat) : Bool :=
  duringOneChildPolicy && voluntaryLifetimeOneChild && meetsOtherRules && decide (childAge < 16)

theorem ageSixteenPrecludesCertificate :
    certificateConditions true true true 16 = false := by decide

example : certificateConditions true true true 15 = true := by decide
example : certificateConditions false true true 15 = false := by decide
example : certificateConditions true true false 15 = false := by decide

end LocalLaw.«上海市».«本级».«上海市人口与计划生育条例»
