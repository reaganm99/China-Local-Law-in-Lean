import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十四条（节选）　必须按照国家有关法规和标准执行
法定作为要求与同一事项的履行状态
-/
def omission_536d3066d874_14 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "国家有关法规和标准执行").map (· == false)
  else none
theorem rule_536d3066d874_14 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "国家有关法规和标准执行" = some false) :
    omission_536d3066d874_14 a m e r = some true := by simp [omission_536d3066d874_14, applies, fact]
example : omission_536d3066d874_14 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "国家有关法规和标准执行" then some false else none) = some true := by decide
example : omission_536d3066d874_14 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_536d3066d874_14 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_536d3066d874_14 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第四十二条（节选）　应当依法注销
法定作为要求与同一事项的履行状态
-/
def omission_573f0acfc483_42 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "依法" "注销").map (· == false)
  else none
theorem rule_573f0acfc483_42 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "依法" "注销" = some false) :
    omission_573f0acfc483_42 a m e r = some true := by simp [omission_573f0acfc483_42, applies, fact]
example : omission_573f0acfc483_42 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "依法" && v == "注销" then some false else none) = some true := by decide
example : omission_573f0acfc483_42 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_573f0acfc483_42 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_573f0acfc483_42 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
