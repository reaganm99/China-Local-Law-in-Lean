import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第十二条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_fc111b2819ed_12 : List String := ["法律依据"]
def meets_fc111b2819ed_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_fc111b2819ed_12.all fun key => reviews "实行" key == some true)
theorem rule_fc111b2819ed_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_fc111b2819ed_12 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_fc111b2819ed_12, r "实行" k = some true := by
  simp [meets_fc111b2819ed_12, List.all_eq_true, and_assoc]
example : meets_fc111b2819ed_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_fc111b2819ed_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_fc111b2819ed_12 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_fc111b2819ed_12 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_fc111b2819ed_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第三十一条（节选）　按照规定备案
地方分句中的行为和依据核对
-/
def criteria_9375f55d4569_31 : List String := ["符合指定规定"]
def meets_9375f55d4569_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "备案" == some true &&
    (criteria_9375f55d4569_31.all fun key => reviews "备案" key == some true)
theorem rule_9375f55d4569_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9375f55d4569_31 a s e r = true ↔ a = true ∧ s = true ∧ e "备案" = some true ∧
    ∀ k ∈ criteria_9375f55d4569_31, r "备案" k = some true := by
  simp [meets_9375f55d4569_31, List.all_eq_true, and_assoc]
example : meets_9375f55d4569_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9375f55d4569_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9375f55d4569_31 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_9375f55d4569_31 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_9375f55d4569_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十六条（节选）　主动审查
地方程序中的时间与方式要求
-/
def criteria_062169a98956_16 : List String := ["主动"]
def meets_062169a98956_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "审查" == some true &&
    (criteria_062169a98956_16.all fun key => reviews "审查" key == some true)
theorem rule_062169a98956_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_062169a98956_16 a s e r = true ↔ a = true ∧ s = true ∧ e "审查" = some true ∧
    ∀ k ∈ criteria_062169a98956_16, r "审查" k = some true := by
  simp [meets_062169a98956_16, List.all_eq_true, and_assoc]
example : meets_062169a98956_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_062169a98956_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_062169a98956_16 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_062169a98956_16 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_062169a98956_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四十六条（节选）　及时发布
地方程序中的时间与方式要求
-/
def criteria_de1fa597a792_46 : List String := ["及时"]
def meets_de1fa597a792_46 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_de1fa597a792_46.all fun key => reviews "发布" key == some true)
theorem rule_de1fa597a792_46 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_de1fa597a792_46 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_de1fa597a792_46, r "发布" k = some true := by
  simp [meets_de1fa597a792_46, List.all_eq_true, and_assoc]
example : meets_de1fa597a792_46 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_de1fa597a792_46 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_de1fa597a792_46 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_de1fa597a792_46 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_de1fa597a792_46 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第六十二条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_5dcb054b2bcb_62 : List String := ["符合国家有关规定"]
def meets_5dcb054b2bcb_62 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_5dcb054b2bcb_62.all fun key => reviews "执行" key == some true)
theorem rule_5dcb054b2bcb_62 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5dcb054b2bcb_62 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_5dcb054b2bcb_62, r "执行" k = some true := by
  simp [meets_5dcb054b2bcb_62, List.all_eq_true, and_assoc]
example : meets_5dcb054b2bcb_62 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5dcb054b2bcb_62 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5dcb054b2bcb_62 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_5dcb054b2bcb_62 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_5dcb054b2bcb_62 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十五条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_2a344d7569b3_35 : List String := ["及时"]
def meets_2a344d7569b3_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_2a344d7569b3_35.all fun key => reviews "报告" key == some true)
theorem rule_2a344d7569b3_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2a344d7569b3_35 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_2a344d7569b3_35, r "报告" k = some true := by
  simp [meets_2a344d7569b3_35, List.all_eq_true, and_assoc]
example : meets_2a344d7569b3_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2a344d7569b3_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2a344d7569b3_35 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2a344d7569b3_35 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_2a344d7569b3_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
