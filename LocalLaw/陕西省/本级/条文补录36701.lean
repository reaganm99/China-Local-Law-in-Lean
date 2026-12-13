import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十二条（节选）　应当征得患者同意
法定作为要求与同一事项的履行状态
-/
def omission_ab29e1352fde_22 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "征得" "患者同意").map (· == false)
  else none
theorem rule_ab29e1352fde_22 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "征得" "患者同意" = some false) :
    omission_ab29e1352fde_22 a m e r = some true := by simp [omission_ab29e1352fde_22, applies, fact]
example : omission_ab29e1352fde_22 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "征得" && v == "患者同意" then some false else none) = some true := by decide
example : omission_ab29e1352fde_22 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_ab29e1352fde_22 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_ab29e1352fde_22 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十三条（节选）　应当在经营场地安排等方面给予照顾
法定作为要求与同一事项的履行状态
-/
def omission_561be661a124_13 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "在" "经营场地安排等方面给予照顾").map (· == false)
  else none
theorem rule_561be661a124_13 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "在" "经营场地安排等方面给予照顾" = some false) :
    omission_561be661a124_13 a m e r = some true := by simp [omission_561be661a124_13, applies, fact]
example : omission_561be661a124_13 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "在" && v == "经营场地安排等方面给予照顾" then some false else none) = some true := by decide
example : omission_561be661a124_13 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_561be661a124_13 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_561be661a124_13 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十九条（节选）　应当按照与委托方的约定处置
法定作为要求与同一事项的履行状态
-/
def omission_de5a51cdc7f9_29 (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "按照" "与委托方的约定处置").map (· == false)
  else none
theorem rule_de5a51cdc7f9_29 (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "按照" "与委托方的约定处置" = some false) :
    omission_de5a51cdc7f9_29 a m e r = some true := by simp [omission_de5a51cdc7f9_29, applies, fact]
example : omission_de5a51cdc7f9_29 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "按照" && v == "与委托方的约定处置" then some false else none) = some true := by decide
example : omission_de5a51cdc7f9_29 2 7 (fun _ _ => some true) (fun _ _ _ _ => some true) = some false := by decide
example : omission_de5a51cdc7f9_29 2 7 (fun _ _ => some false) (fun _ _ _ _ => some false) = none := by decide
example : omission_de5a51cdc7f9_29 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some false else none) = none := by decide

end LocalLaw.Supplement
