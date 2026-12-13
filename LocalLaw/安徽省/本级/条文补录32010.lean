import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第九条（节选）　按照国家规定实行
地方分句中的行为和依据核对
-/
def criteria_13a30ea78c84_9 : List String := ["符合国家规定"]
def meets_13a30ea78c84_9 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_13a30ea78c84_9.all fun key => reviews "实行" key == some true)
theorem rule_13a30ea78c84_9 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_13a30ea78c84_9 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_13a30ea78c84_9, r "实行" k = some true := by
  simp [meets_13a30ea78c84_9, List.all_eq_true, and_assoc]
example : meets_13a30ea78c84_9 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_13a30ea78c84_9 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_13a30ea78c84_9 true true (fun _ => some true) (fun _ k => some (k != "符合国家规定")) = false := by decide
example : meets_13a30ea78c84_9 true true (fun _ => some true) (fun _ k => if k == "符合国家规定" then none else some true) = false := by decide
example : meets_13a30ea78c84_9 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十一条（节选）　按规定缴纳
地方分句中的行为和依据核对
-/
def criteria_13a30ea78c84_21 : List String := ["符合指定规定"]
def meets_13a30ea78c84_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "缴纳" == some true &&
    (criteria_13a30ea78c84_21.all fun key => reviews "缴纳" key == some true)
theorem rule_13a30ea78c84_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_13a30ea78c84_21 a s e r = true ↔ a = true ∧ s = true ∧ e "缴纳" = some true ∧
    ∀ k ∈ criteria_13a30ea78c84_21, r "缴纳" k = some true := by
  simp [meets_13a30ea78c84_21, List.all_eq_true, and_assoc]
example : meets_13a30ea78c84_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_13a30ea78c84_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_13a30ea78c84_21 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_13a30ea78c84_21 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_13a30ea78c84_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
