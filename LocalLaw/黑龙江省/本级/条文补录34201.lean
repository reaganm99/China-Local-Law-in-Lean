import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十九条（节选）　必须符合相应要求
明示义务的对象、行为和履行核对
-/
def requiredAct_d5e72f3df432_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "相应要求").map (· == true) else none
theorem rule_d5e72f3df432_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "相应要求" = some false) :
    requiredAct_d5e72f3df432_19 i b r = some false := by simp [requiredAct_d5e72f3df432_19, h, v]
example : requiredAct_d5e72f3df432_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "相应要求" then some true else none) = some true := by decide
example : requiredAct_d5e72f3df432_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d5e72f3df432_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d5e72f3df432_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第四条（节选）　应当坚持党的领导
明示义务的对象、行为和履行核对
-/
def requiredAct_1f71c0aa5ab6_4 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "党的领导").map (· == true) else none
theorem rule_1f71c0aa5ab6_4 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "党的领导" = some false) :
    requiredAct_1f71c0aa5ab6_4 i b r = some false := by simp [requiredAct_1f71c0aa5ab6_4, h, v]
example : requiredAct_1f71c0aa5ab6_4 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "党的领导" then some true else none) = some true := by decide
example : requiredAct_1f71c0aa5ab6_4 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1f71c0aa5ab6_4 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1f71c0aa5ab6_4 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十九条（节选）　应当组织民兵积极参与社会治安综合治理
明示义务的对象、行为和履行核对
-/
def requiredAct_ee201675896d_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "组织" "民兵积极参与社会治安综合治理").map (· == true) else none
theorem rule_ee201675896d_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "组织" "民兵积极参与社会治安综合治理" = some false) :
    requiredAct_ee201675896d_19 i b r = some false := by simp [requiredAct_ee201675896d_19, h, v]
example : requiredAct_ee201675896d_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "组织" && o == "民兵积极参与社会治安综合治理" then some true else none) = some true := by decide
example : requiredAct_ee201675896d_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_ee201675896d_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_ee201675896d_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十二条（节选）　应当立即报告公安机关并协助、配合调查取证
明示义务的对象、行为和履行核对
-/
def requiredAct_f2c9fc2b78f2_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "立即报告" "公安机关并协助、配合调查取证").map (· == true) else none
theorem rule_f2c9fc2b78f2_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "立即报告" "公安机关并协助、配合调查取证" = some false) :
    requiredAct_f2c9fc2b78f2_22 i b r = some false := by simp [requiredAct_f2c9fc2b78f2_22, h, v]
example : requiredAct_f2c9fc2b78f2_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "立即报告" && o == "公安机关并协助、配合调查取证" then some true else none) = some true := by decide
example : requiredAct_f2c9fc2b78f2_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_f2c9fc2b78f2_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_f2c9fc2b78f2_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十三条（节选）　应当组织公安机关交通管理、城市管理和交通运输等部门对交通标志、标线进行评估和调整
明示义务的对象、行为和履行核对
-/
def requiredAct_d3f68cd1e21b_123 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "组织" "公安机关交通管理、城市管理和交通运输等部门对交通标志、标线进行评估和调整").map (· == true) else none
theorem rule_d3f68cd1e21b_123 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "组织" "公安机关交通管理、城市管理和交通运输等部门对交通标志、标线进行评估和调整" = some false) :
    requiredAct_d3f68cd1e21b_123 i b r = some false := by simp [requiredAct_d3f68cd1e21b_123, h, v]
example : requiredAct_d3f68cd1e21b_123 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "组织" && o == "公安机关交通管理、城市管理和交通运输等部门对交通标志、标线进行评估和调整" then some true else none) = some true := by decide
example : requiredAct_d3f68cd1e21b_123 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d3f68cd1e21b_123 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d3f68cd1e21b_123 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
