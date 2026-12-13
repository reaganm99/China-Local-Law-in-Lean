import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十四条（节选）　参保人员的基本养老保险个人账户按本人缴费工资的百分之八建立，由个人缴费形成。
养老个人账户比例与来源
-/
-- 仅核个人账户建立时的缴费工资比例与资金来源，金额同单位。
def personalAccount_e81b1a594a42_24 (insured fundedByIndividual : Bool) (contributionWage credited : Nat) : Bool :=
  insured && fundedByIndividual && decide (100 * credited = 8 * contributionWage)
theorem rule_e81b1a594a42_24 : personalAccount_e81b1a594a42_24 true true 3000 240 = true ∧ personalAccount_e81b1a594a42_24 true false 3000 240 = false := by decide
example : personalAccount_e81b1a594a42_24 true true 3000 240 = true := by decide
example : personalAccount_e81b1a594a42_24 true false 3000 240 = false := by decide
example : personalAccount_e81b1a594a42_24 true true 3000 239 = false := by decide

end LocalLaw.Supplement
