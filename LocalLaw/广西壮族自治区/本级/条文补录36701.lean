import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十八条（节选）　应当立即放生
法定作为要求与同一事项的履行状态
-/
def omission_c58b2087891c_28 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "立即" "放生").map (· == false)
  else none
theorem rule_c58b2087891c_28 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "立即" "放生" = some false) :
    omission_c58b2087891c_28 a m e r = some true := by simp [omission_c58b2087891c_28, applies, fact]
example : omission_c58b2087891c_28 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "立即" && v == "放生" then some false else none) = some true := by decide
example : omission_c58b2087891c_28 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_c58b2087891c_28 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_c58b2087891c_28 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第七条（节选）　应当载明集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容
法定作为要求与同一事项的履行状态
-/
def omission_3bc7113b5e5a_7 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "载明" "集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容").map (· == false)
  else none
theorem rule_3bc7113b5e5a_7 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "载明" "集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容" = some false) :
    omission_3bc7113b5e5a_7 a m e r = some true := by simp [omission_3bc7113b5e5a_7, applies, fact]
example : omission_3bc7113b5e5a_7 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "载明" && v == "集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容" then some false else none) = some true := by decide
example : omission_3bc7113b5e5a_7 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_3bc7113b5e5a_7 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_3bc7113b5e5a_7 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十条（节选）　应当按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行
法定作为要求与同一事项的履行状态
-/
def omission_3bc7113b5e5a_20 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行").map (· == false)
  else none
theorem rule_3bc7113b5e5a_20 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行" = some false) :
    omission_3bc7113b5e5a_20 a m e r = some true := by simp [omission_3bc7113b5e5a_20, applies, fact]
example : omission_3bc7113b5e5a_20 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行" then some false else none) = some true := by decide
example : omission_3bc7113b5e5a_20 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_3bc7113b5e5a_20 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_3bc7113b5e5a_20 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十八条（节选）　应当依照有关法律规定给予补偿
法定作为要求与同一事项的履行状态
-/
def omission_5b45c14116b7_38 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "依照" "有关法律规定给予补偿").map (· == false)
  else none
theorem rule_5b45c14116b7_38 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "依照" "有关法律规定给予补偿" = some false) :
    omission_5b45c14116b7_38 a m e r = some true := by simp [omission_5b45c14116b7_38, applies, fact]
example : omission_5b45c14116b7_38 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "依照" && v == "有关法律规定给予补偿" then some false else none) = some true := by decide
example : omission_5b45c14116b7_38 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_5b45c14116b7_38 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_5b45c14116b7_38 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
