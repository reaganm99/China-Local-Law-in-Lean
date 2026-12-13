import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二十二条（节选）　按时发放
地方程序中的时间与方式要求
-/
def criteria_028a31227bda_22 : List String := ["在指定时间内"]
def meets_028a31227bda_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发放" == some true &&
    (criteria_028a31227bda_22.all fun key => reviews "发放" key == some true)
theorem rule_028a31227bda_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_028a31227bda_22 a s e r = true ↔ a = true ∧ s = true ∧ e "发放" = some true ∧
    ∀ k ∈ criteria_028a31227bda_22, r "发放" k = some true := by
  simp [meets_028a31227bda_22, List.all_eq_true, and_assoc]
example : meets_028a31227bda_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_028a31227bda_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_028a31227bda_22 true true (fun _ => some true) (fun _ k => some (k != "在指定时间内")) = false := by decide
example : meets_028a31227bda_22 true true (fun _ => some true) (fun _ k => if k == "在指定时间内" then none else some true) = false := by decide
example : meets_028a31227bda_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十三条（节选）　主动承担
地方程序中的时间与方式要求
-/
def criteria_7b8bcce6671f_23 : List String := ["主动"]
def meets_7b8bcce6671f_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "承担" == some true &&
    (criteria_7b8bcce6671f_23.all fun key => reviews "承担" key == some true)
theorem rule_7b8bcce6671f_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7b8bcce6671f_23 a s e r = true ↔ a = true ∧ s = true ∧ e "承担" = some true ∧
    ∀ k ∈ criteria_7b8bcce6671f_23, r "承担" k = some true := by
  simp [meets_7b8bcce6671f_23, List.all_eq_true, and_assoc]
example : meets_7b8bcce6671f_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7b8bcce6671f_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7b8bcce6671f_23 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_7b8bcce6671f_23 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_7b8bcce6671f_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
