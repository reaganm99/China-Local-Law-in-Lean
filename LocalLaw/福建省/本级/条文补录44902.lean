import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第二条（节选）　长乐海蚌资源增殖保护区（以下简称保护区）范围为:从立桩礁正西3612米开始，折向正南3914米到达梅花五显鼻二级渔港外扩500米界线，转沿长乐市梅花镇东侧沿线至江田镇海螺塔以东十米等深线附近的海域，总面积20697公顷。
长乐海蚌资源增殖保护区面积记载
-/
-- 长乐海蚌资源增殖保护区面积记载。核对本条所指保护区的总面积公顷数，不依据单一面积判定地域归属。
def reserveArea_fe853cffe6c2_2 (isChangleReserve : Bool) (hectares : Nat) : Bool :=
  isChangleReserve && hectares == 20697
theorem rule_fe853cffe6c2_2 : reserveArea_fe853cffe6c2_2 true 20697 = true ∧ reserveArea_fe853cffe6c2_2 true 20696 = false := by decide
example : reserveArea_fe853cffe6c2_2 true 20697 = true := by decide
example : reserveArea_fe853cffe6c2_2 true 20696 = false := by decide
example : reserveArea_fe853cffe6c2_2 true 20698 = false := by decide
example : reserveArea_fe853cffe6c2_2 false 20697 = false := by decide

end LocalLaw.Supplement
