import Std

/-
《北京市古树名木保护管理条例》 · 1998年6月5日通过，2019年7月26日修正
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
-/

namespace LocalLaw.«北京市».«古树名木保护管理»

/- 原文 · 第二条第一款（节选）
第二条　本条例所称古树，是指树龄在百年以上的树木。凡树龄在三百年以上的树木为一级古树；其余的为二级古树。
-/

/- 仅按第一款计算树龄分级，输入为以年计的树龄。 -/
def gradeByAge (age : Nat) : Option Nat :=
  if 300 ≤ age then some 1 else if 100 ≤ age then some 2 else none

theorem firstGrade_iff (age : Nat) : gradeByAge age = some 1 ↔ 300 ≤ age := by
  by_cases first : 300 ≤ age
  · simp [gradeByAge, first]
  · by_cases second : 100 ≤ age <;> simp [gradeByAge, first, second]

example : gradeByAge 99 = none := by decide
example : gradeByAge 100 = some 2 := by decide
example : gradeByAge 299 = some 2 := by decide
example : gradeByAge 300 = some 1 := by decide

/- 原文 · 第十条
第十条　古树名木管护费用由管护责任单位或者个人负担；抢救、复壮费用，管护责任单位或者个人负担确有困难的，由园林绿化部门给予补贴。
-/

inductive Expense where
  | routineCare
  | rescue
  | rehabilitation

def subsidyRequired (expense : Expense) (establishedHardship : Bool) : Bool :=
  match expense with
  | .routineCare => false
  | .rescue | .rehabilitation => establishedHardship

theorem routineCareNoSubsidy (hardship : Bool) :
    subsidyRequired .routineCare hardship = false := rfl

example : subsidyRequired .rescue true = true := rfl
example : subsidyRequired .rehabilitation false = false := rfl

/- 原文 · 第十五条
第十五条　建设项目涉及古树名木的，在规划、设计和施工、安装中，应当采取避让保护措施。避让保护措施由建设单位报园林绿化部门批准，未经批准，不得施工。
　　因特殊情况确需迁移古树名木的，应当经市园林绿化部门审核，报市人民政府批准后，办理移植许可证，按照古树名木移植的有关规定组织施工。移植所需费用，由建设单位承担。
-/

def constructionMayProceed (involvesProtectedTree avoidsAndProtects approved : Bool) : Bool :=
  !involvesProtectedTree || (avoidsAndProtects && approved)

def transplantMayProceed
    (exceptionalNecessity cityDepartmentReviewed cityGovernmentApproved
      permit compliesWithTransplantRules : Bool) : Bool :=
  exceptionalNecessity && cityDepartmentReviewed && cityGovernmentApproved &&
    permit && compliesWithTransplantRules

theorem transplantRequiresPermit (compliesWithTransplantRules : Bool) :
    transplantMayProceed true true true false compliesWithTransplantRules = false := rfl

example : constructionMayProceed true true false = false := rfl
example : constructionMayProceed true true true = true := rfl
example : transplantMayProceed true true true true true = true := rfl
example : transplantMayProceed true false true true true = false := rfl

/- 原文 · 第二十条
第二十条　违反本条例第十二条第(六)项规定，砍伐古树名木的，由城市管理综合执法部门处以损失额3倍至5倍的罚款。
-/

/- 以同一最小货币单位表示已认定的损失额与拟处罚款金额。 -/
def fellingFineInRange (loss fine : Nat) : Prop :=
  3 * loss ≤ fine ∧ fine ≤ 5 * loss

instance (loss fine : Nat) : Decidable (fellingFineInRange loss fine) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem fellingFineEndpoints (loss : Nat) :
    fellingFineInRange loss (3 * loss) ∧ fellingFineInRange loss (5 * loss) := by
  unfold fellingFineInRange
  omega

example : fellingFineInRange 100 300 := by decide
example : fellingFineInRange 100 500 := by decide
example : ¬ fellingFineInRange 100 299 := by decide
example : ¬ fellingFineInRange 100 501 := by decide

end LocalLaw.«北京市».«古树名木保护管理»
