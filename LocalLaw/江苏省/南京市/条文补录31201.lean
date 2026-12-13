import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第八条（节选）　无偿取得
地方程序中的时间与方式要求
-/
def criteria_7d869faea8dd_8 : List String := ["无偿"]
def meets_7d869faea8dd_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "取得" == some true &&
    (criteria_7d869faea8dd_8.all fun key => reviews "取得" key == some true)
theorem rule_7d869faea8dd_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7d869faea8dd_8 a s e r = true ↔ a = true ∧ s = true ∧ e "取得" = some true ∧
    ∀ k ∈ criteria_7d869faea8dd_8, r "取得" k = some true := by
  simp [meets_7d869faea8dd_8, List.all_eq_true, and_assoc]
example : meets_7d869faea8dd_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7d869faea8dd_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7d869faea8dd_8 true true (fun _ => some true) (fun _ k => some (k != "无偿")) = false := by decide
example : meets_7d869faea8dd_8 true true (fun _ => some true) (fun _ k => if k == "无偿" then none else some true) = false := by decide
example : meets_7d869faea8dd_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十四条（节选）　依法收集
地方分句中的行为和依据核对
-/
def criteria_ef787242ea2c_24 : List String := ["法律依据"]
def meets_ef787242ea2c_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "收集" == some true &&
    (criteria_ef787242ea2c_24.all fun key => reviews "收集" key == some true)
theorem rule_ef787242ea2c_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ef787242ea2c_24 a s e r = true ↔ a = true ∧ s = true ∧ e "收集" = some true ∧
    ∀ k ∈ criteria_ef787242ea2c_24, r "收集" k = some true := by
  simp [meets_ef787242ea2c_24, List.all_eq_true, and_assoc]
example : meets_ef787242ea2c_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ef787242ea2c_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ef787242ea2c_24 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_ef787242ea2c_24 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_ef787242ea2c_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十三条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_917950f65257_13 : List String := ["定期"]
def meets_917950f65257_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_917950f65257_13.all fun key => reviews "开展" key == some true)
theorem rule_917950f65257_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_917950f65257_13 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_917950f65257_13, r "开展" k = some true := by
  simp [meets_917950f65257_13, List.all_eq_true, and_assoc]
example : meets_917950f65257_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_917950f65257_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_917950f65257_13 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_917950f65257_13 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_917950f65257_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
