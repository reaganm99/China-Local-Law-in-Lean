import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十六条（节选）　应当协助防汛、防震等部门担负抢险救灾任务
法定作为要求与同一事项的履行状态
-/
def omission_06ea8b6e57bf_36 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "协助" "防汛、防震等部门担负抢险救灾任务").map (· == false)
  else none
theorem rule_06ea8b6e57bf_36 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "协助" "防汛、防震等部门担负抢险救灾任务" = some false) :
    omission_06ea8b6e57bf_36 a m e r = some true := by simp [omission_06ea8b6e57bf_36, applies, fact]
example : omission_06ea8b6e57bf_36 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "协助" && v == "防汛、防震等部门担负抢险救灾任务" then some false else none) = some true := by decide
example : omission_06ea8b6e57bf_36 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_06ea8b6e57bf_36 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_06ea8b6e57bf_36 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二十二条（节选）　应当对有组织的国防教育活动实行免费开放
法定作为要求与同一事项的履行状态
-/
def omission_0d8d622ac03a_22 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "对" "有组织的国防教育活动实行免费开放").map (· == false)
  else none
theorem rule_0d8d622ac03a_22 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "对" "有组织的国防教育活动实行免费开放" = some false) :
    omission_0d8d622ac03a_22 a m e r = some true := by simp [omission_0d8d622ac03a_22, applies, fact]
example : omission_0d8d622ac03a_22 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "对" && v == "有组织的国防教育活动实行免费开放" then some false else none) = some true := by decide
example : omission_0d8d622ac03a_22 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_0d8d622ac03a_22 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_0d8d622ac03a_22 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
