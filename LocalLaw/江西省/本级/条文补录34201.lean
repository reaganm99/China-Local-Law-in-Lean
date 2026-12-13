import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十七条（节选）　禁止开发利用地下空间
明示禁止的行为与对象核对
-/
def prohibitedAct_1e6ac418b375_17 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开发" "利用地下空间").map (· == false) else none
theorem rule_1e6ac418b375_17 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开发" "利用地下空间" = some true) :
    prohibitedAct_1e6ac418b375_17 i b r = some false := by simp [prohibitedAct_1e6ac418b375_17, h, v]
example : prohibitedAct_1e6ac418b375_17 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开发" && o == "利用地下空间" then some false else none) = some true := by decide
example : prohibitedAct_1e6ac418b375_17 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_1e6ac418b375_17 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_1e6ac418b375_17 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十五条（节选）　不得收取费用
明示禁止的行为与对象核对
-/
def prohibitedAct_bbfd0346473f_25 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "收取" "费用").map (· == false) else none
theorem rule_bbfd0346473f_25 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "收取" "费用" = some true) :
    prohibitedAct_bbfd0346473f_25 i b r = some false := by simp [prohibitedAct_bbfd0346473f_25, h, v]
example : prohibitedAct_bbfd0346473f_25 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "收取" && o == "费用" then some false else none) = some true := by decide
example : prohibitedAct_bbfd0346473f_25 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_bbfd0346473f_25 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_bbfd0346473f_25 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十二条（节选）　不得建造居民聚居区、大型商业区、党政机关办公场所和学校
明示禁止的行为与对象核对
-/
def prohibitedAct_af7a4912421b_42 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建造" "居民聚居区、大型商业区、党政机关办公场所和学校").map (· == false) else none
theorem rule_af7a4912421b_42 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建造" "居民聚居区、大型商业区、党政机关办公场所和学校" = some true) :
    prohibitedAct_af7a4912421b_42 i b r = some false := by simp [prohibitedAct_af7a4912421b_42, h, v]
example : prohibitedAct_af7a4912421b_42 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建造" && o == "居民聚居区、大型商业区、党政机关办公场所和学校" then some false else none) = some true := by decide
example : prohibitedAct_af7a4912421b_42 2 (fun _ => some true) (fun _ _ _ => some true) = some false := by decide
example : prohibitedAct_af7a4912421b_42 2 (fun _ => some false) (fun _ _ _ => some true) = none := by decide
example : prohibitedAct_af7a4912421b_42 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
