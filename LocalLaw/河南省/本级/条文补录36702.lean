import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十七条（节选）　应当按照谁投资、谁所有、谁受益、谁负担的原则依法明晰所有权、经营权和管理权
法定作为要求与同一事项的履行状态
-/
def omission_f39e607db339_17 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "谁投资、谁所有、谁受益、谁负担的原则依法明晰所有权、经营权和管理权").map (· == false)
  else none
theorem rule_f39e607db339_17 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "谁投资、谁所有、谁受益、谁负担的原则依法明晰所有权、经营权和管理权" = some false) :
    omission_f39e607db339_17 a m e r = some true := by simp [omission_f39e607db339_17, applies, fact]
example : omission_f39e607db339_17 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "谁投资、谁所有、谁受益、谁负担的原则依法明晰所有权、经营权和管理权" then some false else none) = some true := by decide
example : omission_f39e607db339_17 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_f39e607db339_17 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_f39e607db339_17 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十二条（节选）　应当与重要信息系统同步规划、同步设计、同步建设、同步验收、同步使用
法定作为要求与同一事项的履行状态
-/
def omission_01a0511e2fc0_22 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "与" "重要信息系统同步规划、同步设计、同步建设、同步验收、同步使用").map (· == false)
  else none
theorem rule_01a0511e2fc0_22 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "与" "重要信息系统同步规划、同步设计、同步建设、同步验收、同步使用" = some false) :
    omission_01a0511e2fc0_22 a m e r = some true := by simp [omission_01a0511e2fc0_22, applies, fact]
example : omission_01a0511e2fc0_22 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "与" && v == "重要信息系统同步规划、同步设计、同步建设、同步验收、同步使用" then some false else none) = some true := by decide
example : omission_01a0511e2fc0_22 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_01a0511e2fc0_22 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_01a0511e2fc0_22 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十二条（节选）　应当利用综合交通枢纽优势
法定作为要求与同一事项的履行状态
-/
def omission_06a9b1e47c9b_42 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "利用" "综合交通枢纽优势").map (· == false)
  else none
theorem rule_06a9b1e47c9b_42 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "利用" "综合交通枢纽优势" = some false) :
    omission_06a9b1e47c9b_42 a m e r = some true := by simp [omission_06a9b1e47c9b_42, applies, fact]
example : omission_06a9b1e47c9b_42 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "利用" && v == "综合交通枢纽优势" then some false else none) = some true := by decide
example : omission_06a9b1e47c9b_42 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_06a9b1e47c9b_42 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_06a9b1e47c9b_42 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
