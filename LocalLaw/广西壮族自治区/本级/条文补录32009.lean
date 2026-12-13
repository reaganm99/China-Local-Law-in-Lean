import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第六条（节选）　依法批准
地方分句中的行为和依据核对
-/
def criteria_46bc5766f329_6 : List String := ["法律依据"]
def meets_46bc5766f329_6 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "批准" == some true &&
    (criteria_46bc5766f329_6.all fun key => reviews "批准" key == some true)
theorem rule_46bc5766f329_6 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_46bc5766f329_6 a s e r = true ↔ a = true ∧ s = true ∧ e "批准" = some true ∧
    ∀ k ∈ criteria_46bc5766f329_6, r "批准" k = some true := by
  simp [meets_46bc5766f329_6, List.all_eq_true, and_assoc]
example : meets_46bc5766f329_6 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_46bc5766f329_6 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_46bc5766f329_6 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_46bc5766f329_6 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_46bc5766f329_6 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
