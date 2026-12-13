import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十八条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_73200ebca73d_28 : List String := ["法律依据"]
def meets_73200ebca73d_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_73200ebca73d_28.all fun key => reviews "执行" key == some true)
theorem rule_73200ebca73d_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_73200ebca73d_28 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_73200ebca73d_28, r "执行" k = some true := by
  simp [meets_73200ebca73d_28, List.all_eq_true, and_assoc]
example : meets_73200ebca73d_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_73200ebca73d_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_73200ebca73d_28 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_73200ebca73d_28 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_73200ebca73d_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十一条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_c1eca703cd1d_11 : List String := ["符合国家有关规定"]
def meets_c1eca703cd1d_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_c1eca703cd1d_11.all fun key => reviews "执行" key == some true)
theorem rule_c1eca703cd1d_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c1eca703cd1d_11 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_c1eca703cd1d_11, r "执行" k = some true := by
  simp [meets_c1eca703cd1d_11, List.all_eq_true, and_assoc]
example : meets_c1eca703cd1d_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c1eca703cd1d_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c1eca703cd1d_11 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_c1eca703cd1d_11 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_c1eca703cd1d_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十三条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_c1eca703cd1d_13 : List String := ["符合国家有关规定"]
def meets_c1eca703cd1d_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_c1eca703cd1d_13.all fun key => reviews "执行" key == some true)
theorem rule_c1eca703cd1d_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c1eca703cd1d_13 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_c1eca703cd1d_13, r "执行" k = some true := by
  simp [meets_c1eca703cd1d_13, List.all_eq_true, and_assoc]
example : meets_c1eca703cd1d_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c1eca703cd1d_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c1eca703cd1d_13 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_c1eca703cd1d_13 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_c1eca703cd1d_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十八条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_c1eca703cd1d_18 : List String := ["法律依据"]
def meets_c1eca703cd1d_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_c1eca703cd1d_18.all fun key => reviews "执行" key == some true)
theorem rule_c1eca703cd1d_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c1eca703cd1d_18 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_c1eca703cd1d_18, r "执行" k = some true := by
  simp [meets_c1eca703cd1d_18, List.all_eq_true, and_assoc]
example : meets_c1eca703cd1d_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c1eca703cd1d_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c1eca703cd1d_18 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_c1eca703cd1d_18 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_c1eca703cd1d_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
