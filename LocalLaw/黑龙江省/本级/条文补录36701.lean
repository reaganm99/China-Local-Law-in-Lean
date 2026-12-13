import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十八条（节选）　应当纳入对各级党委（党组）和领导干部贯彻落实国家安全责任制以及平安建设责任制的督查考核范围
法定作为要求与同一事项的履行状态
-/
def omission_1f71c0aa5ab6_18 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "纳入" "对各级党委（党组）和领导干部贯彻落实国家安全责任制以及平安建设责任制的督查考核范围").map (· == false)
  else none
theorem rule_1f71c0aa5ab6_18 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "纳入" "对各级党委（党组）和领导干部贯彻落实国家安全责任制以及平安建设责任制的督查考核范围" = some false) :
    omission_1f71c0aa5ab6_18 a m e r = some true := by simp [omission_1f71c0aa5ab6_18, applies, fact]
example : omission_1f71c0aa5ab6_18 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "纳入" && v == "对各级党委（党组）和领导干部贯彻落实国家安全责任制以及平安建设责任制的督查考核范围" then some false else none) = some true := by decide
example : omission_1f71c0aa5ab6_18 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_1f71c0aa5ab6_18 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_1f71c0aa5ab6_18 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十一条（节选）　应当在开展本民族语言文字教学的同时加强汉语言文字教学
法定作为要求与同一事项的履行状态
-/
def omission_a82d1d841bfd_11 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "在" "开展本民族语言文字教学的同时加强汉语言文字教学").map (· == false)
  else none
theorem rule_a82d1d841bfd_11 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "在" "开展本民族语言文字教学的同时加强汉语言文字教学" = some false) :
    omission_a82d1d841bfd_11 a m e r = some true := by simp [omission_a82d1d841bfd_11, applies, fact]
example : omission_a82d1d841bfd_11 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "在" && v == "开展本民族语言文字教学的同时加强汉语言文字教学" then some false else none) = some true := by decide
example : omission_a82d1d841bfd_11 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_a82d1d841bfd_11 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_a82d1d841bfd_11 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十八条（节选）　应当具有相关法律和专业知识
法定作为要求与同一事项的履行状态
-/
def omission_2890d68474e8_28 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "具有" "相关法律和专业知识").map (· == false)
  else none
theorem rule_2890d68474e8_28 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "具有" "相关法律和专业知识" = some false) :
    omission_2890d68474e8_28 a m e r = some true := by simp [omission_2890d68474e8_28, applies, fact]
example : omission_2890d68474e8_28 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "具有" && v == "相关法律和专业知识" then some false else none) = some true := by decide
example : omission_2890d68474e8_28 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_2890d68474e8_28 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_2890d68474e8_28 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
