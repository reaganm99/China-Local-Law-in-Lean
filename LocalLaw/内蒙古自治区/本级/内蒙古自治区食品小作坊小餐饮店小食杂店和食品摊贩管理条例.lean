import Std

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例»

/- 原文
第十四条　食品小作坊、小餐饮店和小食杂店应当依法取得营业执照，经旗县级人民政府食品安全监督管理部门登记后，方可从事食品生产经营。但是，销售食用农产品和仅销售预包装食品的，不需要登记。仅销售预包装食品的，应当报旗县级人民政府食品安全监督管理部门备案。
食品摊贩实行备案管理。
-/

/- 前三类主体的登记及备案。区分销售食用农产品、仅销售预包装食品及须登记的其他经营 -/
inductive FoodActivity where
  | edibleFarmProduct | onlyPrepackaged | other
  deriving DecidableEq

def foodBusinessMayOperate (activity : FoodActivity)
    (license registration filing : Bool) : Bool :=
  license && (match activity with
  | .edibleFarmProduct => true
  | .onlyPrepackaged => filing
  | .other => registration)

theorem prepackagedFiling (license filing : Bool) :
    foodBusinessMayOperate .onlyPrepackaged license false filing = (license && filing) := rfl

example : foodBusinessMayOperate .onlyPrepackaged true false true = true := rfl
example : foodBusinessMayOperate .onlyPrepackaged true true false = false := rfl

/- 原文
第五十三条　小餐饮店、小食杂店和食品摊贩履行了本条例规定的进货查验等义务，有充分证据证明其不知道所采购的食品不符合食品安全标准，并能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品；造成人身、财产或者其他损害的，依法承担赔偿责任。
-/

/- 小餐饮店、小食杂店和食品摊贩的免责及没收。在采购食品不合格的前提下检查查验等义务、证据及来源说明 -/
def foodViolationOutcome (noncompliant duties evidence truthfulSource : Bool) : Bool × Bool :=
  (noncompliant && duties && evidence && truthfulSource, noncompliant)

theorem confiscationDespiteExemption (noncompliant duties evidence truthfulSource : Bool)
    (h : (foodViolationOutcome noncompliant duties evidence truthfulSource).1 = true) :
    (foodViolationOutcome noncompliant duties evidence truthfulSource).2 = true := by
  cases noncompliant <;> simp_all [foodViolationOutcome]

example : foodViolationOutcome true true true true = (true, true) := rfl
example : foodViolationOutcome true true false true = (false, true) := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例»
