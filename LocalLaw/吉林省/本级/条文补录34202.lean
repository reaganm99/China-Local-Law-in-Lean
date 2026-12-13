import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十八条（节选）　不得列入营业外支出
明示禁止的行为与对象核对
-/
def prohibitedAct_bc76a49b776c_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "列入" "营业外支出").map (· == false) else none
theorem rule_bc76a49b776c_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "列入" "营业外支出" = some true) :
    prohibitedAct_bc76a49b776c_18 i b r = some false := by simp [prohibitedAct_bc76a49b776c_18, h, v]
example : prohibitedAct_bc76a49b776c_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "列入" && o == "营业外支出" then some false else none) = some true := by decide
example : prohibitedAct_bc76a49b776c_18 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_bc76a49b776c_18 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_bc76a49b776c_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十三条（节选）　不得使用清真标识
明示禁止的行为与对象核对
-/
def prohibitedAct_510bd08061f5_33 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "使用" "清真标识").map (· == false) else none
theorem rule_510bd08061f5_33 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "使用" "清真标识" = some true) :
    prohibitedAct_510bd08061f5_33 i b r = some false := by simp [prohibitedAct_510bd08061f5_33, h, v]
example : prohibitedAct_510bd08061f5_33 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "使用" && o == "清真标识" then some false else none) = some true := by decide
example : prohibitedAct_510bd08061f5_33 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_510bd08061f5_33 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_510bd08061f5_33 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十条（节选）　不得申请机动车驾驶证
明示禁止的行为与对象核对
-/
def prohibitedAct_d544f69c1a05_20 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "申请" "机动车驾驶证").map (· == false) else none
theorem rule_d544f69c1a05_20 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "申请" "机动车驾驶证" = some true) :
    prohibitedAct_d544f69c1a05_20 i b r = some false := by simp [prohibitedAct_d544f69c1a05_20, h, v]
example : prohibitedAct_d544f69c1a05_20 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "申请" && o == "机动车驾驶证" then some false else none) = some true := by decide
example : prohibitedAct_d544f69c1a05_20 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_d544f69c1a05_20 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_d544f69c1a05_20 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
