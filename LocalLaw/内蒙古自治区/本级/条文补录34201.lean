import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十二条（节选）　应当依法履行报批手续
明示义务的对象、行为和履行核对
-/
def requiredAct_853764cc5acd_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法履行" "报批手续").map (· == true) else none
theorem rule_853764cc5acd_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法履行" "报批手续" = some false) :
    requiredAct_853764cc5acd_22 i b r = some false := by simp [requiredAct_853764cc5acd_22, h, v]
example : requiredAct_853764cc5acd_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法履行" && o == "报批手续" then some true else none) = some true := by decide
example : requiredAct_853764cc5acd_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_853764cc5acd_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_853764cc5acd_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第三条（节选）　应当坚持中国共产党的领导
明示义务的对象、行为和履行核对
-/
def requiredAct_1c798feebd99_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "中国共产党的领导").map (· == true) else none
theorem rule_1c798feebd99_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "中国共产党的领导" = some false) :
    requiredAct_1c798feebd99_3 i b r = some false := by simp [requiredAct_1c798feebd99_3, h, v]
example : requiredAct_1c798feebd99_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "中国共产党的领导" then some true else none) = some true := by decide
example : requiredAct_1c798feebd99_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1c798feebd99_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1c798feebd99_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十四条（节选）　应当确定消防安全重点部位
明示义务的对象、行为和履行核对
-/
def requiredAct_f1006d1b24f5_34 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "确定" "消防安全重点部位").map (· == true) else none
theorem rule_f1006d1b24f5_34 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "确定" "消防安全重点部位" = some false) :
    requiredAct_f1006d1b24f5_34 i b r = some false := by simp [requiredAct_f1006d1b24f5_34, h, v]
example : requiredAct_f1006d1b24f5_34 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "确定" && o == "消防安全重点部位" then some true else none) = some true := by decide
example : requiredAct_f1006d1b24f5_34 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f1006d1b24f5_34 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f1006d1b24f5_34 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
