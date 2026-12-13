import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十五条（节选）　依法受理
地方分句中的行为和依据核对
-/
def criteria_c0adb6b0108b_65 : List String := ["法律依据"]
def meets_c0adb6b0108b_65 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "受理" == some true &&
    (criteria_c0adb6b0108b_65.all fun key => reviews "受理" key == some true)
theorem rule_c0adb6b0108b_65 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c0adb6b0108b_65 a s e r = true ↔ a = true ∧ s = true ∧ e "受理" = some true ∧
    ∀ k ∈ criteria_c0adb6b0108b_65, r "受理" k = some true := by
  simp [meets_c0adb6b0108b_65, List.all_eq_true, and_assoc]
example : meets_c0adb6b0108b_65 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c0adb6b0108b_65 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c0adb6b0108b_65 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_c0adb6b0108b_65 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_c0adb6b0108b_65 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十六条（节选）　如实提供
地方程序中的时间与方式要求
-/
def criteria_b689571f0aea_16 : List String := ["真实"]
def meets_b689571f0aea_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_b689571f0aea_16.all fun key => reviews "提供" key == some true)
theorem rule_b689571f0aea_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b689571f0aea_16 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_b689571f0aea_16, r "提供" k = some true := by
  simp [meets_b689571f0aea_16, List.all_eq_true, and_assoc]
example : meets_b689571f0aea_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b689571f0aea_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b689571f0aea_16 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_b689571f0aea_16 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_b689571f0aea_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十九条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_3e6731c08208_19 : List String := ["面向社会"]
def meets_3e6731c08208_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_3e6731c08208_19.all fun key => reviews "公布" key == some true)
theorem rule_3e6731c08208_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3e6731c08208_19 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_3e6731c08208_19, r "公布" k = some true := by
  simp [meets_3e6731c08208_19, List.all_eq_true, and_assoc]
example : meets_3e6731c08208_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3e6731c08208_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3e6731c08208_19 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_3e6731c08208_19 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_3e6731c08208_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十一条（节选）　依法批准
地方分句中的行为和依据核对
-/
def criteria_a758dd9a3a8e_31 : List String := ["法律依据"]
def meets_a758dd9a3a8e_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "批准" == some true &&
    (criteria_a758dd9a3a8e_31.all fun key => reviews "批准" key == some true)
theorem rule_a758dd9a3a8e_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a758dd9a3a8e_31 a s e r = true ↔ a = true ∧ s = true ∧ e "批准" = some true ∧
    ∀ k ∈ criteria_a758dd9a3a8e_31, r "批准" k = some true := by
  simp [meets_a758dd9a3a8e_31, List.all_eq_true, and_assoc]
example : meets_a758dd9a3a8e_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a758dd9a3a8e_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a758dd9a3a8e_31 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_a758dd9a3a8e_31 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_a758dd9a3a8e_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_4bcaa70420bf_4 : List String := ["面向社会"]
def meets_4bcaa70420bf_4 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_4bcaa70420bf_4.all fun key => reviews "公布" key == some true)
theorem rule_4bcaa70420bf_4 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4bcaa70420bf_4 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_4bcaa70420bf_4, r "公布" k = some true := by
  simp [meets_4bcaa70420bf_4, List.all_eq_true, and_assoc]
example : meets_4bcaa70420bf_4 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4bcaa70420bf_4 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4bcaa70420bf_4 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_4bcaa70420bf_4 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_4bcaa70420bf_4 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十九条（节选）　依法处置
地方分句中的行为和依据核对
-/
def criteria_875437753adb_29 : List String := ["法律依据"]
def meets_875437753adb_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处置" == some true &&
    (criteria_875437753adb_29.all fun key => reviews "处置" key == some true)
theorem rule_875437753adb_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_875437753adb_29 a s e r = true ↔ a = true ∧ s = true ∧ e "处置" = some true ∧
    ∀ k ∈ criteria_875437753adb_29, r "处置" k = some true := by
  simp [meets_875437753adb_29, List.all_eq_true, and_assoc]
example : meets_875437753adb_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_875437753adb_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_875437753adb_29 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_875437753adb_29 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_875437753adb_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十七条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_a1748d8fa2ae_37 : List String := ["法律依据"]
def meets_a1748d8fa2ae_37 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_a1748d8fa2ae_37.all fun key => reviews "申请" key == some true)
theorem rule_a1748d8fa2ae_37 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a1748d8fa2ae_37 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_a1748d8fa2ae_37, r "申请" k = some true := by
  simp [meets_a1748d8fa2ae_37, List.all_eq_true, and_assoc]
example : meets_a1748d8fa2ae_37 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a1748d8fa2ae_37 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a1748d8fa2ae_37 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_a1748d8fa2ae_37 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_a1748d8fa2ae_37 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第八条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_2a70b631d5a6_8 : List String := ["法律依据"]
def meets_2a70b631d5a6_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_2a70b631d5a6_8.all fun key => reviews "实行" key == some true)
theorem rule_2a70b631d5a6_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2a70b631d5a6_8 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_2a70b631d5a6_8, r "实行" k = some true := by
  simp [meets_2a70b631d5a6_8, List.all_eq_true, and_assoc]
example : meets_2a70b631d5a6_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2a70b631d5a6_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2a70b631d5a6_8 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_2a70b631d5a6_8 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_2a70b631d5a6_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十二条（节选）　及时如实报告
地方程序中的时间与方式要求
-/
def criteria_e68db408a5d3_32 : List String := ["及时", "真实"]
def meets_e68db408a5d3_32 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_e68db408a5d3_32.all fun key => reviews "报告" key == some true)
theorem rule_e68db408a5d3_32 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e68db408a5d3_32 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_e68db408a5d3_32, r "报告" k = some true := by
  simp [meets_e68db408a5d3_32, List.all_eq_true, and_assoc]
example : meets_e68db408a5d3_32 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e68db408a5d3_32 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e68db408a5d3_32 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_e68db408a5d3_32 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_e68db408a5d3_32 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第三十九条（节选）　主动参与
地方程序中的时间与方式要求
-/
def criteria_ffdad61ffdf1_39 : List String := ["主动"]
def meets_ffdad61ffdf1_39 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "参与" == some true &&
    (criteria_ffdad61ffdf1_39.all fun key => reviews "参与" key == some true)
theorem rule_ffdad61ffdf1_39 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ffdad61ffdf1_39 a s e r = true ↔ a = true ∧ s = true ∧ e "参与" = some true ∧
    ∀ k ∈ criteria_ffdad61ffdf1_39, r "参与" k = some true := by
  simp [meets_ffdad61ffdf1_39, List.all_eq_true, and_assoc]
example : meets_ffdad61ffdf1_39 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ffdad61ffdf1_39 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ffdad61ffdf1_39 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_ffdad61ffdf1_39 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_ffdad61ffdf1_39 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_fc4f32a08667_40 : List String := ["及时"]
def meets_fc4f32a08667_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_fc4f32a08667_40.all fun key => reviews "报告" key == some true)
theorem rule_fc4f32a08667_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_fc4f32a08667_40 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_fc4f32a08667_40, r "报告" k = some true := by
  simp [meets_fc4f32a08667_40, List.all_eq_true, and_assoc]
example : meets_fc4f32a08667_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_fc4f32a08667_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_fc4f32a08667_40 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_fc4f32a08667_40 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_fc4f32a08667_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
