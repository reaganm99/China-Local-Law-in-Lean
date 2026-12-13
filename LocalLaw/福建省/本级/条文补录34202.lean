import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十六条（节选）　不得收取高于实际服务标准的费用
明示禁止的行为与对象核对
-/
def prohibitedAct_daa5c4dc28a9_36 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "收取" "高于实际服务标准的费用").map (· == false) else none
theorem rule_daa5c4dc28a9_36 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "收取" "高于实际服务标准的费用" = some true) :
    prohibitedAct_daa5c4dc28a9_36 i b r = some false := by simp [prohibitedAct_daa5c4dc28a9_36, h, v]
example : prohibitedAct_daa5c4dc28a9_36 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "收取" && o == "高于实际服务标准的费用" then some false else none) = some true := by decide
example : prohibitedAct_daa5c4dc28a9_36 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_daa5c4dc28a9_36 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_daa5c4dc28a9_36 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
