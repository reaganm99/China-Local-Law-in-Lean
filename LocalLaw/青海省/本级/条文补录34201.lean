import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十三条（节选）　应当实行招标
明示义务的对象、行为和履行核对
-/
def requiredAct_68c14068fbf3_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "实行" "招标").map (· == true) else none
theorem rule_68c14068fbf3_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "实行" "招标" = some false) :
    requiredAct_68c14068fbf3_13 i b r = some false := by simp [requiredAct_68c14068fbf3_13, h, v]
example : requiredAct_68c14068fbf3_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "实行" && o == "招标" then some true else none) = some true := by decide
example : requiredAct_68c14068fbf3_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_68c14068fbf3_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_68c14068fbf3_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十八条（节选）　必须依法进行预备役登记
明示义务的对象、行为和履行核对
-/
def requiredAct_36f94840e319_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法进行" "预备役登记").map (· == true) else none
theorem rule_36f94840e319_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法进行" "预备役登记" = some false) :
    requiredAct_36f94840e319_18 i b r = some false := by simp [requiredAct_36f94840e319_18, h, v]
example : requiredAct_36f94840e319_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法进行" && o == "预备役登记" then some true else none) = some true := by decide
example : requiredAct_36f94840e319_18 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_36f94840e319_18 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_36f94840e319_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
