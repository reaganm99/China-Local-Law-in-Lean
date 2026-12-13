import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十一条（节选）　应当通过规划引导、政策支持、市场主体培育等方式
明示义务的对象、行为和履行核对
-/
def requiredAct_908c937e56f6_51 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "通过" "规划引导、政策支持、市场主体培育等方式").map (· == true) else none
theorem rule_908c937e56f6_51 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "通过" "规划引导、政策支持、市场主体培育等方式" = some false) :
    requiredAct_908c937e56f6_51 i b r = some false := by simp [requiredAct_908c937e56f6_51, h, v]
example : requiredAct_908c937e56f6_51 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "通过" && o == "规划引导、政策支持、市场主体培育等方式" then some true else none) = some true := by decide
example : requiredAct_908c937e56f6_51 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_908c937e56f6_51 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_908c937e56f6_51 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第十九条（节选）　应当加强行业自律
明示义务的对象、行为和履行核对
-/
def requiredAct_e6d1aa177d08_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "行业自律").map (· == true) else none
theorem rule_e6d1aa177d08_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "行业自律" = some false) :
    requiredAct_e6d1aa177d08_19 i b r = some false := by simp [requiredAct_e6d1aa177d08_19, h, v]
example : requiredAct_e6d1aa177d08_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "行业自律" then some true else none) = some true := by decide
example : requiredAct_e6d1aa177d08_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e6d1aa177d08_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e6d1aa177d08_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第十三条（节选）　应当加强协调
明示义务的对象、行为和履行核对
-/
def requiredAct_798d0aa54709_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "协调").map (· == true) else none
theorem rule_798d0aa54709_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "协调" = some false) :
    requiredAct_798d0aa54709_13 i b r = some false := by simp [requiredAct_798d0aa54709_13, h, v]
example : requiredAct_798d0aa54709_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "协调" then some true else none) = some true := by decide
example : requiredAct_798d0aa54709_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_798d0aa54709_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_798d0aa54709_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
