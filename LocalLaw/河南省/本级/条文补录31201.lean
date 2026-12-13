import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第十一条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_87e005b3f4a7_11 : List String := ["法律依据"]
def meets_87e005b3f4a7_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_87e005b3f4a7_11.all fun key => reviews "实行" key == some true)
theorem rule_87e005b3f4a7_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_87e005b3f4a7_11 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_87e005b3f4a7_11, r "实行" k = some true := by
  simp [meets_87e005b3f4a7_11, List.all_eq_true, and_assoc]
example : meets_87e005b3f4a7_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_87e005b3f4a7_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_87e005b3f4a7_11 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_87e005b3f4a7_11 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_87e005b3f4a7_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十七条（节选）　依法收集
地方分句中的行为和依据核对
-/
def criteria_044d9136fc0b_37 : List String := ["法律依据"]
def meets_044d9136fc0b_37 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "收集" == some true &&
    (criteria_044d9136fc0b_37.all fun key => reviews "收集" key == some true)
theorem rule_044d9136fc0b_37 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_044d9136fc0b_37 a s e r = true ↔ a = true ∧ s = true ∧ e "收集" = some true ∧
    ∀ k ∈ criteria_044d9136fc0b_37, r "收集" k = some true := by
  simp [meets_044d9136fc0b_37, List.all_eq_true, and_assoc]
example : meets_044d9136fc0b_37 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_044d9136fc0b_37 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_044d9136fc0b_37 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_044d9136fc0b_37 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_044d9136fc0b_37 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二十七条（节选）　定期检查
地方程序中的时间与方式要求
-/
def criteria_7112b0c8b543_27 : List String := ["定期"]
def meets_7112b0c8b543_27 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "检查" == some true &&
    (criteria_7112b0c8b543_27.all fun key => reviews "检查" key == some true)
theorem rule_7112b0c8b543_27 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7112b0c8b543_27 a s e r = true ↔ a = true ∧ s = true ∧ e "检查" = some true ∧
    ∀ k ∈ criteria_7112b0c8b543_27, r "检查" k = some true := by
  simp [meets_7112b0c8b543_27, List.all_eq_true, and_assoc]
example : meets_7112b0c8b543_27 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7112b0c8b543_27 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7112b0c8b543_27 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_7112b0c8b543_27 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_7112b0c8b543_27 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十三条（节选）　向社会公示
地方程序中的时间与方式要求
-/
def criteria_7e283fb819b8_13 : List String := ["面向社会"]
def meets_7e283fb819b8_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公示" == some true &&
    (criteria_7e283fb819b8_13.all fun key => reviews "公示" key == some true)
theorem rule_7e283fb819b8_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7e283fb819b8_13 a s e r = true ↔ a = true ∧ s = true ∧ e "公示" = some true ∧
    ∀ k ∈ criteria_7e283fb819b8_13, r "公示" k = some true := by
  simp [meets_7e283fb819b8_13, List.all_eq_true, and_assoc]
example : meets_7e283fb819b8_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7e283fb819b8_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7e283fb819b8_13 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_7e283fb819b8_13 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_7e283fb819b8_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十四条（节选）　依法查处
地方分句中的行为和依据核对
-/
def criteria_c45a9b0f604d_54 : List String := ["法律依据"]
def meets_c45a9b0f604d_54 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "查处" == some true &&
    (criteria_c45a9b0f604d_54.all fun key => reviews "查处" key == some true)
theorem rule_c45a9b0f604d_54 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c45a9b0f604d_54 a s e r = true ↔ a = true ∧ s = true ∧ e "查处" = some true ∧
    ∀ k ∈ criteria_c45a9b0f604d_54, r "查处" k = some true := by
  simp [meets_c45a9b0f604d_54, List.all_eq_true, and_assoc]
example : meets_c45a9b0f604d_54 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c45a9b0f604d_54 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c45a9b0f604d_54 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_c45a9b0f604d_54 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_c45a9b0f604d_54 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十九条（节选）　依法向社会公开
地方分句中的行为和依据核对
-/
def criteria_0b11df94ac09_19 : List String := ["法律依据", "面向社会"]
def meets_0b11df94ac09_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_0b11df94ac09_19.all fun key => reviews "公开" key == some true)
theorem rule_0b11df94ac09_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0b11df94ac09_19 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_0b11df94ac09_19, r "公开" k = some true := by
  simp [meets_0b11df94ac09_19, List.all_eq_true, and_assoc]
example : meets_0b11df94ac09_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0b11df94ac09_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0b11df94ac09_19 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_0b11df94ac09_19 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_0b11df94ac09_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十九条（节选）　按照有关规定报告
地方分句中的行为和依据核对
-/
def criteria_f4d2cdaac189_39 : List String := ["符合指定规定"]
def meets_f4d2cdaac189_39 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_f4d2cdaac189_39.all fun key => reviews "报告" key == some true)
theorem rule_f4d2cdaac189_39 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f4d2cdaac189_39 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_f4d2cdaac189_39, r "报告" k = some true := by
  simp [meets_f4d2cdaac189_39, List.all_eq_true, and_assoc]
example : meets_f4d2cdaac189_39 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f4d2cdaac189_39 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f4d2cdaac189_39 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_f4d2cdaac189_39 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_f4d2cdaac189_39 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十九条（节选）　及时作出
地方程序中的时间与方式要求
-/
def criteria_2b4ffb3c0643_29 : List String := ["及时"]
def meets_2b4ffb3c0643_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "作出" == some true &&
    (criteria_2b4ffb3c0643_29.all fun key => reviews "作出" key == some true)
theorem rule_2b4ffb3c0643_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2b4ffb3c0643_29 a s e r = true ↔ a = true ∧ s = true ∧ e "作出" = some true ∧
    ∀ k ∈ criteria_2b4ffb3c0643_29, r "作出" k = some true := by
  simp [meets_2b4ffb3c0643_29, List.all_eq_true, and_assoc]
example : meets_2b4ffb3c0643_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2b4ffb3c0643_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2b4ffb3c0643_29 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2b4ffb3c0643_29 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_2b4ffb3c0643_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第四十六条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_8ce0bf711ffe_46 : List String := ["及时"]
def meets_8ce0bf711ffe_46 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_8ce0bf711ffe_46.all fun key => reviews "报告" key == some true)
theorem rule_8ce0bf711ffe_46 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8ce0bf711ffe_46 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_8ce0bf711ffe_46, r "报告" k = some true := by
  simp [meets_8ce0bf711ffe_46, List.all_eq_true, and_assoc]
example : meets_8ce0bf711ffe_46 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8ce0bf711ffe_46 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8ce0bf711ffe_46 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_8ce0bf711ffe_46 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_8ce0bf711ffe_46 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
