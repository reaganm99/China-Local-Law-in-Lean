import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十一条（节选）　及时汇总
地方程序中的时间与方式要求
-/
def criteria_db50c4654fe3_51 : List String := ["及时"]
def meets_db50c4654fe3_51 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "汇总" == some true &&
    (criteria_db50c4654fe3_51.all fun key => reviews "汇总" key == some true)
theorem rule_db50c4654fe3_51 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_db50c4654fe3_51 a s e r = true ↔ a = true ∧ s = true ∧ e "汇总" = some true ∧
    ∀ k ∈ criteria_db50c4654fe3_51, r "汇总" k = some true := by
  simp [meets_db50c4654fe3_51, List.all_eq_true, and_assoc]
example : meets_db50c4654fe3_51 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_db50c4654fe3_51 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_db50c4654fe3_51 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_db50c4654fe3_51 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_db50c4654fe3_51 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十二条（节选）　定期发布
地方程序中的时间与方式要求
-/
def criteria_11d468cecb90_42 : List String := ["定期"]
def meets_11d468cecb90_42 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_11d468cecb90_42.all fun key => reviews "发布" key == some true)
theorem rule_11d468cecb90_42 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_11d468cecb90_42 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_11d468cecb90_42, r "发布" k = some true := by
  simp [meets_11d468cecb90_42, List.all_eq_true, and_assoc]
example : meets_11d468cecb90_42 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_11d468cecb90_42 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_11d468cecb90_42 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_11d468cecb90_42 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_11d468cecb90_42 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第二十九条（节选）　及时协调
地方程序中的时间与方式要求
-/
def criteria_a76a38920ba6_29 : List String := ["及时"]
def meets_a76a38920ba6_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协调" == some true &&
    (criteria_a76a38920ba6_29.all fun key => reviews "协调" key == some true)
theorem rule_a76a38920ba6_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a76a38920ba6_29 a s e r = true ↔ a = true ∧ s = true ∧ e "协调" = some true ∧
    ∀ k ∈ criteria_a76a38920ba6_29, r "协调" k = some true := by
  simp [meets_a76a38920ba6_29, List.all_eq_true, and_assoc]
example : meets_a76a38920ba6_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a76a38920ba6_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a76a38920ba6_29 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_a76a38920ba6_29 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_a76a38920ba6_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十九条（节选）　及时办理
地方程序中的时间与方式要求
-/
def criteria_540e00300e52_49 : List String := ["及时"]
def meets_540e00300e52_49 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "办理" == some true &&
    (criteria_540e00300e52_49.all fun key => reviews "办理" key == some true)
theorem rule_540e00300e52_49 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_540e00300e52_49 a s e r = true ↔ a = true ∧ s = true ∧ e "办理" = some true ∧
    ∀ k ∈ criteria_540e00300e52_49, r "办理" k = some true := by
  simp [meets_540e00300e52_49, List.all_eq_true, and_assoc]
example : meets_540e00300e52_49 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_540e00300e52_49 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_540e00300e52_49 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_540e00300e52_49 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_540e00300e52_49 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十八条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_423c1931157d_28 : List String := ["定期"]
def meets_423c1931157d_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_423c1931157d_28.all fun key => reviews "开展" key == some true)
theorem rule_423c1931157d_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_423c1931157d_28 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_423c1931157d_28, r "开展" k = some true := by
  simp [meets_423c1931157d_28, List.all_eq_true, and_assoc]
example : meets_423c1931157d_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_423c1931157d_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_423c1931157d_28 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_423c1931157d_28 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_423c1931157d_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第三十七条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_f2ca92bce3e8_37 : List String := ["符合国家有关规定"]
def meets_f2ca92bce3e8_37 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_f2ca92bce3e8_37.all fun key => reviews "执行" key == some true)
theorem rule_f2ca92bce3e8_37 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f2ca92bce3e8_37 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_f2ca92bce3e8_37, r "执行" k = some true := by
  simp [meets_f2ca92bce3e8_37, List.all_eq_true, and_assoc]
example : meets_f2ca92bce3e8_37 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f2ca92bce3e8_37 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f2ca92bce3e8_37 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_f2ca92bce3e8_37 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_f2ca92bce3e8_37 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第二十八条（节选）　免费提供
地方程序中的时间与方式要求
-/
def criteria_bf2be12d91e4_28 : List String := ["不收费"]
def meets_bf2be12d91e4_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_bf2be12d91e4_28.all fun key => reviews "提供" key == some true)
theorem rule_bf2be12d91e4_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bf2be12d91e4_28 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_bf2be12d91e4_28, r "提供" k = some true := by
  simp [meets_bf2be12d91e4_28, List.all_eq_true, and_assoc]
example : meets_bf2be12d91e4_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bf2be12d91e4_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bf2be12d91e4_28 true true (fun _ => some true) (fun _ k => some (k != "不收费")) = false := by decide
example : meets_bf2be12d91e4_28 true true (fun _ => some true) (fun _ k => if k == "不收费" then none else some true) = false := by decide
example : meets_bf2be12d91e4_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_c7cd60342733_14 : List String := ["面向社会"]
def meets_c7cd60342733_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_c7cd60342733_14.all fun key => reviews "公布" key == some true)
theorem rule_c7cd60342733_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c7cd60342733_14 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_c7cd60342733_14, r "公布" k = some true := by
  simp [meets_c7cd60342733_14, List.all_eq_true, and_assoc]
example : meets_c7cd60342733_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c7cd60342733_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c7cd60342733_14 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_c7cd60342733_14 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_c7cd60342733_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十二条（节选）　向社会提供
地方程序中的时间与方式要求
-/
def criteria_450c84cac489_22 : List String := ["面向社会"]
def meets_450c84cac489_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_450c84cac489_22.all fun key => reviews "提供" key == some true)
theorem rule_450c84cac489_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_450c84cac489_22 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_450c84cac489_22, r "提供" k = some true := by
  simp [meets_450c84cac489_22, List.all_eq_true, and_assoc]
example : meets_450c84cac489_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_450c84cac489_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_450c84cac489_22 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_450c84cac489_22 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_450c84cac489_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
