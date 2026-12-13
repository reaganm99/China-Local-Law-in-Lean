import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十七条（节选）　被授予省“见义勇为英雄”称号的人员享受省级劳动模范待遇，被授予省、市“见义勇为模范”称号的人员享受市级劳动模范待遇。
见义勇为荣誉待遇等级
-/
-- 以单次授予的省英雄、省模范或市模范称号及相应待遇为输入，核对等级配对。
def honorLevel_2e4bcff4c1f2_17 (provinceHero provinceModel cityModel provinceBenefits cityBenefits : Bool) : Bool :=
  (provinceHero && provinceBenefits) || ((provinceModel || cityModel) && cityBenefits)
theorem rule_2e4bcff4c1f2_17 : honorLevel_2e4bcff4c1f2_17 false true false false true = true ∧ honorLevel_2e4bcff4c1f2_17 true false false false true = false := by decide
example : honorLevel_2e4bcff4c1f2_17 false true false false true = true := by decide
example : honorLevel_2e4bcff4c1f2_17 true false false false true = false := by decide
example : honorLevel_2e4bcff4c1f2_17 false true false true false = false := by decide
example : honorLevel_2e4bcff4c1f2_17 false false true true false = false := by decide

end LocalLaw.Supplement
