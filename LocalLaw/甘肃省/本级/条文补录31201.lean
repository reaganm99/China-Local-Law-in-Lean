import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十九条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_0038ef84349d_29 : List String := ["符合国家有关规定"]
def meets_0038ef84349d_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_0038ef84349d_29.all fun key => reviews "执行" key == some true)
theorem rule_0038ef84349d_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0038ef84349d_29 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_0038ef84349d_29, r "执行" k = some true := by
  simp [meets_0038ef84349d_29, List.all_eq_true, and_assoc]
example : meets_0038ef84349d_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0038ef84349d_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0038ef84349d_29 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_0038ef84349d_29 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_0038ef84349d_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十三条（节选）　依法及时公布
地方分句中的行为和依据核对
-/
def criteria_d2738782f38e_13 : List String := ["法律依据", "及时"]
def meets_d2738782f38e_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_d2738782f38e_13.all fun key => reviews "公布" key == some true)
theorem rule_d2738782f38e_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d2738782f38e_13 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_d2738782f38e_13, r "公布" k = some true := by
  simp [meets_d2738782f38e_13, List.all_eq_true, and_assoc]
example : meets_d2738782f38e_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d2738782f38e_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d2738782f38e_13 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_d2738782f38e_13 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_d2738782f38e_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十七条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_d2738782f38e_17 : List String := ["定期"]
def meets_d2738782f38e_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_d2738782f38e_17.all fun key => reviews "开展" key == some true)
theorem rule_d2738782f38e_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d2738782f38e_17 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_d2738782f38e_17, r "开展" k = some true := by
  simp [meets_d2738782f38e_17, List.all_eq_true, and_assoc]
example : meets_d2738782f38e_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d2738782f38e_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d2738782f38e_17 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_d2738782f38e_17 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_d2738782f38e_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十三条（节选）　及时汇总
地方程序中的时间与方式要求
-/
def criteria_d8449a05defa_53 : List String := ["及时"]
def meets_d8449a05defa_53 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "汇总" == some true &&
    (criteria_d8449a05defa_53.all fun key => reviews "汇总" key == some true)
theorem rule_d8449a05defa_53 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d8449a05defa_53 a s e r = true ↔ a = true ∧ s = true ∧ e "汇总" = some true ∧
    ∀ k ∈ criteria_d8449a05defa_53, r "汇总" k = some true := by
  simp [meets_d8449a05defa_53, List.all_eq_true, and_assoc]
example : meets_d8449a05defa_53 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d8449a05defa_53 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d8449a05defa_53 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_d8449a05defa_53 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_d8449a05defa_53 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十五条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_2c9bd9d35166_25 : List String := ["符合国家有关规定"]
def meets_2c9bd9d35166_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_2c9bd9d35166_25.all fun key => reviews "执行" key == some true)
theorem rule_2c9bd9d35166_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2c9bd9d35166_25 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_2c9bd9d35166_25, r "执行" k = some true := by
  simp [meets_2c9bd9d35166_25, List.all_eq_true, and_assoc]
example : meets_2c9bd9d35166_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2c9bd9d35166_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2c9bd9d35166_25 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_2c9bd9d35166_25 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_2c9bd9d35166_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十七条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_633c78c6f876_17 : List String := ["及时"]
def meets_633c78c6f876_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_633c78c6f876_17.all fun key => reviews "报告" key == some true)
theorem rule_633c78c6f876_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_633c78c6f876_17 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_633c78c6f876_17, r "报告" k = some true := by
  simp [meets_633c78c6f876_17, List.all_eq_true, and_assoc]
example : meets_633c78c6f876_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_633c78c6f876_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_633c78c6f876_17 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_633c78c6f876_17 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_633c78c6f876_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十九条（节选）　依照法定程序执行
地方分句中的行为和依据核对
-/
def criteria_306315bf40c7_19 : List String := ["遵循法定程序"]
def meets_306315bf40c7_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_306315bf40c7_19.all fun key => reviews "执行" key == some true)
theorem rule_306315bf40c7_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_306315bf40c7_19 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_306315bf40c7_19, r "执行" k = some true := by
  simp [meets_306315bf40c7_19, List.all_eq_true, and_assoc]
example : meets_306315bf40c7_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_306315bf40c7_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_306315bf40c7_19 true true (fun _ => some true) (fun _ k => some (k != "遵循法定程序")) = false := by decide
example : meets_306315bf40c7_19 true true (fun _ => some true) (fun _ k => if k == "遵循法定程序" then none else some true) = false := by decide
example : meets_306315bf40c7_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十四条（节选）　依法处置
地方分句中的行为和依据核对
-/
def criteria_45366ff3a45e_14 : List String := ["法律依据"]
def meets_45366ff3a45e_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处置" == some true &&
    (criteria_45366ff3a45e_14.all fun key => reviews "处置" key == some true)
theorem rule_45366ff3a45e_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_45366ff3a45e_14 a s e r = true ↔ a = true ∧ s = true ∧ e "处置" = some true ∧
    ∀ k ∈ criteria_45366ff3a45e_14, r "处置" k = some true := by
  simp [meets_45366ff3a45e_14, List.all_eq_true, and_assoc]
example : meets_45366ff3a45e_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_45366ff3a45e_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_45366ff3a45e_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_45366ff3a45e_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_45366ff3a45e_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十七条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_6f8d478bc6cb_47 : List String := ["及时"]
def meets_6f8d478bc6cb_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_6f8d478bc6cb_47.all fun key => reviews "报告" key == some true)
theorem rule_6f8d478bc6cb_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6f8d478bc6cb_47 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_6f8d478bc6cb_47, r "报告" k = some true := by
  simp [meets_6f8d478bc6cb_47, List.all_eq_true, and_assoc]
example : meets_6f8d478bc6cb_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6f8d478bc6cb_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6f8d478bc6cb_47 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_6f8d478bc6cb_47 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_6f8d478bc6cb_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十九条（节选）　按照有关规定执行
地方分句中的行为和依据核对
-/
def criteria_56fc0a052800_19 : List String := ["符合指定规定"]
def meets_56fc0a052800_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_56fc0a052800_19.all fun key => reviews "执行" key == some true)
theorem rule_56fc0a052800_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_56fc0a052800_19 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_56fc0a052800_19, r "执行" k = some true := by
  simp [meets_56fc0a052800_19, List.all_eq_true, and_assoc]
example : meets_56fc0a052800_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_56fc0a052800_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_56fc0a052800_19 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_56fc0a052800_19 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_56fc0a052800_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
