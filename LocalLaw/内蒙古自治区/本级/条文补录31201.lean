import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十二条（节选）　及时评估
地方程序中的时间与方式要求
-/
def criteria_f312c8f03281_22 : List String := ["及时"]
def meets_f312c8f03281_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "评估" == some true &&
    (criteria_f312c8f03281_22.all fun key => reviews "评估" key == some true)
theorem rule_f312c8f03281_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f312c8f03281_22 a s e r = true ↔ a = true ∧ s = true ∧ e "评估" = some true ∧
    ∀ k ∈ criteria_f312c8f03281_22, r "评估" k = some true := by
  simp [meets_f312c8f03281_22, List.all_eq_true, and_assoc]
example : meets_f312c8f03281_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f312c8f03281_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f312c8f03281_22 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_f312c8f03281_22 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_f312c8f03281_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第十九条（节选）　免费提供
地方程序中的时间与方式要求
-/
def criteria_2f69495977ac_19 : List String := ["不收费"]
def meets_2f69495977ac_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_2f69495977ac_19.all fun key => reviews "提供" key == some true)
theorem rule_2f69495977ac_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2f69495977ac_19 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_2f69495977ac_19, r "提供" k = some true := by
  simp [meets_2f69495977ac_19, List.all_eq_true, and_assoc]
example : meets_2f69495977ac_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2f69495977ac_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2f69495977ac_19 true true (fun _ => some true) (fun _ k => some (k != "不收费")) = false := by decide
example : meets_2f69495977ac_19 true true (fun _ => some true) (fun _ k => if k == "不收费" then none else some true) = false := by decide
example : meets_2f69495977ac_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第八条（节选）　定期公布
地方程序中的时间与方式要求
-/
def criteria_740fc5c5dd7d_8 : List String := ["定期"]
def meets_740fc5c5dd7d_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_740fc5c5dd7d_8.all fun key => reviews "公布" key == some true)
theorem rule_740fc5c5dd7d_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_740fc5c5dd7d_8 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_740fc5c5dd7d_8, r "公布" k = some true := by
  simp [meets_740fc5c5dd7d_8, List.all_eq_true, and_assoc]
example : meets_740fc5c5dd7d_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_740fc5c5dd7d_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_740fc5c5dd7d_8 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_740fc5c5dd7d_8 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_740fc5c5dd7d_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
