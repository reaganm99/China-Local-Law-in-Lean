import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_00c214b84e8b_20 : List String := ["面向社会"]
def meets_00c214b84e8b_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_00c214b84e8b_20.all fun key => reviews "公布" key == some true)
theorem rule_00c214b84e8b_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_00c214b84e8b_20 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_00c214b84e8b_20, r "公布" k = some true := by
  simp [meets_00c214b84e8b_20, List.all_eq_true, and_assoc]
example : meets_00c214b84e8b_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_00c214b84e8b_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_00c214b84e8b_20 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_00c214b84e8b_20 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_00c214b84e8b_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第二十一条（节选）　向社会发布
地方程序中的时间与方式要求
-/
def criteria_5e3c62c7c5ba_21 : List String := ["面向社会"]
def meets_5e3c62c7c5ba_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_5e3c62c7c5ba_21.all fun key => reviews "发布" key == some true)
theorem rule_5e3c62c7c5ba_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5e3c62c7c5ba_21 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_5e3c62c7c5ba_21, r "发布" k = some true := by
  simp [meets_5e3c62c7c5ba_21, List.all_eq_true, and_assoc]
example : meets_5e3c62c7c5ba_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5e3c62c7c5ba_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5e3c62c7c5ba_21 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_5e3c62c7c5ba_21 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_5e3c62c7c5ba_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十二条（节选）　依法及时公布
地方分句中的行为和依据核对
-/
def criteria_5c36008aaeb7_12 : List String := ["法律依据", "及时"]
def meets_5c36008aaeb7_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_5c36008aaeb7_12.all fun key => reviews "公布" key == some true)
theorem rule_5c36008aaeb7_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5c36008aaeb7_12 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_5c36008aaeb7_12, r "公布" k = some true := by
  simp [meets_5c36008aaeb7_12, List.all_eq_true, and_assoc]
example : meets_5c36008aaeb7_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5c36008aaeb7_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5c36008aaeb7_12 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_5c36008aaeb7_12 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_5c36008aaeb7_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十九条（节选）　及时依法调查
地方分句中的行为和依据核对
-/
def criteria_d3fa09ece13e_19 : List String := ["法律依据", "及时"]
def meets_d3fa09ece13e_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "调查" == some true &&
    (criteria_d3fa09ece13e_19.all fun key => reviews "调查" key == some true)
theorem rule_d3fa09ece13e_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d3fa09ece13e_19 a s e r = true ↔ a = true ∧ s = true ∧ e "调查" = some true ∧
    ∀ k ∈ criteria_d3fa09ece13e_19, r "调查" k = some true := by
  simp [meets_d3fa09ece13e_19, List.all_eq_true, and_assoc]
example : meets_d3fa09ece13e_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d3fa09ece13e_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d3fa09ece13e_19 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_d3fa09ece13e_19 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_d3fa09ece13e_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四十六条（节选）　书面通知
地方程序中的时间与方式要求
-/
def criteria_21f3867fc71d_46 : List String := ["书面形式"]
def meets_21f3867fc71d_46 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通知" == some true &&
    (criteria_21f3867fc71d_46.all fun key => reviews "通知" key == some true)
theorem rule_21f3867fc71d_46 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_21f3867fc71d_46 a s e r = true ↔ a = true ∧ s = true ∧ e "通知" = some true ∧
    ∀ k ∈ criteria_21f3867fc71d_46, r "通知" k = some true := by
  simp [meets_21f3867fc71d_46, List.all_eq_true, and_assoc]
example : meets_21f3867fc71d_46 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_21f3867fc71d_46 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_21f3867fc71d_46 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_21f3867fc71d_46 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_21f3867fc71d_46 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十三条（节选）　向社会提供
地方程序中的时间与方式要求
-/
def criteria_43e4e6395104_13 : List String := ["面向社会"]
def meets_43e4e6395104_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_43e4e6395104_13.all fun key => reviews "提供" key == some true)
theorem rule_43e4e6395104_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_43e4e6395104_13 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_43e4e6395104_13, r "提供" k = some true := by
  simp [meets_43e4e6395104_13, List.all_eq_true, and_assoc]
example : meets_43e4e6395104_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_43e4e6395104_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_43e4e6395104_13 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_43e4e6395104_13 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_43e4e6395104_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十六条（节选）　向社会公开
地方程序中的时间与方式要求
-/
def criteria_76ddd516d4d6_26 : List String := ["面向社会"]
def meets_76ddd516d4d6_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_76ddd516d4d6_26.all fun key => reviews "公开" key == some true)
theorem rule_76ddd516d4d6_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_76ddd516d4d6_26 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_76ddd516d4d6_26, r "公开" k = some true := by
  simp [meets_76ddd516d4d6_26, List.all_eq_true, and_assoc]
example : meets_76ddd516d4d6_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_76ddd516d4d6_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_76ddd516d4d6_26 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_76ddd516d4d6_26 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_76ddd516d4d6_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第六十条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_a0207cd7bf41_60 : List String := ["符合国家有关规定"]
def meets_a0207cd7bf41_60 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_a0207cd7bf41_60.all fun key => reviews "执行" key == some true)
theorem rule_a0207cd7bf41_60 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a0207cd7bf41_60 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_a0207cd7bf41_60, r "执行" k = some true := by
  simp [meets_a0207cd7bf41_60, List.all_eq_true, and_assoc]
example : meets_a0207cd7bf41_60 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a0207cd7bf41_60 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a0207cd7bf41_60 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_a0207cd7bf41_60 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_a0207cd7bf41_60 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
