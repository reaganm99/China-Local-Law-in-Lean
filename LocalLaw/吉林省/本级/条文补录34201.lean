import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第三十条（节选）　应当遵循中医药人才成长规律
明示义务的对象、行为和履行核对
-/
def requiredAct_e13ee705a9d1_30 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "遵循" "中医药人才成长规律").map (· == true) else none
theorem rule_e13ee705a9d1_30 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "遵循" "中医药人才成长规律" = some false) :
    requiredAct_e13ee705a9d1_30 i b r = some false := by simp [requiredAct_e13ee705a9d1_30, h, v]
example : requiredAct_e13ee705a9d1_30 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "遵循" && o == "中医药人才成长规律" then some true else none) = some true := by decide
example : requiredAct_e13ee705a9d1_30 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e13ee705a9d1_30 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e13ee705a9d1_30 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第十一条（节选）　应当开设国防教育节目、栏目
明示义务的对象、行为和履行核对
-/
def requiredAct_d7341324dec9_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开设" "国防教育节目、栏目").map (· == true) else none
theorem rule_d7341324dec9_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开设" "国防教育节目、栏目" = some false) :
    requiredAct_d7341324dec9_11 i b r = some false := by simp [requiredAct_d7341324dec9_11, h, v]
example : requiredAct_d7341324dec9_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开设" && o == "国防教育节目、栏目" then some true else none) = some true := by decide
example : requiredAct_d7341324dec9_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d7341324dec9_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d7341324dec9_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十四条（节选）　应当严格遵守有关规定
明示义务的对象、行为和履行核对
-/
def requiredAct_d7341324dec9_34 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格遵守" "有关规定").map (· == true) else none
theorem rule_d7341324dec9_34 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格遵守" "有关规定" = some false) :
    requiredAct_d7341324dec9_34 i b r = some false := by simp [requiredAct_d7341324dec9_34, h, v]
example : requiredAct_d7341324dec9_34 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格遵守" && o == "有关规定" then some true else none) = some true := by decide
example : requiredAct_d7341324dec9_34 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d7341324dec9_34 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d7341324dec9_34 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十八条（节选）　应当纳入造林设计方案
明示义务的对象、行为和履行核对
-/
def requiredAct_49e360636412_28 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "纳入" "造林设计方案").map (· == true) else none
theorem rule_49e360636412_28 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "纳入" "造林设计方案" = some false) :
    requiredAct_49e360636412_28 i b r = some false := by simp [requiredAct_49e360636412_28, h, v]
example : requiredAct_49e360636412_28 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "纳入" && o == "造林设计方案" then some true else none) = some true := by decide
example : requiredAct_49e360636412_28 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_49e360636412_28 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_49e360636412_28 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第十二条（节选）　应当建立系谱档案、完善产品出入库记录等信息资料
明示义务的对象、行为和履行核对
-/
def requiredAct_e6a6128832ef_12 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立" "系谱档案、完善产品出入库记录等信息资料").map (· == true) else none
theorem rule_e6a6128832ef_12 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立" "系谱档案、完善产品出入库记录等信息资料" = some false) :
    requiredAct_e6a6128832ef_12 i b r = some false := by simp [requiredAct_e6a6128832ef_12, h, v]
example : requiredAct_e6a6128832ef_12 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立" && o == "系谱档案、完善产品出入库记录等信息资料" then some true else none) = some true := by decide
example : requiredAct_e6a6128832ef_12 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e6a6128832ef_12 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e6a6128832ef_12 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十七条（节选）　应当及时采取救治措施并按规定上报
明示义务的对象、行为和履行核对
-/
def requiredAct_5bf8b144e547_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "及时采取" "救治措施并按规定上报").map (· == true) else none
theorem rule_5bf8b144e547_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "及时采取" "救治措施并按规定上报" = some false) :
    requiredAct_5bf8b144e547_27 i b r = some false := by simp [requiredAct_5bf8b144e547_27, h, v]
example : requiredAct_5bf8b144e547_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "及时采取" && o == "救治措施并按规定上报" then some true else none) = some true := by decide
example : requiredAct_5bf8b144e547_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_5bf8b144e547_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_5bf8b144e547_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
