import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十二条（节选）　应当开展以边境稳定和国家安全为主要内容的国防教育活动
法定作为要求与同一事项的履行状态
-/
def omission_d7341324dec9_22 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "开展" "以边境稳定和国家安全为主要内容的国防教育活动").map (· == false)
  else none
theorem rule_d7341324dec9_22 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "开展" "以边境稳定和国家安全为主要内容的国防教育活动" = some false) :
    omission_d7341324dec9_22 a m e r = some true := by simp [omission_d7341324dec9_22, applies, fact]
example : omission_d7341324dec9_22 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "开展" && v == "以边境稳定和国家安全为主要内容的国防教育活动" then some false else none) = some true := by decide
example : omission_d7341324dec9_22 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_d7341324dec9_22 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_d7341324dec9_22 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十二条（节选）　应当依法甄别
法定作为要求与同一事项的履行状态
-/
def omission_7e9aa5386f95_42 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "依法" "甄别").map (· == false)
  else none
theorem rule_7e9aa5386f95_42 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "依法" "甄别" = some false) :
    omission_7e9aa5386f95_42 a m e r = some true := by simp [omission_7e9aa5386f95_42, applies, fact]
example : omission_7e9aa5386f95_42 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "依法" && v == "甄别" then some false else none) = some true := by decide
example : omission_7e9aa5386f95_42 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_7e9aa5386f95_42 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_7e9aa5386f95_42 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十一条（节选）　必须由具有相应资质等级的单位承担
法定作为要求与同一事项的履行状态
-/
def omission_1ad0fbf75278_11 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "由" "具有相应资质等级的单位承担").map (· == false)
  else none
theorem rule_1ad0fbf75278_11 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "由" "具有相应资质等级的单位承担" = some false) :
    omission_1ad0fbf75278_11 a m e r = some true := by simp [omission_1ad0fbf75278_11, applies, fact]
example : omission_1ad0fbf75278_11 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "由" && v == "具有相应资质等级的单位承担" then some false else none) = some true := by decide
example : omission_1ad0fbf75278_11 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_1ad0fbf75278_11 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_1ad0fbf75278_11 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
