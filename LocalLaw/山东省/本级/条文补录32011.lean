import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十二条（节选）　按照规定征求
地方分句中的行为和依据核对
-/
def criteria_09fa367ed826_32 : List String := ["符合指定规定"]
def meets_09fa367ed826_32 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "征求" == some true &&
    (criteria_09fa367ed826_32.all fun key => reviews "征求" key == some true)
theorem rule_09fa367ed826_32 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_09fa367ed826_32 a s e r = true ↔ a = true ∧ s = true ∧ e "征求" = some true ∧
    ∀ k ∈ criteria_09fa367ed826_32, r "征求" k = some true := by
  simp [meets_09fa367ed826_32, List.all_eq_true, and_assoc]
example : meets_09fa367ed826_32 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_09fa367ed826_32 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_09fa367ed826_32 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_09fa367ed826_32 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_09fa367ed826_32 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十六条（节选）　按规定缴纳
地方分句中的行为和依据核对
-/
def criteria_ff7f1656ee46_16 : List String := ["符合指定规定"]
def meets_ff7f1656ee46_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "缴纳" == some true &&
    (criteria_ff7f1656ee46_16.all fun key => reviews "缴纳" key == some true)
theorem rule_ff7f1656ee46_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ff7f1656ee46_16 a s e r = true ↔ a = true ∧ s = true ∧ e "缴纳" = some true ∧
    ∀ k ∈ criteria_ff7f1656ee46_16, r "缴纳" k = some true := by
  simp [meets_ff7f1656ee46_16, List.all_eq_true, and_assoc]
example : meets_ff7f1656ee46_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ff7f1656ee46_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ff7f1656ee46_16 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_ff7f1656ee46_16 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_ff7f1656ee46_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
