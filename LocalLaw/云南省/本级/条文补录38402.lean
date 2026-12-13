import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十六条（节选）　经我省注册登记的花卉新品种，保护期限自登记之日起，草本花卉为5年，木本花卉为10年。我国加入的国际植物新品种保护公约的成员国已经授予品种权的品种，在我国尚未取得品种权，但已在我省注册登记的花卉新品种，保护期限参照该国相关规定予以确认。
花卉新品种一般保护期
-/
-- 花卉新品种一般保护期。木本为真，草本为假，已核实境外授权参照例外时不适用本分支，自本省登记日起算。
def flowerProtection_a9c82b6ba4c4_26 (registered foreignException woody : Bool) (years : Nat) : Bool :=
  registered && !foreignException && years == (if woody then 10 else 5)
theorem rule_a9c82b6ba4c4_26 : flowerProtection_a9c82b6ba4c4_26 true false true 10 = true ∧ flowerProtection_a9c82b6ba4c4_26 true true true 10 = false := by decide
example : flowerProtection_a9c82b6ba4c4_26 true false true 10 = true := by decide
example : flowerProtection_a9c82b6ba4c4_26 true false false 5 = true := by decide
example : flowerProtection_a9c82b6ba4c4_26 true true true 10 = false := by decide
example : flowerProtection_a9c82b6ba4c4_26 true false true 5 = false := by decide
example : flowerProtection_a9c82b6ba4c4_26 false false false 5 = false := by decide

end LocalLaw.Supplement
