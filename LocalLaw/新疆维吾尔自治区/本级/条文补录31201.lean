import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十九条（节选）　分别编制
地方程序中的时间与方式要求
-/
def criteria_8f1bbb8eef54_19 : List String := ["分别办理"]
def meets_8f1bbb8eef54_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "编制" == some true &&
    (criteria_8f1bbb8eef54_19.all fun key => reviews "编制" key == some true)
theorem rule_8f1bbb8eef54_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8f1bbb8eef54_19 a s e r = true ↔ a = true ∧ s = true ∧ e "编制" = some true ∧
    ∀ k ∈ criteria_8f1bbb8eef54_19, r "编制" k = some true := by
  simp [meets_8f1bbb8eef54_19, List.all_eq_true, and_assoc]
example : meets_8f1bbb8eef54_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8f1bbb8eef54_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8f1bbb8eef54_19 true true (fun _ => some true) (fun _ k => some (k != "分别办理")) = false := by decide
example : meets_8f1bbb8eef54_19 true true (fun _ => some true) (fun _ k => if k == "分别办理" then none else some true) = false := by decide
example : meets_8f1bbb8eef54_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_0a61a79d654c_24 : List String := ["面向社会"]
def meets_0a61a79d654c_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_0a61a79d654c_24.all fun key => reviews "公布" key == some true)
theorem rule_0a61a79d654c_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0a61a79d654c_24 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_0a61a79d654c_24, r "公布" k = some true := by
  simp [meets_0a61a79d654c_24, List.all_eq_true, and_assoc]
example : meets_0a61a79d654c_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0a61a79d654c_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0a61a79d654c_24 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_0a61a79d654c_24 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_0a61a79d654c_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十条（节选）　及时告知
地方程序中的时间与方式要求
-/
def criteria_9e7a6b658a8c_20 : List String := ["及时"]
def meets_9e7a6b658a8c_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_9e7a6b658a8c_20.all fun key => reviews "告知" key == some true)
theorem rule_9e7a6b658a8c_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9e7a6b658a8c_20 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_9e7a6b658a8c_20, r "告知" k = some true := by
  simp [meets_9e7a6b658a8c_20, List.all_eq_true, and_assoc]
example : meets_9e7a6b658a8c_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9e7a6b658a8c_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9e7a6b658a8c_20 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_9e7a6b658a8c_20 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_9e7a6b658a8c_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十七条（节选）　及时汇总
地方程序中的时间与方式要求
-/
def criteria_379f0cf36cae_17 : List String := ["及时"]
def meets_379f0cf36cae_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "汇总" == some true &&
    (criteria_379f0cf36cae_17.all fun key => reviews "汇总" key == some true)
theorem rule_379f0cf36cae_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_379f0cf36cae_17 a s e r = true ↔ a = true ∧ s = true ∧ e "汇总" = some true ∧
    ∀ k ∈ criteria_379f0cf36cae_17, r "汇总" k = some true := by
  simp [meets_379f0cf36cae_17, List.all_eq_true, and_assoc]
example : meets_379f0cf36cae_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_379f0cf36cae_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_379f0cf36cae_17 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_379f0cf36cae_17 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_379f0cf36cae_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十八条（节选）　及时汇总
地方程序中的时间与方式要求
-/
def criteria_b10fe4d451d5_48 : List String := ["及时"]
def meets_b10fe4d451d5_48 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "汇总" == some true &&
    (criteria_b10fe4d451d5_48.all fun key => reviews "汇总" key == some true)
theorem rule_b10fe4d451d5_48 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b10fe4d451d5_48 a s e r = true ↔ a = true ∧ s = true ∧ e "汇总" = some true ∧
    ∀ k ∈ criteria_b10fe4d451d5_48, r "汇总" k = some true := by
  simp [meets_b10fe4d451d5_48, List.all_eq_true, and_assoc]
example : meets_b10fe4d451d5_48 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b10fe4d451d5_48 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b10fe4d451d5_48 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_b10fe4d451d5_48 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_b10fe4d451d5_48 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十二条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_f852ae56985f_22 : List String := ["及时"]
def meets_f852ae56985f_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_f852ae56985f_22.all fun key => reviews "报告" key == some true)
theorem rule_f852ae56985f_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f852ae56985f_22 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_f852ae56985f_22, r "报告" k = some true := by
  simp [meets_f852ae56985f_22, List.all_eq_true, and_assoc]
example : meets_f852ae56985f_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f852ae56985f_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f852ae56985f_22 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_f852ae56985f_22 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_f852ae56985f_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十六条（节选）　主动接受
地方程序中的时间与方式要求
-/
def criteria_63e1be03f22c_26 : List String := ["主动"]
def meets_63e1be03f22c_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "接受" == some true &&
    (criteria_63e1be03f22c_26.all fun key => reviews "接受" key == some true)
theorem rule_63e1be03f22c_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_63e1be03f22c_26 a s e r = true ↔ a = true ∧ s = true ∧ e "接受" = some true ∧
    ∀ k ∈ criteria_63e1be03f22c_26, r "接受" k = some true := by
  simp [meets_63e1be03f22c_26, List.all_eq_true, and_assoc]
example : meets_63e1be03f22c_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_63e1be03f22c_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_63e1be03f22c_26 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_63e1be03f22c_26 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_63e1be03f22c_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十三条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_4d2536d2ddb1_23 : List String := ["符合国家有关规定"]
def meets_4d2536d2ddb1_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_4d2536d2ddb1_23.all fun key => reviews "执行" key == some true)
theorem rule_4d2536d2ddb1_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4d2536d2ddb1_23 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_4d2536d2ddb1_23, r "执行" k = some true := by
  simp [meets_4d2536d2ddb1_23, List.all_eq_true, and_assoc]
example : meets_4d2536d2ddb1_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4d2536d2ddb1_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4d2536d2ddb1_23 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_4d2536d2ddb1_23 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_4d2536d2ddb1_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十六条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_a2e0db76f97d_26 : List String := ["法律依据"]
def meets_a2e0db76f97d_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_a2e0db76f97d_26.all fun key => reviews "申请" key == some true)
theorem rule_a2e0db76f97d_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a2e0db76f97d_26 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_a2e0db76f97d_26, r "申请" k = some true := by
  simp [meets_a2e0db76f97d_26, List.all_eq_true, and_assoc]
example : meets_a2e0db76f97d_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a2e0db76f97d_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a2e0db76f97d_26 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_a2e0db76f97d_26 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_a2e0db76f97d_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十八条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_2931ddd6b3a4_28 : List String := ["法律依据"]
def meets_2931ddd6b3a4_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_2931ddd6b3a4_28.all fun key => reviews "执行" key == some true)
theorem rule_2931ddd6b3a4_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2931ddd6b3a4_28 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_2931ddd6b3a4_28, r "执行" k = some true := by
  simp [meets_2931ddd6b3a4_28, List.all_eq_true, and_assoc]
example : meets_2931ddd6b3a4_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2931ddd6b3a4_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2931ddd6b3a4_28 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_2931ddd6b3a4_28 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_2931ddd6b3a4_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十条（节选）　依法清理
地方分句中的行为和依据核对
-/
def criteria_ff72401dd178_30 : List String := ["法律依据"]
def meets_ff72401dd178_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "清理" == some true &&
    (criteria_ff72401dd178_30.all fun key => reviews "清理" key == some true)
theorem rule_ff72401dd178_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ff72401dd178_30 a s e r = true ↔ a = true ∧ s = true ∧ e "清理" = some true ∧
    ∀ k ∈ criteria_ff72401dd178_30, r "清理" k = some true := by
  simp [meets_ff72401dd178_30, List.all_eq_true, and_assoc]
example : meets_ff72401dd178_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ff72401dd178_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ff72401dd178_30 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_ff72401dd178_30 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_ff72401dd178_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十二条（节选）　免费提供
地方程序中的时间与方式要求
-/
def criteria_ff72401dd178_32 : List String := ["不收费"]
def meets_ff72401dd178_32 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_ff72401dd178_32.all fun key => reviews "提供" key == some true)
theorem rule_ff72401dd178_32 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ff72401dd178_32 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_ff72401dd178_32, r "提供" k = some true := by
  simp [meets_ff72401dd178_32, List.all_eq_true, and_assoc]
example : meets_ff72401dd178_32 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ff72401dd178_32 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ff72401dd178_32 true true (fun _ => some true) (fun _ k => some (k != "不收费")) = false := by decide
example : meets_ff72401dd178_32 true true (fun _ => some true) (fun _ k => if k == "不收费" then none else some true) = false := by decide
example : meets_ff72401dd178_32 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
