import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十四条（节选）　应当采取适当方式征求有关方面意见
明示义务的对象、行为和履行核对
-/
def requiredAct_b4219dd11694_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "适当方式征求有关方面意见").map (· == true) else none
theorem rule_b4219dd11694_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "适当方式征求有关方面意见" = some false) :
    requiredAct_b4219dd11694_14 i b r = some false := by simp [requiredAct_b4219dd11694_14, h, v]
example : requiredAct_b4219dd11694_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "适当方式征求有关方面意见" then some true else none) = some true := by decide
example : requiredAct_b4219dd11694_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_b4219dd11694_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_b4219dd11694_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十七条（节选）　应当加强协作
明示义务的对象、行为和履行核对
-/
def requiredAct_7e7f5cd456b2_47 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "协作").map (· == true) else none
theorem rule_7e7f5cd456b2_47 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "协作" = some false) :
    requiredAct_7e7f5cd456b2_47 i b r = some false := by simp [requiredAct_7e7f5cd456b2_47, h, v]
example : requiredAct_7e7f5cd456b2_47 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "协作" then some true else none) = some true := by decide
example : requiredAct_7e7f5cd456b2_47 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_7e7f5cd456b2_47 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_7e7f5cd456b2_47 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第四十三条（节选）　应当配合做好相关工作
明示义务的对象、行为和履行核对
-/
def requiredAct_60c97001bf12_43 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "配合" "做好相关工作").map (· == true) else none
theorem rule_60c97001bf12_43 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "配合" "做好相关工作" = some false) :
    requiredAct_60c97001bf12_43 i b r = some false := by simp [requiredAct_60c97001bf12_43, h, v]
example : requiredAct_60c97001bf12_43 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "配合" && o == "做好相关工作" then some true else none) = some true := by decide
example : requiredAct_60c97001bf12_43 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_60c97001bf12_43 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_60c97001bf12_43 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
