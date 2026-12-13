import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四条（节选）　应当遵循中医药发展规律
明示义务的对象、行为和履行核对
-/
def requiredAct_3caa8f7fb4e6_4 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "遵循" "中医药发展规律").map (· == true) else none
theorem rule_3caa8f7fb4e6_4 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "遵循" "中医药发展规律" = some false) :
    requiredAct_3caa8f7fb4e6_4 i b r = some false := by simp [requiredAct_3caa8f7fb4e6_4, h, v]
example : requiredAct_3caa8f7fb4e6_4 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "遵循" && o == "中医药发展规律" then some true else none) = some true := by decide
example : requiredAct_3caa8f7fb4e6_4 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_3caa8f7fb4e6_4 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_3caa8f7fb4e6_4 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十三条（节选）　应当建立专门帐簿
明示义务的对象、行为和履行核对
-/
def requiredAct_7fdd8cbc6f7a_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立" "专门帐簿").map (· == true) else none
theorem rule_7fdd8cbc6f7a_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立" "专门帐簿" = some false) :
    requiredAct_7fdd8cbc6f7a_23 i b r = some false := by simp [requiredAct_7fdd8cbc6f7a_23, h, v]
example : requiredAct_7fdd8cbc6f7a_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立" && o == "专门帐簿" then some true else none) = some true := by decide
example : requiredAct_7fdd8cbc6f7a_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_7fdd8cbc6f7a_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_7fdd8cbc6f7a_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十七条（节选）　应当给予登记
明示义务的对象、行为和履行核对
-/
def requiredAct_d618a471594d_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "给予" "登记").map (· == true) else none
theorem rule_d618a471594d_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "给予" "登记" = some false) :
    requiredAct_d618a471594d_27 i b r = some false := by simp [requiredAct_d618a471594d_27, h, v]
example : requiredAct_d618a471594d_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "给予" && o == "登记" then some true else none) = some true := by decide
example : requiredAct_d618a471594d_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d618a471594d_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d618a471594d_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第三十三条（节选）　应当设置明显标识
明示义务的对象、行为和履行核对
-/
def requiredAct_46bc5766f329_33 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "设置" "明显标识").map (· == true) else none
theorem rule_46bc5766f329_33 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "设置" "明显标识" = some false) :
    requiredAct_46bc5766f329_33 i b r = some false := by simp [requiredAct_46bc5766f329_33, h, v]
example : requiredAct_46bc5766f329_33 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "设置" && o == "明显标识" then some true else none) = some true := by decide
example : requiredAct_46bc5766f329_33 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_46bc5766f329_33 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_46bc5766f329_33 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第九条（节选）　应当依法履行审批手续
明示义务的对象、行为和履行核对
-/
def requiredAct_9a7551d8aa07_9 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法履行" "审批手续").map (· == true) else none
theorem rule_9a7551d8aa07_9 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法履行" "审批手续" = some false) :
    requiredAct_9a7551d8aa07_9 i b r = some false := by simp [requiredAct_9a7551d8aa07_9, h, v]
example : requiredAct_9a7551d8aa07_9 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法履行" && o == "审批手续" then some true else none) = some true := by decide
example : requiredAct_9a7551d8aa07_9 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_9a7551d8aa07_9 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_9a7551d8aa07_9 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第六条（节选）　应当参加民兵组织
明示义务的对象、行为和履行核对
-/
def requiredAct_50dd268ac7a5_6 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "参加" "民兵组织").map (· == true) else none
theorem rule_50dd268ac7a5_6 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "参加" "民兵组织" = some false) :
    requiredAct_50dd268ac7a5_6 i b r = some false := by simp [requiredAct_50dd268ac7a5_6, h, v]
example : requiredAct_50dd268ac7a5_6 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "参加" && o == "民兵组织" then some true else none) = some true := by decide
example : requiredAct_50dd268ac7a5_6 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_50dd268ac7a5_6 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_50dd268ac7a5_6 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十三条（节选）　应当建立人工繁育档案
明示义务的对象、行为和履行核对
-/
def requiredAct_f0b12360e673_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立" "人工繁育档案").map (· == true) else none
theorem rule_f0b12360e673_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立" "人工繁育档案" = some false) :
    requiredAct_f0b12360e673_23 i b r = some false := by simp [requiredAct_f0b12360e673_23, h, v]
example : requiredAct_f0b12360e673_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立" && o == "人工繁育档案" then some true else none) = some true := by decide
example : requiredAct_f0b12360e673_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f0b12360e673_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f0b12360e673_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第七条（节选）　应当履行各自职责
明示义务的对象、行为和履行核对
-/
def requiredAct_f121466f2ac8_7 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "履行" "各自职责").map (· == true) else none
theorem rule_f121466f2ac8_7 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "履行" "各自职责" = some false) :
    requiredAct_f121466f2ac8_7 i b r = some false := by simp [requiredAct_f121466f2ac8_7, h, v]
example : requiredAct_f121466f2ac8_7 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "履行" && o == "各自职责" then some true else none) = some true := by decide
example : requiredAct_f121466f2ac8_7 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f121466f2ac8_7 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f121466f2ac8_7 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
