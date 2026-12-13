import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十三条（节选）　城镇个体劳动者按本人缴费基数的百分之二十五缴纳基本养老保险费。
城镇个体劳动者的养老缴费比例
-/
-- 对个人缴纳的基本养老保险费精确交叉相乘，金额单位相同。
def pensionDue_ba140424a521_13 (urbanSelfEmployed : Bool) (contributionBase payment : Nat) : Bool :=
  urbanSelfEmployed && decide (100 * payment = 25 * contributionBase)
theorem rule_ba140424a521_13 : pensionDue_ba140424a521_13 true 1200 300 = true ∧ pensionDue_ba140424a521_13 true 1200 301 = false := by decide
example : pensionDue_ba140424a521_13 true 1200 300 = true := by decide
example : pensionDue_ba140424a521_13 true 1200 301 = false := by decide
example : pensionDue_ba140424a521_13 false 1200 300 = false := by decide

end LocalLaw.Supplement
