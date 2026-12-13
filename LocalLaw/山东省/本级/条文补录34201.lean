import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十三条（节选）　应当严格遵守国家和省有关消防安全的管理规定
明示义务的对象、行为和履行核对
-/
def requiredAct_ca9dd422bfcd_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格遵守" "国家和省有关消防安全的管理规定").map (· == true) else none
theorem rule_ca9dd422bfcd_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格遵守" "国家和省有关消防安全的管理规定" = some false) :
    requiredAct_ca9dd422bfcd_23 i b r = some false := by simp [requiredAct_ca9dd422bfcd_23, h, v]
example : requiredAct_ca9dd422bfcd_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格遵守" && o == "国家和省有关消防安全的管理规定" then some true else none) = some true := by decide
example : requiredAct_ca9dd422bfcd_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_ca9dd422bfcd_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_ca9dd422bfcd_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十一条（节选）　应当附有中文说明书
明示义务的对象、行为和履行核对
-/
def requiredAct_e5fa8420741b_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "附有" "中文说明书").map (· == true) else none
theorem rule_e5fa8420741b_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "附有" "中文说明书" = some false) :
    requiredAct_e5fa8420741b_21 i b r = some false := by simp [requiredAct_e5fa8420741b_21, h, v]
example : requiredAct_e5fa8420741b_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "附有" && o == "中文说明书" then some true else none) = some true := by decide
example : requiredAct_e5fa8420741b_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e5fa8420741b_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e5fa8420741b_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
