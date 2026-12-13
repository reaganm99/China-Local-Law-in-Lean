import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十条（节选）　应当按规定进行定期或不定期监督检查
明示义务的对象、行为和履行核对
-/
def requiredAct_7cfaf9c5b680_30 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "按规定进行" "定期或不定期监督检查").map (· == true) else none
theorem rule_7cfaf9c5b680_30 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "按规定进行" "定期或不定期监督检查" = some false) :
    requiredAct_7cfaf9c5b680_30 i b r = some false := by simp [requiredAct_7cfaf9c5b680_30, h, v]
example : requiredAct_7cfaf9c5b680_30 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "按规定进行" && o == "定期或不定期监督检查" then some true else none) = some true := by decide
example : requiredAct_7cfaf9c5b680_30 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_7cfaf9c5b680_30 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_7cfaf9c5b680_30 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三条（节选）　应当坚持中国共产党的领导
明示义务的对象、行为和履行核对
-/
def requiredAct_0534e4eb8b9b_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "中国共产党的领导").map (· == true) else none
theorem rule_0534e4eb8b9b_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "中国共产党的领导" = some false) :
    requiredAct_0534e4eb8b9b_3 i b r = some false := by simp [requiredAct_0534e4eb8b9b_3, h, v]
example : requiredAct_0534e4eb8b9b_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "中国共产党的领导" then some true else none) = some true := by decide
example : requiredAct_0534e4eb8b9b_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0534e4eb8b9b_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0534e4eb8b9b_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第四条（节选）　应当尊重公民的宗教信仰自由和民族风俗习惯
明示义务的对象、行为和履行核对
-/
def requiredAct_0534e4eb8b9b_4 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "尊重" "公民的宗教信仰自由和民族风俗习惯").map (· == true) else none
theorem rule_0534e4eb8b9b_4 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "尊重" "公民的宗教信仰自由和民族风俗习惯" = some false) :
    requiredAct_0534e4eb8b9b_4 i b r = some false := by simp [requiredAct_0534e4eb8b9b_4, h, v]
example : requiredAct_0534e4eb8b9b_4 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "尊重" && o == "公民的宗教信仰自由和民族风俗习惯" then some true else none) = some true := by decide
example : requiredAct_0534e4eb8b9b_4 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0534e4eb8b9b_4 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0534e4eb8b9b_4 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十三条（节选）　应当及时采取控制、消灭措施
明示义务的对象、行为和履行核对
-/
def requiredAct_1dfc8830a085_13 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "及时采取" "控制、消灭措施").map (· == true) else none
theorem rule_1dfc8830a085_13 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "及时采取" "控制、消灭措施" = some false) :
    requiredAct_1dfc8830a085_13 i b r = some false := by simp [requiredAct_1dfc8830a085_13, h, v]
example : requiredAct_1dfc8830a085_13 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "及时采取" && o == "控制、消灭措施" then some true else none) = some true := by decide
example : requiredAct_1dfc8830a085_13 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1dfc8830a085_13 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1dfc8830a085_13 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第四条（节选）　应当服从国家经济建设大局
明示义务的对象、行为和履行核对
-/
def requiredAct_94404d7f15c9_4 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "服从" "国家经济建设大局").map (· == true) else none
theorem rule_94404d7f15c9_4 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "服从" "国家经济建设大局" = some false) :
    requiredAct_94404d7f15c9_4 i b r = some false := by simp [requiredAct_94404d7f15c9_4, h, v]
example : requiredAct_94404d7f15c9_4 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "服从" && o == "国家经济建设大局" then some true else none) = some true := by decide
example : requiredAct_94404d7f15c9_4 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_94404d7f15c9_4 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_94404d7f15c9_4 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十条（节选）　应当进行科学评估
明示义务的对象、行为和履行核对
-/
def requiredAct_759913f3cad4_30 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "进行" "科学评估").map (· == true) else none
theorem rule_759913f3cad4_30 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "进行" "科学评估" = some false) :
    requiredAct_759913f3cad4_30 i b r = some false := by simp [requiredAct_759913f3cad4_30, h, v]
example : requiredAct_759913f3cad4_30 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "进行" && o == "科学评估" then some true else none) = some true := by decide
example : requiredAct_759913f3cad4_30 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_759913f3cad4_30 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_759913f3cad4_30 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十一条（节选）　应当依法组织民兵参加社会治安综合治理活动
明示义务的对象、行为和履行核对
-/
def requiredAct_e3c15382db1c_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "依法组织" "民兵参加社会治安综合治理活动").map (· == true) else none
theorem rule_e3c15382db1c_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "依法组织" "民兵参加社会治安综合治理活动" = some false) :
    requiredAct_e3c15382db1c_21 i b r = some false := by simp [requiredAct_e3c15382db1c_21, h, v]
example : requiredAct_e3c15382db1c_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "依法组织" && o == "民兵参加社会治安综合治理活动" then some true else none) = some true := by decide
example : requiredAct_e3c15382db1c_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e3c15382db1c_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e3c15382db1c_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三条（节选）　应当贯彻总体国家安全观
明示义务的对象、行为和履行核对
-/
def requiredAct_01a0511e2fc0_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "贯彻" "总体国家安全观").map (· == true) else none
theorem rule_01a0511e2fc0_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "贯彻" "总体国家安全观" = some false) :
    requiredAct_01a0511e2fc0_3 i b r = some false := by simp [requiredAct_01a0511e2fc0_3, h, v]
example : requiredAct_01a0511e2fc0_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "贯彻" && o == "总体国家安全观" then some true else none) = some true := by decide
example : requiredAct_01a0511e2fc0_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_01a0511e2fc0_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_01a0511e2fc0_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十八条（节选）　应当保护历史文化和特色风貌
明示义务的对象、行为和履行核对
-/
def requiredAct_06a9b1e47c9b_18 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "保护" "历史文化和特色风貌").map (· == true) else none
theorem rule_06a9b1e47c9b_18 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "保护" "历史文化和特色风貌" = some false) :
    requiredAct_06a9b1e47c9b_18 i b r = some false := by simp [requiredAct_06a9b1e47c9b_18, h, v]
example : requiredAct_06a9b1e47c9b_18 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "保护" && o == "历史文化和特色风貌" then some true else none) = some true := by decide
example : requiredAct_06a9b1e47c9b_18 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_06a9b1e47c9b_18 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_06a9b1e47c9b_18 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
