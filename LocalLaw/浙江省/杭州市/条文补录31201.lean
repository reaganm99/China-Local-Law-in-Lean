import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三十六条（节选）　如实报告
地方程序中的时间与方式要求
-/
def criteria_817154cf3755_36 : List String := ["真实"]
def meets_817154cf3755_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_817154cf3755_36.all fun key => reviews "报告" key == some true)
theorem rule_817154cf3755_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_817154cf3755_36 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_817154cf3755_36, r "报告" k = some true := by
  simp [meets_817154cf3755_36, List.all_eq_true, and_assoc]
example : meets_817154cf3755_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_817154cf3755_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_817154cf3755_36 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_817154cf3755_36 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_817154cf3755_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十四条（节选）　及时处理
地方程序中的时间与方式要求
-/
def criteria_c8036594617d_44 : List String := ["及时"]
def meets_c8036594617d_44 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_c8036594617d_44.all fun key => reviews "处理" key == some true)
theorem rule_c8036594617d_44 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c8036594617d_44 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_c8036594617d_44, r "处理" k = some true := by
  simp [meets_c8036594617d_44, List.all_eq_true, and_assoc]
example : meets_c8036594617d_44 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c8036594617d_44 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c8036594617d_44 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c8036594617d_44 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c8036594617d_44 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
