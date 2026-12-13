import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十五条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_aff1184042ef_45 : List String := ["面向社会"]
def meets_aff1184042ef_45 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_aff1184042ef_45.all fun key => reviews "公布" key == some true)
theorem rule_aff1184042ef_45 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_aff1184042ef_45 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_aff1184042ef_45, r "公布" k = some true := by
  simp [meets_aff1184042ef_45, List.all_eq_true, and_assoc]
example : meets_aff1184042ef_45 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_aff1184042ef_45 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_aff1184042ef_45 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_aff1184042ef_45 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_aff1184042ef_45 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十九条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_4a2c796ccf81_29 : List String := ["立即"]
def meets_4a2c796ccf81_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_4a2c796ccf81_29.all fun key => reviews "报告" key == some true)
theorem rule_4a2c796ccf81_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4a2c796ccf81_29 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_4a2c796ccf81_29, r "报告" k = some true := by
  simp [meets_4a2c796ccf81_29, List.all_eq_true, and_assoc]
example : meets_4a2c796ccf81_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4a2c796ccf81_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4a2c796ccf81_29 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_4a2c796ccf81_29 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_4a2c796ccf81_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十三条（节选）　以书面形式订立
地方程序中的时间与方式要求
-/
def criteria_99e644f36e45_43 : List String := ["书面形式"]
def meets_99e644f36e45_43 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "订立" == some true &&
    (criteria_99e644f36e45_43.all fun key => reviews "订立" key == some true)
theorem rule_99e644f36e45_43 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_99e644f36e45_43 a s e r = true ↔ a = true ∧ s = true ∧ e "订立" = some true ∧
    ∀ k ∈ criteria_99e644f36e45_43, r "订立" k = some true := by
  simp [meets_99e644f36e45_43, List.all_eq_true, and_assoc]
example : meets_99e644f36e45_43 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_99e644f36e45_43 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_99e644f36e45_43 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_99e644f36e45_43 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_99e644f36e45_43 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十条（节选）　提前通知
地方程序中的时间与方式要求
-/
def criteria_da67b11b6fa3_40 : List String := ["在相应事项之前"]
def meets_da67b11b6fa3_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通知" == some true &&
    (criteria_da67b11b6fa3_40.all fun key => reviews "通知" key == some true)
theorem rule_da67b11b6fa3_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_da67b11b6fa3_40 a s e r = true ↔ a = true ∧ s = true ∧ e "通知" = some true ∧
    ∀ k ∈ criteria_da67b11b6fa3_40, r "通知" k = some true := by
  simp [meets_da67b11b6fa3_40, List.all_eq_true, and_assoc]
example : meets_da67b11b6fa3_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_da67b11b6fa3_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_da67b11b6fa3_40 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_da67b11b6fa3_40 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_da67b11b6fa3_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第六条（节选）　依法选举
地方分句中的行为和依据核对
-/
def criteria_9726ff218fbc_6 : List String := ["法律依据"]
def meets_9726ff218fbc_6 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "选举" == some true &&
    (criteria_9726ff218fbc_6.all fun key => reviews "选举" key == some true)
theorem rule_9726ff218fbc_6 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9726ff218fbc_6 a s e r = true ↔ a = true ∧ s = true ∧ e "选举" = some true ∧
    ∀ k ∈ criteria_9726ff218fbc_6, r "选举" k = some true := by
  simp [meets_9726ff218fbc_6, List.all_eq_true, and_assoc]
example : meets_9726ff218fbc_6 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9726ff218fbc_6 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9726ff218fbc_6 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_9726ff218fbc_6 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_9726ff218fbc_6 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十六条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_35eb53f3edd1_36 : List String := ["符合国家有关规定"]
def meets_35eb53f3edd1_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_35eb53f3edd1_36.all fun key => reviews "执行" key == some true)
theorem rule_35eb53f3edd1_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_35eb53f3edd1_36 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_35eb53f3edd1_36, r "执行" k = some true := by
  simp [meets_35eb53f3edd1_36, List.all_eq_true, and_assoc]
example : meets_35eb53f3edd1_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_35eb53f3edd1_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_35eb53f3edd1_36 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_35eb53f3edd1_36 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_35eb53f3edd1_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十八条（节选）　依法限制
地方分句中的行为和依据核对
-/
def criteria_7927c0488fde_28 : List String := ["法律依据"]
def meets_7927c0488fde_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "限制" == some true &&
    (criteria_7927c0488fde_28.all fun key => reviews "限制" key == some true)
theorem rule_7927c0488fde_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7927c0488fde_28 a s e r = true ↔ a = true ∧ s = true ∧ e "限制" = some true ∧
    ∀ k ∈ criteria_7927c0488fde_28, r "限制" k = some true := by
  simp [meets_7927c0488fde_28, List.all_eq_true, and_assoc]
example : meets_7927c0488fde_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7927c0488fde_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7927c0488fde_28 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_7927c0488fde_28 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_7927c0488fde_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十一条（节选）　依法批准
地方分句中的行为和依据核对
-/
def criteria_df8f935d28cb_21 : List String := ["法律依据"]
def meets_df8f935d28cb_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "批准" == some true &&
    (criteria_df8f935d28cb_21.all fun key => reviews "批准" key == some true)
theorem rule_df8f935d28cb_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_df8f935d28cb_21 a s e r = true ↔ a = true ∧ s = true ∧ e "批准" = some true ∧
    ∀ k ∈ criteria_df8f935d28cb_21, r "批准" k = some true := by
  simp [meets_df8f935d28cb_21, List.all_eq_true, and_assoc]
example : meets_df8f935d28cb_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_df8f935d28cb_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_df8f935d28cb_21 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_df8f935d28cb_21 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_df8f935d28cb_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_df8f935d28cb_24 : List String := ["面向社会"]
def meets_df8f935d28cb_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_df8f935d28cb_24.all fun key => reviews "公布" key == some true)
theorem rule_df8f935d28cb_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_df8f935d28cb_24 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_df8f935d28cb_24, r "公布" k = some true := by
  simp [meets_df8f935d28cb_24, List.all_eq_true, and_assoc]
example : meets_df8f935d28cb_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_df8f935d28cb_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_df8f935d28cb_24 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_df8f935d28cb_24 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_df8f935d28cb_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十九条（节选）　公开发布
地方程序中的时间与方式要求
-/
def criteria_59a581020a34_29 : List String := ["公开"]
def meets_59a581020a34_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_59a581020a34_29.all fun key => reviews "发布" key == some true)
theorem rule_59a581020a34_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_59a581020a34_29 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_59a581020a34_29, r "发布" k = some true := by
  simp [meets_59a581020a34_29, List.all_eq_true, and_assoc]
example : meets_59a581020a34_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_59a581020a34_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_59a581020a34_29 true true (fun _ => some true) (fun _ k => some (k != "公开")) = false := by decide
example : meets_59a581020a34_29 true true (fun _ => some true) (fun _ k => if k == "公开" then none else some true) = false := by decide
example : meets_59a581020a34_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十五条（节选）　及时开展
地方程序中的时间与方式要求
-/
def criteria_c53e3c463fea_25 : List String := ["及时"]
def meets_c53e3c463fea_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_c53e3c463fea_25.all fun key => reviews "开展" key == some true)
theorem rule_c53e3c463fea_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c53e3c463fea_25 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_c53e3c463fea_25, r "开展" k = some true := by
  simp [meets_c53e3c463fea_25, List.all_eq_true, and_assoc]
example : meets_c53e3c463fea_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c53e3c463fea_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c53e3c463fea_25 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_c53e3c463fea_25 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_c53e3c463fea_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十四条（节选）　及时办理
地方程序中的时间与方式要求
-/
def criteria_f48e19602511_14 : List String := ["及时"]
def meets_f48e19602511_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "办理" == some true &&
    (criteria_f48e19602511_14.all fun key => reviews "办理" key == some true)
theorem rule_f48e19602511_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f48e19602511_14 a s e r = true ↔ a = true ∧ s = true ∧ e "办理" = some true ∧
    ∀ k ∈ criteria_f48e19602511_14, r "办理" k = some true := by
  simp [meets_f48e19602511_14, List.all_eq_true, and_assoc]
example : meets_f48e19602511_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f48e19602511_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f48e19602511_14 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_f48e19602511_14 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_f48e19602511_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十三条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_50e39f718b2e_63 : List String := ["面向社会"]
def meets_50e39f718b2e_63 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_50e39f718b2e_63.all fun key => reviews "公布" key == some true)
theorem rule_50e39f718b2e_63 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_50e39f718b2e_63 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_50e39f718b2e_63, r "公布" k = some true := by
  simp [meets_50e39f718b2e_63, List.all_eq_true, and_assoc]
example : meets_50e39f718b2e_63 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_50e39f718b2e_63 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_50e39f718b2e_63 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_50e39f718b2e_63 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_50e39f718b2e_63 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
