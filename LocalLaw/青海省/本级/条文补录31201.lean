import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十八条（节选）　依法公开
地方分句中的行为和依据核对
-/
def criteria_5798ff94b3e4_18 : List String := ["法律依据"]
def meets_5798ff94b3e4_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_5798ff94b3e4_18.all fun key => reviews "公开" key == some true)
theorem rule_5798ff94b3e4_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5798ff94b3e4_18 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_5798ff94b3e4_18, r "公开" k = some true := by
  simp [meets_5798ff94b3e4_18, List.all_eq_true, and_assoc]
example : meets_5798ff94b3e4_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5798ff94b3e4_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5798ff94b3e4_18 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_5798ff94b3e4_18 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_5798ff94b3e4_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十四条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_00325e101a4f_24 : List String := ["及时"]
def meets_00325e101a4f_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_00325e101a4f_24.all fun key => reviews "通报" key == some true)
theorem rule_00325e101a4f_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_00325e101a4f_24 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_00325e101a4f_24, r "通报" k = some true := by
  simp [meets_00325e101a4f_24, List.all_eq_true, and_assoc]
example : meets_00325e101a4f_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_00325e101a4f_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_00325e101a4f_24 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_00325e101a4f_24 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_00325e101a4f_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十一条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_6fb228e6e27c_11 : List String := ["面向社会"]
def meets_6fb228e6e27c_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_6fb228e6e27c_11.all fun key => reviews "公布" key == some true)
theorem rule_6fb228e6e27c_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6fb228e6e27c_11 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_6fb228e6e27c_11, r "公布" k = some true := by
  simp [meets_6fb228e6e27c_11, List.all_eq_true, and_assoc]
example : meets_6fb228e6e27c_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6fb228e6e27c_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6fb228e6e27c_11 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_6fb228e6e27c_11 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_6fb228e6e27c_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十四条（节选）　向社会公开
地方程序中的时间与方式要求
-/
def criteria_cb302f924219_14 : List String := ["面向社会"]
def meets_cb302f924219_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_cb302f924219_14.all fun key => reviews "公开" key == some true)
theorem rule_cb302f924219_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cb302f924219_14 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_cb302f924219_14, r "公开" k = some true := by
  simp [meets_cb302f924219_14, List.all_eq_true, and_assoc]
example : meets_cb302f924219_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cb302f924219_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cb302f924219_14 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_cb302f924219_14 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_cb302f924219_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十九条（节选）　如实提供
地方程序中的时间与方式要求
-/
def criteria_37664d9b87a1_19 : List String := ["真实"]
def meets_37664d9b87a1_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_37664d9b87a1_19.all fun key => reviews "提供" key == some true)
theorem rule_37664d9b87a1_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_37664d9b87a1_19 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_37664d9b87a1_19, r "提供" k = some true := by
  simp [meets_37664d9b87a1_19, List.all_eq_true, and_assoc]
example : meets_37664d9b87a1_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_37664d9b87a1_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_37664d9b87a1_19 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_37664d9b87a1_19 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_37664d9b87a1_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十九条（节选）　书面告知
地方程序中的时间与方式要求
-/
def criteria_53400582515a_19 : List String := ["书面形式"]
def meets_53400582515a_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_53400582515a_19.all fun key => reviews "告知" key == some true)
theorem rule_53400582515a_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_53400582515a_19 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_53400582515a_19, r "告知" k = some true := by
  simp [meets_53400582515a_19, List.all_eq_true, and_assoc]
example : meets_53400582515a_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_53400582515a_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_53400582515a_19 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_53400582515a_19 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_53400582515a_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
