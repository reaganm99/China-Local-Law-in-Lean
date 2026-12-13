import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十二条（节选）　企业按其全部职工月工资总额的百分之二十缴纳基本养老保险费，从1998年起每两年降低一个百分点，直至百分之十八。职工个人按其月工资总额的百分之五缴纳基本养老保险费，从1998年起每两年提高一个百分点，直至百分之八。
职工及企业费率调整边界
-/
-- 职工及企业费率调整边界。真为企业，假为职工。输入从一九九八年起按每两年一次已生效的调整次数，不推定首次调整月份。
def pensionRate_ba140424a521_12 (employer : Bool) (steps percent : Nat) : Bool :=
  percent == (if employer then 20 - min steps 2 else 5 + min steps 3)
theorem rule_ba140424a521_12 : pensionRate_ba140424a521_12 true 0 20 = true ∧ pensionRate_ba140424a521_12 true 3 17 = false := by decide
example : pensionRate_ba140424a521_12 true 0 20 = true := by decide
example : pensionRate_ba140424a521_12 true 1 19 = true := by decide
example : pensionRate_ba140424a521_12 true 5 18 = true := by decide
example : pensionRate_ba140424a521_12 false 0 5 = true := by decide
example : pensionRate_ba140424a521_12 false 2 7 = true := by decide
example : pensionRate_ba140424a521_12 false 4 8 = true := by decide
example : pensionRate_ba140424a521_12 true 3 17 = false := by decide
example : pensionRate_ba140424a521_12 false 4 9 = false := by decide
example : pensionRate_ba140424a521_12 true 1 20 = false := by decide

end LocalLaw.Supplement
