import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十条（节选）　按照国家规定实行
地方分句中的行为和依据核对
-/
def criteria_2dcc2e042df1_10 : List String := ["符合国家规定"]
def meets_2dcc2e042df1_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_2dcc2e042df1_10.all fun key => reviews "实行" key == some true)
theorem rule_2dcc2e042df1_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2dcc2e042df1_10 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_2dcc2e042df1_10, r "实行" k = some true := by
  simp [meets_2dcc2e042df1_10, List.all_eq_true, and_assoc]
example : meets_2dcc2e042df1_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2dcc2e042df1_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2dcc2e042df1_10 true true (fun _ => some true) (fun _ k => some (k != "符合国家规定")) = false := by decide
example : meets_2dcc2e042df1_10 true true (fun _ => some true) (fun _ k => if k == "符合国家规定" then none else some true) = false := by decide
example : meets_2dcc2e042df1_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十七条（节选）　按照规定征求
地方分句中的行为和依据核对
-/
def criteria_491f1fac0240_27 : List String := ["符合指定规定"]
def meets_491f1fac0240_27 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "征求" == some true &&
    (criteria_491f1fac0240_27.all fun key => reviews "征求" key == some true)
theorem rule_491f1fac0240_27 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_491f1fac0240_27 a s e r = true ↔ a = true ∧ s = true ∧ e "征求" = some true ∧
    ∀ k ∈ criteria_491f1fac0240_27, r "征求" k = some true := by
  simp [meets_491f1fac0240_27, List.all_eq_true, and_assoc]
example : meets_491f1fac0240_27 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_491f1fac0240_27 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_491f1fac0240_27 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_491f1fac0240_27 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_491f1fac0240_27 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十二条（节选）　依法查处
地方分句中的行为和依据核对
-/
def criteria_d97fede34703_22 : List String := ["法律依据"]
def meets_d97fede34703_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "查处" == some true &&
    (criteria_d97fede34703_22.all fun key => reviews "查处" key == some true)
theorem rule_d97fede34703_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d97fede34703_22 a s e r = true ↔ a = true ∧ s = true ∧ e "查处" = some true ∧
    ∀ k ∈ criteria_d97fede34703_22, r "查处" k = some true := by
  simp [meets_d97fede34703_22, List.all_eq_true, and_assoc]
example : meets_d97fede34703_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d97fede34703_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d97fede34703_22 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_d97fede34703_22 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_d97fede34703_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十条（节选）　按照有关规定组织实施
地方分句中的行为和依据核对
-/
def criteria_05f9d2d1a38a_20 : List String := ["符合指定规定"]
def meets_05f9d2d1a38a_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织实施" == some true &&
    (criteria_05f9d2d1a38a_20.all fun key => reviews "组织实施" key == some true)
theorem rule_05f9d2d1a38a_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_05f9d2d1a38a_20 a s e r = true ↔ a = true ∧ s = true ∧ e "组织实施" = some true ∧
    ∀ k ∈ criteria_05f9d2d1a38a_20, r "组织实施" k = some true := by
  simp [meets_05f9d2d1a38a_20, List.all_eq_true, and_assoc]
example : meets_05f9d2d1a38a_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_05f9d2d1a38a_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_05f9d2d1a38a_20 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_05f9d2d1a38a_20 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_05f9d2d1a38a_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十三条（节选）　依法协助
地方分句中的行为和依据核对
-/
def criteria_9a3a72d2880f_13 : List String := ["法律依据"]
def meets_9a3a72d2880f_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协助" == some true &&
    (criteria_9a3a72d2880f_13.all fun key => reviews "协助" key == some true)
theorem rule_9a3a72d2880f_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9a3a72d2880f_13 a s e r = true ↔ a = true ∧ s = true ∧ e "协助" = some true ∧
    ∀ k ∈ criteria_9a3a72d2880f_13, r "协助" k = some true := by
  simp [meets_9a3a72d2880f_13, List.all_eq_true, and_assoc]
example : meets_9a3a72d2880f_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9a3a72d2880f_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9a3a72d2880f_13 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_9a3a72d2880f_13 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_9a3a72d2880f_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十七条（节选）　依法协助
地方分句中的行为和依据核对
-/
def criteria_9a3a72d2880f_47 : List String := ["法律依据"]
def meets_9a3a72d2880f_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协助" == some true &&
    (criteria_9a3a72d2880f_47.all fun key => reviews "协助" key == some true)
theorem rule_9a3a72d2880f_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9a3a72d2880f_47 a s e r = true ↔ a = true ∧ s = true ∧ e "协助" = some true ∧
    ∀ k ∈ criteria_9a3a72d2880f_47, r "协助" k = some true := by
  simp [meets_9a3a72d2880f_47, List.all_eq_true, and_assoc]
example : meets_9a3a72d2880f_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9a3a72d2880f_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9a3a72d2880f_47 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_9a3a72d2880f_47 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_9a3a72d2880f_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
