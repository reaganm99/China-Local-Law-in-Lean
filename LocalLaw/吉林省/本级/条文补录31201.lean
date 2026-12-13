import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十二条（节选）　及时答复
地方程序中的时间与方式要求
-/
def criteria_3f7a809d3a08_22 : List String := ["及时"]
def meets_3f7a809d3a08_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "答复" == some true &&
    (criteria_3f7a809d3a08_22.all fun key => reviews "答复" key == some true)
theorem rule_3f7a809d3a08_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3f7a809d3a08_22 a s e r = true ↔ a = true ∧ s = true ∧ e "答复" = some true ∧
    ∀ k ∈ criteria_3f7a809d3a08_22, r "答复" k = some true := by
  simp [meets_3f7a809d3a08_22, List.all_eq_true, and_assoc]
example : meets_3f7a809d3a08_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3f7a809d3a08_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3f7a809d3a08_22 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_3f7a809d3a08_22 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_3f7a809d3a08_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第四条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_94d34cf9a1e6_4 : List String := ["法律依据"]
def meets_94d34cf9a1e6_4 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_94d34cf9a1e6_4.all fun key => reviews "执行" key == some true)
theorem rule_94d34cf9a1e6_4 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_94d34cf9a1e6_4 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_94d34cf9a1e6_4, r "执行" k = some true := by
  simp [meets_94d34cf9a1e6_4, List.all_eq_true, and_assoc]
example : meets_94d34cf9a1e6_4 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_94d34cf9a1e6_4 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_94d34cf9a1e6_4 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_94d34cf9a1e6_4 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_94d34cf9a1e6_4 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四十八条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_2d8205710ad5_48 : List String := ["法律依据"]
def meets_2d8205710ad5_48 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_2d8205710ad5_48.all fun key => reviews "执行" key == some true)
theorem rule_2d8205710ad5_48 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2d8205710ad5_48 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_2d8205710ad5_48, r "执行" k = some true := by
  simp [meets_2d8205710ad5_48, List.all_eq_true, and_assoc]
example : meets_2d8205710ad5_48 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2d8205710ad5_48 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2d8205710ad5_48 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_2d8205710ad5_48 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_2d8205710ad5_48 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十一条（节选）　按照有关规定处理
地方分句中的行为和依据核对
-/
def criteria_788e56ce49a4_41 : List String := ["符合指定规定"]
def meets_788e56ce49a4_41 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_788e56ce49a4_41.all fun key => reviews "处理" key == some true)
theorem rule_788e56ce49a4_41 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_788e56ce49a4_41 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_788e56ce49a4_41, r "处理" k = some true := by
  simp [meets_788e56ce49a4_41, List.all_eq_true, and_assoc]
example : meets_788e56ce49a4_41 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_788e56ce49a4_41 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_788e56ce49a4_41 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_788e56ce49a4_41 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_788e56ce49a4_41 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十六条（节选）　及时向社会公布
地方程序中的时间与方式要求
-/
def criteria_49e360636412_26 : List String := ["及时", "面向社会"]
def meets_49e360636412_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_49e360636412_26.all fun key => reviews "公布" key == some true)
theorem rule_49e360636412_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_49e360636412_26 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_49e360636412_26, r "公布" k = some true := by
  simp [meets_49e360636412_26, List.all_eq_true, and_assoc]
example : meets_49e360636412_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_49e360636412_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_49e360636412_26 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_49e360636412_26 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_49e360636412_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十二条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_d70b7ebaa6e2_12 : List String := ["符合国家有关规定"]
def meets_d70b7ebaa6e2_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_d70b7ebaa6e2_12.all fun key => reviews "执行" key == some true)
theorem rule_d70b7ebaa6e2_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d70b7ebaa6e2_12 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_d70b7ebaa6e2_12, r "执行" k = some true := by
  simp [meets_d70b7ebaa6e2_12, List.all_eq_true, and_assoc]
example : meets_d70b7ebaa6e2_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d70b7ebaa6e2_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d70b7ebaa6e2_12 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_d70b7ebaa6e2_12 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_d70b7ebaa6e2_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十条（节选）　依法发布
地方分句中的行为和依据核对
-/
def criteria_48e77c1b2f4f_40 : List String := ["法律依据"]
def meets_48e77c1b2f4f_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_48e77c1b2f4f_40.all fun key => reviews "发布" key == some true)
theorem rule_48e77c1b2f4f_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_48e77c1b2f4f_40 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_48e77c1b2f4f_40, r "发布" k = some true := by
  simp [meets_48e77c1b2f4f_40, List.all_eq_true, and_assoc]
example : meets_48e77c1b2f4f_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_48e77c1b2f4f_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_48e77c1b2f4f_40 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_48e77c1b2f4f_40 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_48e77c1b2f4f_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十一条（节选）　定期报告
地方程序中的时间与方式要求
-/
def criteria_480a04fad682_21 : List String := ["定期"]
def meets_480a04fad682_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_480a04fad682_21.all fun key => reviews "报告" key == some true)
theorem rule_480a04fad682_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_480a04fad682_21 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_480a04fad682_21, r "报告" k = some true := by
  simp [meets_480a04fad682_21, List.all_eq_true, and_assoc]
example : meets_480a04fad682_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_480a04fad682_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_480a04fad682_21 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_480a04fad682_21 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_480a04fad682_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十四条（节选）　依法决定
地方分句中的行为和依据核对
-/
def criteria_002ece5ef011_34 : List String := ["法律依据"]
def meets_002ece5ef011_34 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "决定" == some true &&
    (criteria_002ece5ef011_34.all fun key => reviews "决定" key == some true)
theorem rule_002ece5ef011_34 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_002ece5ef011_34 a s e r = true ↔ a = true ∧ s = true ∧ e "决定" = some true ∧
    ∀ k ∈ criteria_002ece5ef011_34, r "决定" k = some true := by
  simp [meets_002ece5ef011_34, List.all_eq_true, and_assoc]
example : meets_002ece5ef011_34 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_002ece5ef011_34 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_002ece5ef011_34 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_002ece5ef011_34 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_002ece5ef011_34 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
