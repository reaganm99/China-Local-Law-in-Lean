import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第三条（节选）　应当贯彻总体国家安全观
明示义务的对象、行为和履行核对
-/
def requiredAct_563c5e062326_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "贯彻" "总体国家安全观").map (· == true) else none
theorem rule_563c5e062326_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "贯彻" "总体国家安全观" = some false) :
    requiredAct_563c5e062326_3 i b r = some false := by simp [requiredAct_563c5e062326_3, h, v]
example : requiredAct_563c5e062326_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "贯彻" && o == "总体国家安全观" then some true else none) = some true := by decide
example : requiredAct_563c5e062326_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_563c5e062326_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_563c5e062326_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十六条（节选）　应当结合实际
明示义务的对象、行为和履行核对
-/
def requiredAct_3954124550da_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "结合" "实际").map (· == true) else none
theorem rule_3954124550da_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "结合" "实际" = some false) :
    requiredAct_3954124550da_16 i b r = some false := by simp [requiredAct_3954124550da_16, h, v]
example : requiredAct_3954124550da_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "结合" && o == "实际" then some true else none) = some true := by decide
example : requiredAct_3954124550da_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_3954124550da_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_3954124550da_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十二条（节选）　应当自觉接受国防教育
明示义务的对象、行为和履行核对
-/
def requiredAct_3954124550da_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "自觉接受" "国防教育").map (· == true) else none
theorem rule_3954124550da_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "自觉接受" "国防教育" = some false) :
    requiredAct_3954124550da_22 i b r = some false := by simp [requiredAct_3954124550da_22, h, v]
example : requiredAct_3954124550da_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "自觉接受" && o == "国防教育" then some true else none) = some true := by decide
example : requiredAct_3954124550da_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_3954124550da_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_3954124550da_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十七条（节选）　应当加强安全生产的信息化管理
明示义务的对象、行为和履行核对
-/
def requiredAct_003a0d56f5bc_37 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "安全生产的信息化管理").map (· == true) else none
theorem rule_003a0d56f5bc_37 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "安全生产的信息化管理" = some false) :
    requiredAct_003a0d56f5bc_37 i b r = some false := by simp [requiredAct_003a0d56f5bc_37, h, v]
example : requiredAct_003a0d56f5bc_37 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "安全生产的信息化管理" then some true else none) = some true := by decide
example : requiredAct_003a0d56f5bc_37 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_003a0d56f5bc_37 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_003a0d56f5bc_37 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十五条（节选）　必须达到灭菌
明示义务的对象、行为和履行核对
-/
def requiredAct_2393661c19f3_15 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "达到" "灭菌").map (· == true) else none
theorem rule_2393661c19f3_15 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "达到" "灭菌" = some false) :
    requiredAct_2393661c19f3_15 i b r = some false := by simp [requiredAct_2393661c19f3_15, h, v]
example : requiredAct_2393661c19f3_15 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "达到" && o == "灭菌" then some true else none) = some true := by decide
example : requiredAct_2393661c19f3_15 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_2393661c19f3_15 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_2393661c19f3_15 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三条（节选）　应当贯彻总体国家安全观
明示义务的对象、行为和履行核对
-/
def requiredAct_e69e766c658f_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "贯彻" "总体国家安全观").map (· == true) else none
theorem rule_e69e766c658f_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "贯彻" "总体国家安全观" = some false) :
    requiredAct_e69e766c658f_3 i b r = some false := by simp [requiredAct_e69e766c658f_3, h, v]
example : requiredAct_e69e766c658f_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "贯彻" && o == "总体国家安全观" then some true else none) = some true := by decide
example : requiredAct_e69e766c658f_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e69e766c658f_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e69e766c658f_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十六条（节选）　必须进行一次整顿
明示义务的对象、行为和履行核对
-/
def requiredAct_3c2745aeaba3_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "进行" "一次整顿").map (· == true) else none
theorem rule_3c2745aeaba3_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "进行" "一次整顿" = some false) :
    requiredAct_3c2745aeaba3_16 i b r = some false := by simp [requiredAct_3c2745aeaba3_16, h, v]
example : requiredAct_3c2745aeaba3_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "进行" && o == "一次整顿" then some true else none) = some true := by decide
example : requiredAct_3c2745aeaba3_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_3c2745aeaba3_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_3c2745aeaba3_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
