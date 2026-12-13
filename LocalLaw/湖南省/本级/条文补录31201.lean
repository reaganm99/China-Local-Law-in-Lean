import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十四条（节选）　及时办理
地方程序中的时间与方式要求
-/
def criteria_a8312104dc2c_14 : List String := ["及时"]
def meets_a8312104dc2c_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "办理" == some true &&
    (criteria_a8312104dc2c_14.all fun key => reviews "办理" key == some true)
theorem rule_a8312104dc2c_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a8312104dc2c_14 a s e r = true ↔ a = true ∧ s = true ∧ e "办理" = some true ∧
    ∀ k ∈ criteria_a8312104dc2c_14, r "办理" k = some true := by
  simp [meets_a8312104dc2c_14, List.all_eq_true, and_assoc]
example : meets_a8312104dc2c_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a8312104dc2c_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a8312104dc2c_14 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_a8312104dc2c_14 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_a8312104dc2c_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第二条（节选）　依法执行
地方分句中的行为和依据核对
-/
def criteria_78973d791531_2 : List String := ["法律依据"]
def meets_78973d791531_2 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_78973d791531_2.all fun key => reviews "执行" key == some true)
theorem rule_78973d791531_2 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_78973d791531_2 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_78973d791531_2, r "执行" k = some true := by
  simp [meets_78973d791531_2, List.all_eq_true, and_assoc]
example : meets_78973d791531_2 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_78973d791531_2 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_78973d791531_2 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_78973d791531_2 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_78973d791531_2 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十三条（节选）　依法选举
地方分句中的行为和依据核对
-/
def criteria_af71b7de1f3a_33 : List String := ["法律依据"]
def meets_af71b7de1f3a_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "选举" == some true &&
    (criteria_af71b7de1f3a_33.all fun key => reviews "选举" key == some true)
theorem rule_af71b7de1f3a_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_af71b7de1f3a_33 a s e r = true ↔ a = true ∧ s = true ∧ e "选举" = some true ∧
    ∀ k ∈ criteria_af71b7de1f3a_33, r "选举" k = some true := by
  simp [meets_af71b7de1f3a_33, List.all_eq_true, and_assoc]
example : meets_af71b7de1f3a_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_af71b7de1f3a_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_af71b7de1f3a_33 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_af71b7de1f3a_33 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_af71b7de1f3a_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第十五条（节选）　按规定报告
地方分句中的行为和依据核对
-/
def criteria_74c4c22163d5_15 : List String := ["符合指定规定"]
def meets_74c4c22163d5_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_74c4c22163d5_15.all fun key => reviews "报告" key == some true)
theorem rule_74c4c22163d5_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_74c4c22163d5_15 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_74c4c22163d5_15, r "报告" k = some true := by
  simp [meets_74c4c22163d5_15, List.all_eq_true, and_assoc]
example : meets_74c4c22163d5_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_74c4c22163d5_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_74c4c22163d5_15 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_74c4c22163d5_15 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_74c4c22163d5_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十一条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_44f9854dd5e5_11 : List String := ["面向社会"]
def meets_44f9854dd5e5_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_44f9854dd5e5_11.all fun key => reviews "公布" key == some true)
theorem rule_44f9854dd5e5_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_44f9854dd5e5_11 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_44f9854dd5e5_11, r "公布" k = some true := by
  simp [meets_44f9854dd5e5_11, List.all_eq_true, and_assoc]
example : meets_44f9854dd5e5_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_44f9854dd5e5_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_44f9854dd5e5_11 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_44f9854dd5e5_11 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_44f9854dd5e5_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十三条（节选）　及时组织
地方程序中的时间与方式要求
-/
def criteria_45418695b22d_33 : List String := ["及时"]
def meets_45418695b22d_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_45418695b22d_33.all fun key => reviews "组织" key == some true)
theorem rule_45418695b22d_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_45418695b22d_33 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_45418695b22d_33, r "组织" k = some true := by
  simp [meets_45418695b22d_33, List.all_eq_true, and_assoc]
example : meets_45418695b22d_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_45418695b22d_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_45418695b22d_33 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_45418695b22d_33 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_45418695b22d_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十一条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_47a5c4ea0190_21 : List String := ["面向社会"]
def meets_47a5c4ea0190_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_47a5c4ea0190_21.all fun key => reviews "公布" key == some true)
theorem rule_47a5c4ea0190_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_47a5c4ea0190_21 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_47a5c4ea0190_21, r "公布" k = some true := by
  simp [meets_47a5c4ea0190_21, List.all_eq_true, and_assoc]
example : meets_47a5c4ea0190_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_47a5c4ea0190_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_47a5c4ea0190_21 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_47a5c4ea0190_21 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_47a5c4ea0190_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十八条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_47a5c4ea0190_28 : List String := ["符合国家有关规定"]
def meets_47a5c4ea0190_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_47a5c4ea0190_28.all fun key => reviews "执行" key == some true)
theorem rule_47a5c4ea0190_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_47a5c4ea0190_28 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_47a5c4ea0190_28, r "执行" k = some true := by
  simp [meets_47a5c4ea0190_28, List.all_eq_true, and_assoc]
example : meets_47a5c4ea0190_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_47a5c4ea0190_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_47a5c4ea0190_28 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_47a5c4ea0190_28 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_47a5c4ea0190_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十四条（节选）　向社会发布
地方程序中的时间与方式要求
-/
def criteria_119536dbe657_14 : List String := ["面向社会"]
def meets_119536dbe657_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_119536dbe657_14.all fun key => reviews "发布" key == some true)
theorem rule_119536dbe657_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_119536dbe657_14 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_119536dbe657_14, r "发布" k = some true := by
  simp [meets_119536dbe657_14, List.all_eq_true, and_assoc]
example : meets_119536dbe657_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_119536dbe657_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_119536dbe657_14 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_119536dbe657_14 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_119536dbe657_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_6541e4dba106_10 : List String := ["符合国家有关规定"]
def meets_6541e4dba106_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_6541e4dba106_10.all fun key => reviews "执行" key == some true)
theorem rule_6541e4dba106_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6541e4dba106_10 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_6541e4dba106_10, r "执行" k = some true := by
  simp [meets_6541e4dba106_10, List.all_eq_true, and_assoc]
example : meets_6541e4dba106_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6541e4dba106_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6541e4dba106_10 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_6541e4dba106_10 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_6541e4dba106_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十五条（节选）　立即组织
地方程序中的时间与方式要求
-/
def criteria_f6cb45b649f8_55 : List String := ["立即"]
def meets_f6cb45b649f8_55 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_f6cb45b649f8_55.all fun key => reviews "组织" key == some true)
theorem rule_f6cb45b649f8_55 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f6cb45b649f8_55 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_f6cb45b649f8_55, r "组织" k = some true := by
  simp [meets_f6cb45b649f8_55, List.all_eq_true, and_assoc]
example : meets_f6cb45b649f8_55 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f6cb45b649f8_55 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f6cb45b649f8_55 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_f6cb45b649f8_55 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_f6cb45b649f8_55 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第四十一条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_7fc5fe70fe96_41 : List String := ["在相应事项之前"]
def meets_7fc5fe70fe96_41 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_7fc5fe70fe96_41.all fun key => reviews "告知" key == some true)
theorem rule_7fc5fe70fe96_41 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7fc5fe70fe96_41 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_7fc5fe70fe96_41, r "告知" k = some true := by
  simp [meets_7fc5fe70fe96_41, List.all_eq_true, and_assoc]
example : meets_7fc5fe70fe96_41 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7fc5fe70fe96_41 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7fc5fe70fe96_41 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_7fc5fe70fe96_41 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_7fc5fe70fe96_41 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
