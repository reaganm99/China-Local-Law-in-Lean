import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十条（节选）　应当按照设计图纸在实地设置明显标志标识
法定作为要求与同一事项的履行状态
-/
def omission_13a30ea78c84_20 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "设计图纸在实地设置明显标志标识").map (· == false)
  else none
theorem rule_13a30ea78c84_20 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "设计图纸在实地设置明显标志标识" = some false) :
    omission_13a30ea78c84_20 a m e r = some true := by simp [omission_13a30ea78c84_20, applies, fact]
example : omission_13a30ea78c84_20 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "设计图纸在实地设置明显标志标识" then some false else none) = some true := by decide
example : omission_13a30ea78c84_20 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_13a30ea78c84_20 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_13a30ea78c84_20 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十一条（节选）　应当包括环境影响评价结论
法定作为要求与同一事项的履行状态
-/
def omission_ae52862f7280_11 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "包括" "环境影响评价结论").map (· == false)
  else none
theorem rule_ae52862f7280_11 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "包括" "环境影响评价结论" = some false) :
    omission_ae52862f7280_11 a m e r = some true := by simp [omission_ae52862f7280_11, applies, fact]
example : omission_ae52862f7280_11 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "包括" && v == "环境影响评价结论" then some false else none) = some true := by decide
example : omission_ae52862f7280_11 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_ae52862f7280_11 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_ae52862f7280_11 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十七条（节选）　必须按照国家有关法律和标准执行
法定作为要求与同一事项的履行状态
-/
def omission_f641ea2e23fc_17 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "国家有关法律和标准执行").map (· == false)
  else none
theorem rule_f641ea2e23fc_17 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "国家有关法律和标准执行" = some false) :
    omission_f641ea2e23fc_17 a m e r = some true := by simp [omission_f641ea2e23fc_17, applies, fact]
example : omission_f641ea2e23fc_17 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "国家有关法律和标准执行" then some false else none) = some true := by decide
example : omission_f641ea2e23fc_17 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_f641ea2e23fc_17 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_f641ea2e23fc_17 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
