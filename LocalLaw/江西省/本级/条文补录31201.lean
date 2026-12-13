import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十八条（节选）　及时受理
地方程序中的时间与方式要求
-/
def criteria_d0bce740ef96_28 : List String := ["及时"]
def meets_d0bce740ef96_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "受理" == some true &&
    (criteria_d0bce740ef96_28.all fun key => reviews "受理" key == some true)
theorem rule_d0bce740ef96_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d0bce740ef96_28 a s e r = true ↔ a = true ∧ s = true ∧ e "受理" = some true ∧
    ∀ k ∈ criteria_d0bce740ef96_28, r "受理" k = some true := by
  simp [meets_d0bce740ef96_28, List.all_eq_true, and_assoc]
example : meets_d0bce740ef96_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d0bce740ef96_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d0bce740ef96_28 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_d0bce740ef96_28 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_d0bce740ef96_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十五条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_57b3eac4a48f_25 : List String := ["立即"]
def meets_57b3eac4a48f_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_57b3eac4a48f_25.all fun key => reviews "报告" key == some true)
theorem rule_57b3eac4a48f_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_57b3eac4a48f_25 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_57b3eac4a48f_25, r "报告" k = some true := by
  simp [meets_57b3eac4a48f_25, List.all_eq_true, and_assoc]
example : meets_57b3eac4a48f_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_57b3eac4a48f_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_57b3eac4a48f_25 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_57b3eac4a48f_25 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_57b3eac4a48f_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十五条（节选）　主动参与
地方程序中的时间与方式要求
-/
def criteria_980be898e706_35 : List String := ["主动"]
def meets_980be898e706_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "参与" == some true &&
    (criteria_980be898e706_35.all fun key => reviews "参与" key == some true)
theorem rule_980be898e706_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_980be898e706_35 a s e r = true ↔ a = true ∧ s = true ∧ e "参与" = some true ∧
    ∀ k ∈ criteria_980be898e706_35, r "参与" k = some true := by
  simp [meets_980be898e706_35, List.all_eq_true, and_assoc]
example : meets_980be898e706_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_980be898e706_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_980be898e706_35 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_980be898e706_35 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_980be898e706_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十一条（节选）　依法向社会公开
地方分句中的行为和依据核对
-/
def criteria_4cf6228e3d8f_21 : List String := ["法律依据", "面向社会"]
def meets_4cf6228e3d8f_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_4cf6228e3d8f_21.all fun key => reviews "公开" key == some true)
theorem rule_4cf6228e3d8f_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4cf6228e3d8f_21 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_4cf6228e3d8f_21, r "公开" k = some true := by
  simp [meets_4cf6228e3d8f_21, List.all_eq_true, and_assoc]
example : meets_4cf6228e3d8f_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4cf6228e3d8f_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4cf6228e3d8f_21 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_4cf6228e3d8f_21 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_4cf6228e3d8f_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十三条（节选）　如实告知
地方程序中的时间与方式要求
-/
def criteria_4cf6228e3d8f_23 : List String := ["真实"]
def meets_4cf6228e3d8f_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_4cf6228e3d8f_23.all fun key => reviews "告知" key == some true)
theorem rule_4cf6228e3d8f_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4cf6228e3d8f_23 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_4cf6228e3d8f_23, r "告知" k = some true := by
  simp [meets_4cf6228e3d8f_23, List.all_eq_true, and_assoc]
example : meets_4cf6228e3d8f_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4cf6228e3d8f_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4cf6228e3d8f_23 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_4cf6228e3d8f_23 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_4cf6228e3d8f_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十九条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_e12f1ac97a7b_29 : List String := ["在相应事项之前"]
def meets_e12f1ac97a7b_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_e12f1ac97a7b_29.all fun key => reviews "告知" key == some true)
theorem rule_e12f1ac97a7b_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e12f1ac97a7b_29 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_e12f1ac97a7b_29, r "告知" k = some true := by
  simp [meets_e12f1ac97a7b_29, List.all_eq_true, and_assoc]
example : meets_e12f1ac97a7b_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e12f1ac97a7b_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e12f1ac97a7b_29 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_e12f1ac97a7b_29 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_e12f1ac97a7b_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第四十七条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_e12f1ac97a7b_47 : List String := ["及时"]
def meets_e12f1ac97a7b_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_e12f1ac97a7b_47.all fun key => reviews "报告" key == some true)
theorem rule_e12f1ac97a7b_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e12f1ac97a7b_47 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_e12f1ac97a7b_47, r "报告" k = some true := by
  simp [meets_e12f1ac97a7b_47, List.all_eq_true, and_assoc]
example : meets_e12f1ac97a7b_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e12f1ac97a7b_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e12f1ac97a7b_47 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_e12f1ac97a7b_47 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_e12f1ac97a7b_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
