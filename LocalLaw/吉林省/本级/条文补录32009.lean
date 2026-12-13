import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第六条（节选）　按照国家规定执行
地方分句中的行为和依据核对
-/
def criteria_d11e8bc92dbf_6 : List String := ["符合国家规定"]
def meets_d11e8bc92dbf_6 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_d11e8bc92dbf_6.all fun key => reviews "执行" key == some true)
theorem rule_d11e8bc92dbf_6 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d11e8bc92dbf_6 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_d11e8bc92dbf_6, r "执行" k = some true := by
  simp [meets_d11e8bc92dbf_6, List.all_eq_true, and_assoc]
example : meets_d11e8bc92dbf_6 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d11e8bc92dbf_6 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d11e8bc92dbf_6 true true (fun _ => some true) (fun _ k => some (k != "符合国家规定")) = false := by decide
example : meets_d11e8bc92dbf_6 true true (fun _ => some true) (fun _ k => if k == "符合国家规定" then none else some true) = false := by decide
example : meets_d11e8bc92dbf_6 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十五条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_d7341324dec9_25 : List String := ["符合国家有关规定"]
def meets_d7341324dec9_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_d7341324dec9_25.all fun key => reviews "执行" key == some true)
theorem rule_d7341324dec9_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d7341324dec9_25 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_d7341324dec9_25, r "执行" k = some true := by
  simp [meets_d7341324dec9_25, List.all_eq_true, and_assoc]
example : meets_d7341324dec9_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d7341324dec9_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d7341324dec9_25 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_d7341324dec9_25 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_d7341324dec9_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
