import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十条（节选）　应当经过环境影响评价并建设污水处理设施
明示义务的对象、行为和履行核对
-/
def requiredAct_d858a1088755_20 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "经过" "环境影响评价并建设污水处理设施").map (· == true) else none
theorem rule_d858a1088755_20 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "经过" "环境影响评价并建设污水处理设施" = some false) :
    requiredAct_d858a1088755_20 i b r = some false := by simp [requiredAct_d858a1088755_20, h, v]
example : requiredAct_d858a1088755_20 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "经过" && o == "环境影响评价并建设污水处理设施" then some true else none) = some true := by decide
example : requiredAct_d858a1088755_20 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d858a1088755_20 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d858a1088755_20 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十五条（节选）　应当事先报经城镇排水与污水处理主管部门批准
明示义务的对象、行为和履行核对
-/
def requiredAct_814bb514de71_35 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "事先报经" "城镇排水与污水处理主管部门批准").map (· == true) else none
theorem rule_814bb514de71_35 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "事先报经" "城镇排水与污水处理主管部门批准" = some false) :
    requiredAct_814bb514de71_35 i b r = some false := by simp [requiredAct_814bb514de71_35, h, v]
example : requiredAct_814bb514de71_35 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "事先报经" && o == "城镇排水与污水处理主管部门批准" then some true else none) = some true := by decide
example : requiredAct_814bb514de71_35 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_814bb514de71_35 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_814bb514de71_35 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十一条（节选）　应当具备文字信息报送、文字呼叫功能
明示义务的对象、行为和履行核对
-/
def requiredAct_a5a87b670d7f_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "具备" "文字信息报送、文字呼叫功能").map (· == true) else none
theorem rule_a5a87b670d7f_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "具备" "文字信息报送、文字呼叫功能" = some false) :
    requiredAct_a5a87b670d7f_21 i b r = some false := by simp [requiredAct_a5a87b670d7f_21, h, v]
example : requiredAct_a5a87b670d7f_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "具备" && o == "文字信息报送、文字呼叫功能" then some true else none) = some true := by decide
example : requiredAct_a5a87b670d7f_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_a5a87b670d7f_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_a5a87b670d7f_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十五条（节选）　应当立即报告省人民政府森林防火指挥机构
明示义务的对象、行为和履行核对
-/
def requiredAct_e9152350f818_45 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "立即报告" "省人民政府森林防火指挥机构").map (· == true) else none
theorem rule_e9152350f818_45 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "立即报告" "省人民政府森林防火指挥机构" = some false) :
    requiredAct_e9152350f818_45 i b r = some false := by simp [requiredAct_e9152350f818_45, h, v]
example : requiredAct_e9152350f818_45 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "立即报告" && o == "省人民政府森林防火指挥机构" then some true else none) = some true := by decide
example : requiredAct_e9152350f818_45 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_e9152350f818_45 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_e9152350f818_45 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十七条（节选）　应当积极组织民兵参与维护社会治安
明示义务的对象、行为和履行核对
-/
def requiredAct_87004d71769d_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "积极组织" "民兵参与维护社会治安").map (· == true) else none
theorem rule_87004d71769d_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "积极组织" "民兵参与维护社会治安" = some false) :
    requiredAct_87004d71769d_27 i b r = some false := by simp [requiredAct_87004d71769d_27, h, v]
example : requiredAct_87004d71769d_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "积极组织" && o == "民兵参与维护社会治安" then some true else none) = some true := by decide
example : requiredAct_87004d71769d_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_87004d71769d_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_87004d71769d_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
