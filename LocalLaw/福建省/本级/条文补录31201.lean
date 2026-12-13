import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十八条（节选）　定期检查
地方程序中的时间与方式要求
-/
def criteria_1a48c0d79d73_18 : List String := ["定期"]
def meets_1a48c0d79d73_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "检查" == some true &&
    (criteria_1a48c0d79d73_18.all fun key => reviews "检查" key == some true)
theorem rule_1a48c0d79d73_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_1a48c0d79d73_18 a s e r = true ↔ a = true ∧ s = true ∧ e "检查" = some true ∧
    ∀ k ∈ criteria_1a48c0d79d73_18, r "检查" k = some true := by
  simp [meets_1a48c0d79d73_18, List.all_eq_true, and_assoc]
example : meets_1a48c0d79d73_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_1a48c0d79d73_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_1a48c0d79d73_18 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_1a48c0d79d73_18 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_1a48c0d79d73_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十八条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_cb1dedc137d1_18 : List String := ["及时"]
def meets_cb1dedc137d1_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_cb1dedc137d1_18.all fun key => reviews "报告" key == some true)
theorem rule_cb1dedc137d1_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cb1dedc137d1_18 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_cb1dedc137d1_18, r "报告" k = some true := by
  simp [meets_cb1dedc137d1_18, List.all_eq_true, and_assoc]
example : meets_cb1dedc137d1_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cb1dedc137d1_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cb1dedc137d1_18 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_cb1dedc137d1_18 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_cb1dedc137d1_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十九条（节选）　定期听取
地方程序中的时间与方式要求
-/
def criteria_cb1dedc137d1_19 : List String := ["定期"]
def meets_cb1dedc137d1_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "听取" == some true &&
    (criteria_cb1dedc137d1_19.all fun key => reviews "听取" key == some true)
theorem rule_cb1dedc137d1_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cb1dedc137d1_19 a s e r = true ↔ a = true ∧ s = true ∧ e "听取" = some true ∧
    ∀ k ∈ criteria_cb1dedc137d1_19, r "听取" k = some true := by
  simp [meets_cb1dedc137d1_19, List.all_eq_true, and_assoc]
example : meets_cb1dedc137d1_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cb1dedc137d1_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cb1dedc137d1_19 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_cb1dedc137d1_19 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_cb1dedc137d1_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_a3a2749317dd_10 : List String := ["符合国家有关规定"]
def meets_a3a2749317dd_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_a3a2749317dd_10.all fun key => reviews "执行" key == some true)
theorem rule_a3a2749317dd_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a3a2749317dd_10 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_a3a2749317dd_10, r "执行" k = some true := by
  simp [meets_a3a2749317dd_10, List.all_eq_true, and_assoc]
example : meets_a3a2749317dd_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a3a2749317dd_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a3a2749317dd_10 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_a3a2749317dd_10 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_a3a2749317dd_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十六条（节选）　及时处理
地方程序中的时间与方式要求
-/
def criteria_00e72ec6a4c3_16 : List String := ["及时"]
def meets_00e72ec6a4c3_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_00e72ec6a4c3_16.all fun key => reviews "处理" key == some true)
theorem rule_00e72ec6a4c3_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_00e72ec6a4c3_16 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_00e72ec6a4c3_16, r "处理" k = some true := by
  simp [meets_00e72ec6a4c3_16, List.all_eq_true, and_assoc]
example : meets_00e72ec6a4c3_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_00e72ec6a4c3_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_00e72ec6a4c3_16 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_00e72ec6a4c3_16 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_00e72ec6a4c3_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第十条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_2adbb8a66a25_10 : List String := ["法律依据"]
def meets_2adbb8a66a25_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_2adbb8a66a25_10.all fun key => reviews "执行" key == some true)
theorem rule_2adbb8a66a25_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2adbb8a66a25_10 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_2adbb8a66a25_10, r "执行" k = some true := by
  simp [meets_2adbb8a66a25_10, List.all_eq_true, and_assoc]
example : meets_2adbb8a66a25_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2adbb8a66a25_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2adbb8a66a25_10 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_2adbb8a66a25_10 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_2adbb8a66a25_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十一条（节选）　按照国家有关规定备案
地方分句中的行为和依据核对
-/
def criteria_7638779670e2_21 : List String := ["符合国家有关规定"]
def meets_7638779670e2_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "备案" == some true &&
    (criteria_7638779670e2_21.all fun key => reviews "备案" key == some true)
theorem rule_7638779670e2_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7638779670e2_21 a s e r = true ↔ a = true ∧ s = true ∧ e "备案" = some true ∧
    ∀ k ∈ criteria_7638779670e2_21, r "备案" k = some true := by
  simp [meets_7638779670e2_21, List.all_eq_true, and_assoc]
example : meets_7638779670e2_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7638779670e2_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7638779670e2_21 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_7638779670e2_21 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_7638779670e2_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十六条（节选）　按规定申请
地方分句中的行为和依据核对
-/
def criteria_8c2a5e439b99_26 : List String := ["符合指定规定"]
def meets_8c2a5e439b99_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_8c2a5e439b99_26.all fun key => reviews "申请" key == some true)
theorem rule_8c2a5e439b99_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8c2a5e439b99_26 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_8c2a5e439b99_26, r "申请" k = some true := by
  simp [meets_8c2a5e439b99_26, List.all_eq_true, and_assoc]
example : meets_8c2a5e439b99_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8c2a5e439b99_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8c2a5e439b99_26 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_8c2a5e439b99_26 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_8c2a5e439b99_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十三条（节选）　及时提供
地方程序中的时间与方式要求
-/
def criteria_3ff2f7382de5_13 : List String := ["及时"]
def meets_3ff2f7382de5_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_3ff2f7382de5_13.all fun key => reviews "提供" key == some true)
theorem rule_3ff2f7382de5_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3ff2f7382de5_13 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_3ff2f7382de5_13, r "提供" k = some true := by
  simp [meets_3ff2f7382de5_13, List.all_eq_true, and_assoc]
example : meets_3ff2f7382de5_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3ff2f7382de5_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3ff2f7382de5_13 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_3ff2f7382de5_13 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_3ff2f7382de5_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十二条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_8bdf4ba8a836_12 : List String := ["法律依据"]
def meets_8bdf4ba8a836_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_8bdf4ba8a836_12.all fun key => reviews "申请" key == some true)
theorem rule_8bdf4ba8a836_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8bdf4ba8a836_12 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_8bdf4ba8a836_12, r "申请" k = some true := by
  simp [meets_8bdf4ba8a836_12, List.all_eq_true, and_assoc]
example : meets_8bdf4ba8a836_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8bdf4ba8a836_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8bdf4ba8a836_12 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_8bdf4ba8a836_12 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_8bdf4ba8a836_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_184ed64d7549_40 : List String := ["及时"]
def meets_184ed64d7549_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_184ed64d7549_40.all fun key => reviews "报告" key == some true)
theorem rule_184ed64d7549_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_184ed64d7549_40 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_184ed64d7549_40, r "报告" k = some true := by
  simp [meets_184ed64d7549_40, List.all_eq_true, and_assoc]
example : meets_184ed64d7549_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_184ed64d7549_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_184ed64d7549_40 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_184ed64d7549_40 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_184ed64d7549_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
