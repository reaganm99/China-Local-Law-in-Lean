import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十四条（节选）　依法查处
地方分句中的行为和依据核对
-/
def criteria_08b28a7c83e7_14 : List String := ["法律依据"]
def meets_08b28a7c83e7_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "查处" == some true &&
    (criteria_08b28a7c83e7_14.all fun key => reviews "查处" key == some true)
theorem rule_08b28a7c83e7_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_08b28a7c83e7_14 a s e r = true ↔ a = true ∧ s = true ∧ e "查处" = some true ∧
    ∀ k ∈ criteria_08b28a7c83e7_14, r "查处" k = some true := by
  simp [meets_08b28a7c83e7_14, List.all_eq_true, and_assoc]
example : meets_08b28a7c83e7_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_08b28a7c83e7_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_08b28a7c83e7_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_08b28a7c83e7_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_08b28a7c83e7_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十八条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_8538a111b5d9_18 : List String := ["定期"]
def meets_8538a111b5d9_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_8538a111b5d9_18.all fun key => reviews "开展" key == some true)
theorem rule_8538a111b5d9_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8538a111b5d9_18 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_8538a111b5d9_18, r "开展" k = some true := by
  simp [meets_8538a111b5d9_18, List.all_eq_true, and_assoc]
example : meets_8538a111b5d9_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8538a111b5d9_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8538a111b5d9_18 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_8538a111b5d9_18 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_8538a111b5d9_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
