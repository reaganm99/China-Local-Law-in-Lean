import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十七条（节选）　按照有关规定公开
地方分句中的行为和依据核对
-/
def criteria_872ae7fb70a9_27 : List String := ["符合指定规定"]
def meets_872ae7fb70a9_27 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_872ae7fb70a9_27.all fun key => reviews "公开" key == some true)
theorem rule_872ae7fb70a9_27 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_872ae7fb70a9_27 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_872ae7fb70a9_27, r "公开" k = some true := by
  simp [meets_872ae7fb70a9_27, List.all_eq_true, and_assoc]
example : meets_872ae7fb70a9_27 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_872ae7fb70a9_27 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_872ae7fb70a9_27 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_872ae7fb70a9_27 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_872ae7fb70a9_27 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十三条（节选）　依法协助
地方分句中的行为和依据核对
-/
def criteria_872ae7fb70a9_43 : List String := ["法律依据"]
def meets_872ae7fb70a9_43 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协助" == some true &&
    (criteria_872ae7fb70a9_43.all fun key => reviews "协助" key == some true)
theorem rule_872ae7fb70a9_43 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_872ae7fb70a9_43 a s e r = true ↔ a = true ∧ s = true ∧ e "协助" = some true ∧
    ∀ k ∈ criteria_872ae7fb70a9_43, r "协助" k = some true := by
  simp [meets_872ae7fb70a9_43, List.all_eq_true, and_assoc]
example : meets_872ae7fb70a9_43 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_872ae7fb70a9_43 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_872ae7fb70a9_43 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_872ae7fb70a9_43 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_872ae7fb70a9_43 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
