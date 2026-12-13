import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十九条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_42f4603e0bfc_19 : List String := ["符合国家有关规定"]
def meets_42f4603e0bfc_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_42f4603e0bfc_19.all fun key => reviews "执行" key == some true)
theorem rule_42f4603e0bfc_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_42f4603e0bfc_19 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_42f4603e0bfc_19, r "执行" k = some true := by
  simp [meets_42f4603e0bfc_19, List.all_eq_true, and_assoc]
example : meets_42f4603e0bfc_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_42f4603e0bfc_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_42f4603e0bfc_19 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_42f4603e0bfc_19 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_42f4603e0bfc_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十二条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_fb8c9920aa3f_22 : List String := ["面向社会"]
def meets_fb8c9920aa3f_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_fb8c9920aa3f_22.all fun key => reviews "公布" key == some true)
theorem rule_fb8c9920aa3f_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_fb8c9920aa3f_22 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_fb8c9920aa3f_22, r "公布" k = some true := by
  simp [meets_fb8c9920aa3f_22, List.all_eq_true, and_assoc]
example : meets_fb8c9920aa3f_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_fb8c9920aa3f_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_fb8c9920aa3f_22 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_fb8c9920aa3f_22 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_fb8c9920aa3f_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十一条（节选）　按照有关规定办理
地方分句中的行为和依据核对
-/
def criteria_f748abf5ed92_21 : List String := ["符合指定规定"]
def meets_f748abf5ed92_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "办理" == some true &&
    (criteria_f748abf5ed92_21.all fun key => reviews "办理" key == some true)
theorem rule_f748abf5ed92_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f748abf5ed92_21 a s e r = true ↔ a = true ∧ s = true ∧ e "办理" = some true ∧
    ∀ k ∈ criteria_f748abf5ed92_21, r "办理" k = some true := by
  simp [meets_f748abf5ed92_21, List.all_eq_true, and_assoc]
example : meets_f748abf5ed92_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f748abf5ed92_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f748abf5ed92_21 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_f748abf5ed92_21 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_f748abf5ed92_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十九条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_b74b4ce88ee8_19 : List String := ["法律依据"]
def meets_b74b4ce88ee8_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_b74b4ce88ee8_19.all fun key => reviews "申请" key == some true)
theorem rule_b74b4ce88ee8_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b74b4ce88ee8_19 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_b74b4ce88ee8_19, r "申请" k = some true := by
  simp [meets_b74b4ce88ee8_19, List.all_eq_true, and_assoc]
example : meets_b74b4ce88ee8_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b74b4ce88ee8_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b74b4ce88ee8_19 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_b74b4ce88ee8_19 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_b74b4ce88ee8_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
