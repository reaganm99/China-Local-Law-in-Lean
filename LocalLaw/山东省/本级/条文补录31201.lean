import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十五条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_0328901fc30f_25 : List String := ["面向社会"]
def meets_0328901fc30f_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_0328901fc30f_25.all fun key => reviews "公布" key == some true)
theorem rule_0328901fc30f_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0328901fc30f_25 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_0328901fc30f_25, r "公布" k = some true := by
  simp [meets_0328901fc30f_25, List.all_eq_true, and_assoc]
example : meets_0328901fc30f_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0328901fc30f_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0328901fc30f_25 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_0328901fc30f_25 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_0328901fc30f_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十条（节选）　无偿提供
地方程序中的时间与方式要求
-/
def criteria_ff516fa19743_20 : List String := ["无偿"]
def meets_ff516fa19743_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_ff516fa19743_20.all fun key => reviews "提供" key == some true)
theorem rule_ff516fa19743_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ff516fa19743_20 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_ff516fa19743_20, r "提供" k = some true := by
  simp [meets_ff516fa19743_20, List.all_eq_true, and_assoc]
example : meets_ff516fa19743_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ff516fa19743_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ff516fa19743_20 true true (fun _ => some true) (fun _ k => some (k != "无偿")) = false := by decide
example : meets_ff516fa19743_20 true true (fun _ => some true) (fun _ k => if k == "无偿" then none else some true) = false := by decide
example : meets_ff516fa19743_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十六条（节选）　按照规定协助
地方分句中的行为和依据核对
-/
def criteria_0ee12b4ac75d_16 : List String := ["符合指定规定"]
def meets_0ee12b4ac75d_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协助" == some true &&
    (criteria_0ee12b4ac75d_16.all fun key => reviews "协助" key == some true)
theorem rule_0ee12b4ac75d_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0ee12b4ac75d_16 a s e r = true ↔ a = true ∧ s = true ∧ e "协助" = some true ∧
    ∀ k ∈ criteria_0ee12b4ac75d_16, r "协助" k = some true := by
  simp [meets_0ee12b4ac75d_16, List.all_eq_true, and_assoc]
example : meets_0ee12b4ac75d_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0ee12b4ac75d_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0ee12b4ac75d_16 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_0ee12b4ac75d_16 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_0ee12b4ac75d_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十二条（节选）　按照规定缴纳
地方分句中的行为和依据核对
-/
def criteria_0ee12b4ac75d_22 : List String := ["符合指定规定"]
def meets_0ee12b4ac75d_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "缴纳" == some true &&
    (criteria_0ee12b4ac75d_22.all fun key => reviews "缴纳" key == some true)
theorem rule_0ee12b4ac75d_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0ee12b4ac75d_22 a s e r = true ↔ a = true ∧ s = true ∧ e "缴纳" = some true ∧
    ∀ k ∈ criteria_0ee12b4ac75d_22, r "缴纳" k = some true := by
  simp [meets_0ee12b4ac75d_22, List.all_eq_true, and_assoc]
example : meets_0ee12b4ac75d_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0ee12b4ac75d_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0ee12b4ac75d_22 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_0ee12b4ac75d_22 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_0ee12b4ac75d_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十三条（节选）　事先通知
地方程序中的时间与方式要求
-/
def criteria_68e7e3060abe_13 : List String := ["在相应事项之前"]
def meets_68e7e3060abe_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通知" == some true &&
    (criteria_68e7e3060abe_13.all fun key => reviews "通知" key == some true)
theorem rule_68e7e3060abe_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_68e7e3060abe_13 a s e r = true ↔ a = true ∧ s = true ∧ e "通知" = some true ∧
    ∀ k ∈ criteria_68e7e3060abe_13, r "通知" k = some true := by
  simp [meets_68e7e3060abe_13, List.all_eq_true, and_assoc]
example : meets_68e7e3060abe_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_68e7e3060abe_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_68e7e3060abe_13 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_68e7e3060abe_13 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_68e7e3060abe_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第八条（节选）　按规定报送
地方分句中的行为和依据核对
-/
def criteria_79f283f17670_8 : List String := ["符合指定规定"]
def meets_79f283f17670_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报送" == some true &&
    (criteria_79f283f17670_8.all fun key => reviews "报送" key == some true)
theorem rule_79f283f17670_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_79f283f17670_8 a s e r = true ↔ a = true ∧ s = true ∧ e "报送" = some true ∧
    ∀ k ∈ criteria_79f283f17670_8, r "报送" k = some true := by
  simp [meets_79f283f17670_8, List.all_eq_true, and_assoc]
example : meets_79f283f17670_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_79f283f17670_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_79f283f17670_8 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_79f283f17670_8 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_79f283f17670_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五十七条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_be691cf34257_57 : List String := ["符合国家有关规定"]
def meets_be691cf34257_57 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_be691cf34257_57.all fun key => reviews "执行" key == some true)
theorem rule_be691cf34257_57 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_be691cf34257_57 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_be691cf34257_57, r "执行" k = some true := by
  simp [meets_be691cf34257_57, List.all_eq_true, and_assoc]
example : meets_be691cf34257_57 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_be691cf34257_57 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_be691cf34257_57 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_be691cf34257_57 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_be691cf34257_57 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十四条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_ca9dd422bfcd_24 : List String := ["符合国家有关规定"]
def meets_ca9dd422bfcd_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_ca9dd422bfcd_24.all fun key => reviews "执行" key == some true)
theorem rule_ca9dd422bfcd_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ca9dd422bfcd_24 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_ca9dd422bfcd_24, r "执行" k = some true := by
  simp [meets_ca9dd422bfcd_24, List.all_eq_true, and_assoc]
example : meets_ca9dd422bfcd_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ca9dd422bfcd_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ca9dd422bfcd_24 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_ca9dd422bfcd_24 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_ca9dd422bfcd_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十条（节选）　依法订立
地方分句中的行为和依据核对
-/
def criteria_ca9dd422bfcd_50 : List String := ["法律依据"]
def meets_ca9dd422bfcd_50 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "订立" == some true &&
    (criteria_ca9dd422bfcd_50.all fun key => reviews "订立" key == some true)
theorem rule_ca9dd422bfcd_50 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ca9dd422bfcd_50 a s e r = true ↔ a = true ∧ s = true ∧ e "订立" = some true ∧
    ∀ k ∈ criteria_ca9dd422bfcd_50, r "订立" k = some true := by
  simp [meets_ca9dd422bfcd_50, List.all_eq_true, and_assoc]
example : meets_ca9dd422bfcd_50 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ca9dd422bfcd_50 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ca9dd422bfcd_50 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_ca9dd422bfcd_50 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_ca9dd422bfcd_50 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第二十二条（节选）　按照规定发放
地方分句中的行为和依据核对
-/
def criteria_264d51e8f2ad_22 : List String := ["符合指定规定"]
def meets_264d51e8f2ad_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发放" == some true &&
    (criteria_264d51e8f2ad_22.all fun key => reviews "发放" key == some true)
theorem rule_264d51e8f2ad_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_264d51e8f2ad_22 a s e r = true ↔ a = true ∧ s = true ∧ e "发放" = some true ∧
    ∀ k ∈ criteria_264d51e8f2ad_22, r "发放" k = some true := by
  simp [meets_264d51e8f2ad_22, List.all_eq_true, and_assoc]
example : meets_264d51e8f2ad_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_264d51e8f2ad_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_264d51e8f2ad_22 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_264d51e8f2ad_22 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_264d51e8f2ad_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十八条（节选）　依法签订
地方分句中的行为和依据核对
-/
def criteria_4df7a8190f50_18 : List String := ["法律依据"]
def meets_4df7a8190f50_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "签订" == some true &&
    (criteria_4df7a8190f50_18.all fun key => reviews "签订" key == some true)
theorem rule_4df7a8190f50_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4df7a8190f50_18 a s e r = true ↔ a = true ∧ s = true ∧ e "签订" = some true ∧
    ∀ k ∈ criteria_4df7a8190f50_18, r "签订" k = some true := by
  simp [meets_4df7a8190f50_18, List.all_eq_true, and_assoc]
example : meets_4df7a8190f50_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4df7a8190f50_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4df7a8190f50_18 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_4df7a8190f50_18 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_4df7a8190f50_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十五条（节选）　及时发布
地方程序中的时间与方式要求
-/
def criteria_39e54b726faf_35 : List String := ["及时"]
def meets_39e54b726faf_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_39e54b726faf_35.all fun key => reviews "发布" key == some true)
theorem rule_39e54b726faf_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_39e54b726faf_35 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_39e54b726faf_35, r "发布" k = some true := by
  simp [meets_39e54b726faf_35, List.all_eq_true, and_assoc]
example : meets_39e54b726faf_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_39e54b726faf_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_39e54b726faf_35 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_39e54b726faf_35 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_39e54b726faf_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
