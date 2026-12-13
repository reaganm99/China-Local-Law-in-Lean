import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十七条（节选）　依法协助
地方分句中的行为和依据核对
-/
def criteria_5a79a9060513_17 : List String := ["法律依据"]
def meets_5a79a9060513_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协助" == some true &&
    (criteria_5a79a9060513_17.all fun key => reviews "协助" key == some true)
theorem rule_5a79a9060513_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5a79a9060513_17 a s e r = true ↔ a = true ∧ s = true ∧ e "协助" = some true ∧
    ∀ k ∈ criteria_5a79a9060513_17, r "协助" k = some true := by
  simp [meets_5a79a9060513_17, List.all_eq_true, and_assoc]
example : meets_5a79a9060513_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5a79a9060513_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5a79a9060513_17 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_5a79a9060513_17 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_5a79a9060513_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十条（节选）　定期通报
地方程序中的时间与方式要求
-/
def criteria_5f807ff1a5ba_10 : List String := ["定期"]
def meets_5f807ff1a5ba_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_5f807ff1a5ba_10.all fun key => reviews "通报" key == some true)
theorem rule_5f807ff1a5ba_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5f807ff1a5ba_10 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_5f807ff1a5ba_10, r "通报" k = some true := by
  simp [meets_5f807ff1a5ba_10, List.all_eq_true, and_assoc]
example : meets_5f807ff1a5ba_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5f807ff1a5ba_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5f807ff1a5ba_10 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_5f807ff1a5ba_10 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_5f807ff1a5ba_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十六条（节选）　按照有关规定处理
地方分句中的行为和依据核对
-/
def criteria_5f807ff1a5ba_16 : List String := ["符合指定规定"]
def meets_5f807ff1a5ba_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_5f807ff1a5ba_16.all fun key => reviews "处理" key == some true)
theorem rule_5f807ff1a5ba_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5f807ff1a5ba_16 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_5f807ff1a5ba_16, r "处理" k = some true := by
  simp [meets_5f807ff1a5ba_16, List.all_eq_true, and_assoc]
example : meets_5f807ff1a5ba_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5f807ff1a5ba_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5f807ff1a5ba_16 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_5f807ff1a5ba_16 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_5f807ff1a5ba_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十四条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_bc112a34703f_24 : List String := ["立即"]
def meets_bc112a34703f_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_bc112a34703f_24.all fun key => reviews "报告" key == some true)
theorem rule_bc112a34703f_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bc112a34703f_24 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_bc112a34703f_24, r "报告" k = some true := by
  simp [meets_bc112a34703f_24, List.all_eq_true, and_assoc]
example : meets_bc112a34703f_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bc112a34703f_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bc112a34703f_24 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_bc112a34703f_24 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_bc112a34703f_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十九条（节选）　按照规定申请
地方分句中的行为和依据核对
-/
def criteria_a57b32c2d1d4_19 : List String := ["符合指定规定"]
def meets_a57b32c2d1d4_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_a57b32c2d1d4_19.all fun key => reviews "申请" key == some true)
theorem rule_a57b32c2d1d4_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a57b32c2d1d4_19 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_a57b32c2d1d4_19, r "申请" k = some true := by
  simp [meets_a57b32c2d1d4_19, List.all_eq_true, and_assoc]
example : meets_a57b32c2d1d4_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a57b32c2d1d4_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a57b32c2d1d4_19 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_a57b32c2d1d4_19 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_a57b32c2d1d4_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十八条（节选）　及时向社会公布
地方程序中的时间与方式要求
-/
def criteria_a57b32c2d1d4_28 : List String := ["及时", "面向社会"]
def meets_a57b32c2d1d4_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_a57b32c2d1d4_28.all fun key => reviews "公布" key == some true)
theorem rule_a57b32c2d1d4_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a57b32c2d1d4_28 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_a57b32c2d1d4_28, r "公布" k = some true := by
  simp [meets_a57b32c2d1d4_28, List.all_eq_true, and_assoc]
example : meets_a57b32c2d1d4_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a57b32c2d1d4_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a57b32c2d1d4_28 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_a57b32c2d1d4_28 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_a57b32c2d1d4_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第二十二条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_cb6b65fc9be5_22 : List String := ["及时"]
def meets_cb6b65fc9be5_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_cb6b65fc9be5_22.all fun key => reviews "报告" key == some true)
theorem rule_cb6b65fc9be5_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cb6b65fc9be5_22 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_cb6b65fc9be5_22, r "报告" k = some true := by
  simp [meets_cb6b65fc9be5_22, List.all_eq_true, and_assoc]
example : meets_cb6b65fc9be5_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cb6b65fc9be5_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cb6b65fc9be5_22 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_cb6b65fc9be5_22 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_cb6b65fc9be5_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十八条（节选）　按照规定报告
地方分句中的行为和依据核对
-/
def criteria_d8ce8b1f2201_38 : List String := ["符合指定规定"]
def meets_d8ce8b1f2201_38 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_d8ce8b1f2201_38.all fun key => reviews "报告" key == some true)
theorem rule_d8ce8b1f2201_38 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d8ce8b1f2201_38 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_d8ce8b1f2201_38, r "报告" k = some true := by
  simp [meets_d8ce8b1f2201_38, List.all_eq_true, and_assoc]
example : meets_d8ce8b1f2201_38 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d8ce8b1f2201_38 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d8ce8b1f2201_38 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_d8ce8b1f2201_38 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_d8ce8b1f2201_38 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十四条（节选）　提前通知
地方程序中的时间与方式要求
-/
def criteria_6c13638bc8ac_24 : List String := ["在相应事项之前"]
def meets_6c13638bc8ac_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通知" == some true &&
    (criteria_6c13638bc8ac_24.all fun key => reviews "通知" key == some true)
theorem rule_6c13638bc8ac_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6c13638bc8ac_24 a s e r = true ↔ a = true ∧ s = true ∧ e "通知" = some true ∧
    ∀ k ∈ criteria_6c13638bc8ac_24, r "通知" k = some true := by
  simp [meets_6c13638bc8ac_24, List.all_eq_true, and_assoc]
example : meets_6c13638bc8ac_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6c13638bc8ac_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6c13638bc8ac_24 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_6c13638bc8ac_24 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_6c13638bc8ac_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
