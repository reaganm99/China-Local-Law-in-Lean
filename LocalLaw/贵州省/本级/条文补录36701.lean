import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十九条（节选）　应当对单位组织的国防教育活动实行优惠或者免费
法定作为要求与同一事项的履行状态
-/
def omission_1cba9b5b6430_19 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "对" "单位组织的国防教育活动实行优惠或者免费").map (· == false)
  else none
theorem rule_1cba9b5b6430_19 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "对" "单位组织的国防教育活动实行优惠或者免费" = some false) :
    omission_1cba9b5b6430_19 a m e r = some true := by simp [omission_1cba9b5b6430_19, applies, fact]
example : omission_1cba9b5b6430_19 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "对" && v == "单位组织的国防教育活动实行优惠或者免费" then some false else none) = some true := by decide
example : omission_1cba9b5b6430_19 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_1cba9b5b6430_19 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_1cba9b5b6430_19 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十七条（节选）　应当在开展工作前通报所在地湿地保护管理机构或者相关行政主管部门
法定作为要求与同一事项的履行状态
-/
def omission_e9596a42e5c3_27 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "在" "开展工作前通报所在地湿地保护管理机构或者相关行政主管部门").map (· == false)
  else none
theorem rule_e9596a42e5c3_27 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "在" "开展工作前通报所在地湿地保护管理机构或者相关行政主管部门" = some false) :
    omission_e9596a42e5c3_27 a m e r = some true := by simp [omission_e9596a42e5c3_27, applies, fact]
example : omission_e9596a42e5c3_27 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "在" && v == "开展工作前通报所在地湿地保护管理机构或者相关行政主管部门" then some false else none) = some true := by decide
example : omission_e9596a42e5c3_27 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_e9596a42e5c3_27 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_e9596a42e5c3_27 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
