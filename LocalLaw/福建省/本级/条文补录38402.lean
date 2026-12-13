import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十二条（节选）　企业职工基本养老保险个人账户按职工本人缴费基数的百分之十一建立，其中个人缴纳的基本养老保险费全部划入个人账户，其余从企业缴纳的基本养老保险费中划入。
养老个人账户建立比例与两方来源
-/
-- 养老个人账户建立比例与两方来源。个人缴费全部转入，其余由企业负担，金额同单位。
def accountShare_ba140424a521_22 (base personal enterprise credited : Nat) : Bool :=
  decide (100 * credited = 11 * base ∧ credited = personal + enterprise)
theorem rule_ba140424a521_22 : accountShare_ba140424a521_22 1000 70 40 110 = true ∧ accountShare_ba140424a521_22 1000 80 31 110 = false := by decide
example : accountShare_ba140424a521_22 1000 70 40 110 = true := by decide
example : accountShare_ba140424a521_22 1000 80 30 110 = true := by decide
example : accountShare_ba140424a521_22 1000 80 31 110 = false := by decide
example : accountShare_ba140424a521_22 1000 80 31 111 = false := by decide

end LocalLaw.Supplement
