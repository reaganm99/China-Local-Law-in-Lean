import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十一条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_69b9fa6a7fff_51 : List String := ["面向社会"]
def meets_69b9fa6a7fff_51 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_69b9fa6a7fff_51.all fun key => reviews "公布" key == some true)
theorem rule_69b9fa6a7fff_51 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_69b9fa6a7fff_51 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_69b9fa6a7fff_51, r "公布" k = some true := by
  simp [meets_69b9fa6a7fff_51, List.all_eq_true, and_assoc]
example : meets_69b9fa6a7fff_51 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_69b9fa6a7fff_51 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_69b9fa6a7fff_51 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_69b9fa6a7fff_51 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_69b9fa6a7fff_51 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十三条（节选）　及时收集
地方程序中的时间与方式要求
-/
def criteria_c747a087ce4a_43 : List String := ["及时"]
def meets_c747a087ce4a_43 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "收集" == some true &&
    (criteria_c747a087ce4a_43.all fun key => reviews "收集" key == some true)
theorem rule_c747a087ce4a_43 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c747a087ce4a_43 a s e r = true ↔ a = true ∧ s = true ∧ e "收集" = some true ∧
    ∀ k ∈ criteria_c747a087ce4a_43, r "收集" k = some true := by
  simp [meets_c747a087ce4a_43, List.all_eq_true, and_assoc]
example : meets_c747a087ce4a_43 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c747a087ce4a_43 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c747a087ce4a_43 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c747a087ce4a_43 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c747a087ce4a_43 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第九条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_5f1c931419f0_9 : List String := ["法律依据"]
def meets_5f1c931419f0_9 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_5f1c931419f0_9.all fun key => reviews "实行" key == some true)
theorem rule_5f1c931419f0_9 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5f1c931419f0_9 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_5f1c931419f0_9, r "实行" k = some true := by
  simp [meets_5f1c931419f0_9, List.all_eq_true, and_assoc]
example : meets_5f1c931419f0_9 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5f1c931419f0_9 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5f1c931419f0_9 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_5f1c931419f0_9 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_5f1c931419f0_9 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十六条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_04091771d681_16 : List String := ["符合国家有关规定"]
def meets_04091771d681_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_04091771d681_16.all fun key => reviews "执行" key == some true)
theorem rule_04091771d681_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_04091771d681_16 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_04091771d681_16, r "执行" k = some true := by
  simp [meets_04091771d681_16, List.all_eq_true, and_assoc]
example : meets_04091771d681_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_04091771d681_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_04091771d681_16 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_04091771d681_16 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_04091771d681_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三十八条（节选）　依法向社会公开
地方分句中的行为和依据核对
-/
def criteria_04091771d681_38 : List String := ["法律依据", "面向社会"]
def meets_04091771d681_38 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_04091771d681_38.all fun key => reviews "公开" key == some true)
theorem rule_04091771d681_38 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_04091771d681_38 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_04091771d681_38, r "公开" k = some true := by
  simp [meets_04091771d681_38, List.all_eq_true, and_assoc]
example : meets_04091771d681_38 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_04091771d681_38 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_04091771d681_38 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_04091771d681_38 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_04091771d681_38 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十五条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_07bdbb0617bb_15 : List String := ["面向社会"]
def meets_07bdbb0617bb_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_07bdbb0617bb_15.all fun key => reviews "公布" key == some true)
theorem rule_07bdbb0617bb_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_07bdbb0617bb_15 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_07bdbb0617bb_15, r "公布" k = some true := by
  simp [meets_07bdbb0617bb_15, List.all_eq_true, and_assoc]
example : meets_07bdbb0617bb_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_07bdbb0617bb_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_07bdbb0617bb_15 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_07bdbb0617bb_15 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_07bdbb0617bb_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
