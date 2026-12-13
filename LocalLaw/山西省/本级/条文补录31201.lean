import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十一条（节选）　以书面形式提交
地方程序中的时间与方式要求
-/
def criteria_ba35a0ef2261_31 : List String := ["书面形式"]
def meets_ba35a0ef2261_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提交" == some true &&
    (criteria_ba35a0ef2261_31.all fun key => reviews "提交" key == some true)
theorem rule_ba35a0ef2261_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ba35a0ef2261_31 a s e r = true ↔ a = true ∧ s = true ∧ e "提交" = some true ∧
    ∀ k ∈ criteria_ba35a0ef2261_31, r "提交" k = some true := by
  simp [meets_ba35a0ef2261_31, List.all_eq_true, and_assoc]
example : meets_ba35a0ef2261_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ba35a0ef2261_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ba35a0ef2261_31 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_ba35a0ef2261_31 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_ba35a0ef2261_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十四条（节选）　依法调查
地方分句中的行为和依据核对
-/
def criteria_81c2dab4fc19_14 : List String := ["法律依据"]
def meets_81c2dab4fc19_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "调查" == some true &&
    (criteria_81c2dab4fc19_14.all fun key => reviews "调查" key == some true)
theorem rule_81c2dab4fc19_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_81c2dab4fc19_14 a s e r = true ↔ a = true ∧ s = true ∧ e "调查" = some true ∧
    ∀ k ∈ criteria_81c2dab4fc19_14, r "调查" k = some true := by
  simp [meets_81c2dab4fc19_14, List.all_eq_true, and_assoc]
example : meets_81c2dab4fc19_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_81c2dab4fc19_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_81c2dab4fc19_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_81c2dab4fc19_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_81c2dab4fc19_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
