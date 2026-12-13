import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十二条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_c3481f729050_12 : List String := ["立即"]
def meets_c3481f729050_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_c3481f729050_12.all fun key => reviews "报告" key == some true)
theorem rule_c3481f729050_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c3481f729050_12 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_c3481f729050_12, r "报告" k = some true := by
  simp [meets_c3481f729050_12, List.all_eq_true, and_assoc]
example : meets_c3481f729050_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c3481f729050_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c3481f729050_12 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_c3481f729050_12 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_c3481f729050_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十八条（节选）　向社会发布
地方程序中的时间与方式要求
-/
def criteria_ef06595ad1cd_18 : List String := ["面向社会"]
def meets_ef06595ad1cd_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_ef06595ad1cd_18.all fun key => reviews "发布" key == some true)
theorem rule_ef06595ad1cd_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ef06595ad1cd_18 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_ef06595ad1cd_18, r "发布" k = some true := by
  simp [meets_ef06595ad1cd_18, List.all_eq_true, and_assoc]
example : meets_ef06595ad1cd_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ef06595ad1cd_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ef06595ad1cd_18 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_ef06595ad1cd_18 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_ef06595ad1cd_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
