import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第七条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_b7c3d480147a_7 : List String := ["面向社会"]
def meets_b7c3d480147a_7 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_b7c3d480147a_7.all fun key => reviews "公布" key == some true)
theorem rule_b7c3d480147a_7 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b7c3d480147a_7 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_b7c3d480147a_7, r "公布" k = some true := by
  simp [meets_b7c3d480147a_7, List.all_eq_true, and_assoc]
example : meets_b7c3d480147a_7 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b7c3d480147a_7 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b7c3d480147a_7 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_b7c3d480147a_7 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_b7c3d480147a_7 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_942944ab0fa6_20 : List String := ["面向社会"]
def meets_942944ab0fa6_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_942944ab0fa6_20.all fun key => reviews "公布" key == some true)
theorem rule_942944ab0fa6_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_942944ab0fa6_20 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_942944ab0fa6_20, r "公布" k = some true := by
  simp [meets_942944ab0fa6_20, List.all_eq_true, and_assoc]
example : meets_942944ab0fa6_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_942944ab0fa6_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_942944ab0fa6_20 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_942944ab0fa6_20 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_942944ab0fa6_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十条（节选）　依法查处
地方分句中的行为和依据核对
-/
def criteria_80f33d97f99c_30 : List String := ["法律依据"]
def meets_80f33d97f99c_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "查处" == some true &&
    (criteria_80f33d97f99c_30.all fun key => reviews "查处" key == some true)
theorem rule_80f33d97f99c_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_80f33d97f99c_30 a s e r = true ↔ a = true ∧ s = true ∧ e "查处" = some true ∧
    ∀ k ∈ criteria_80f33d97f99c_30, r "查处" k = some true := by
  simp [meets_80f33d97f99c_30, List.all_eq_true, and_assoc]
example : meets_80f33d97f99c_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_80f33d97f99c_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_80f33d97f99c_30 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_80f33d97f99c_30 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_80f33d97f99c_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十五条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_c480ad08e44b_15 : List String := ["及时"]
def meets_c480ad08e44b_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_c480ad08e44b_15.all fun key => reviews "报告" key == some true)
theorem rule_c480ad08e44b_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c480ad08e44b_15 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_c480ad08e44b_15, r "报告" k = some true := by
  simp [meets_c480ad08e44b_15, List.all_eq_true, and_assoc]
example : meets_c480ad08e44b_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c480ad08e44b_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c480ad08e44b_15 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c480ad08e44b_15 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c480ad08e44b_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十四条（节选）　无偿提供
地方程序中的时间与方式要求
-/
def criteria_c351da1cef2c_14 : List String := ["无偿"]
def meets_c351da1cef2c_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_c351da1cef2c_14.all fun key => reviews "提供" key == some true)
theorem rule_c351da1cef2c_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c351da1cef2c_14 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_c351da1cef2c_14, r "提供" k = some true := by
  simp [meets_c351da1cef2c_14, List.all_eq_true, and_assoc]
example : meets_c351da1cef2c_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c351da1cef2c_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c351da1cef2c_14 true true (fun _ => some true) (fun _ k => some (k != "无偿")) = false := by decide
example : meets_c351da1cef2c_14 true true (fun _ => some true) (fun _ k => if k == "无偿" then none else some true) = false := by decide
example : meets_c351da1cef2c_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十一条（节选）　及时组织
地方程序中的时间与方式要求
-/
def criteria_c351da1cef2c_31 : List String := ["及时"]
def meets_c351da1cef2c_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_c351da1cef2c_31.all fun key => reviews "组织" key == some true)
theorem rule_c351da1cef2c_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c351da1cef2c_31 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_c351da1cef2c_31, r "组织" k = some true := by
  simp [meets_c351da1cef2c_31, List.all_eq_true, and_assoc]
example : meets_c351da1cef2c_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c351da1cef2c_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c351da1cef2c_31 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c351da1cef2c_31 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c351da1cef2c_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
