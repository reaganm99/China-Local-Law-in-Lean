import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十八条（节选）　按照有关规定报告
地方分句中的行为和依据核对
-/
def criteria_e0158d0e7f7b_28 : List String := ["符合指定规定"]
def meets_e0158d0e7f7b_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_e0158d0e7f7b_28.all fun key => reviews "报告" key == some true)
theorem rule_e0158d0e7f7b_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e0158d0e7f7b_28 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_e0158d0e7f7b_28, r "报告" k = some true := by
  simp [meets_e0158d0e7f7b_28, List.all_eq_true, and_assoc]
example : meets_e0158d0e7f7b_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e0158d0e7f7b_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e0158d0e7f7b_28 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_e0158d0e7f7b_28 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_e0158d0e7f7b_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十条（节选）　定期更新
地方程序中的时间与方式要求
-/
def criteria_3da02191aee0_20 : List String := ["定期"]
def meets_3da02191aee0_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "更新" == some true &&
    (criteria_3da02191aee0_20.all fun key => reviews "更新" key == some true)
theorem rule_3da02191aee0_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3da02191aee0_20 a s e r = true ↔ a = true ∧ s = true ∧ e "更新" = some true ∧
    ∀ k ∈ criteria_3da02191aee0_20, r "更新" k = some true := by
  simp [meets_3da02191aee0_20, List.all_eq_true, and_assoc]
example : meets_3da02191aee0_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3da02191aee0_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3da02191aee0_20 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_3da02191aee0_20 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_3da02191aee0_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十九条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_97b28c9ae061_19 : List String := ["定期"]
def meets_97b28c9ae061_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_97b28c9ae061_19.all fun key => reviews "开展" key == some true)
theorem rule_97b28c9ae061_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_97b28c9ae061_19 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_97b28c9ae061_19, r "开展" k = some true := by
  simp [meets_97b28c9ae061_19, List.all_eq_true, and_assoc]
example : meets_97b28c9ae061_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_97b28c9ae061_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_97b28c9ae061_19 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_97b28c9ae061_19 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_97b28c9ae061_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十四条（节选）　依法调查
地方分句中的行为和依据核对
-/
def criteria_b1b055269ebd_14 : List String := ["法律依据"]
def meets_b1b055269ebd_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "调查" == some true &&
    (criteria_b1b055269ebd_14.all fun key => reviews "调查" key == some true)
theorem rule_b1b055269ebd_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b1b055269ebd_14 a s e r = true ↔ a = true ∧ s = true ∧ e "调查" = some true ∧
    ∀ k ∈ criteria_b1b055269ebd_14, r "调查" k = some true := by
  simp [meets_b1b055269ebd_14, List.all_eq_true, and_assoc]
example : meets_b1b055269ebd_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b1b055269ebd_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b1b055269ebd_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_b1b055269ebd_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_b1b055269ebd_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第四十二条（节选）　立即组织
地方程序中的时间与方式要求
-/
def criteria_b5cedd6ce132_42 : List String := ["立即"]
def meets_b5cedd6ce132_42 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_b5cedd6ce132_42.all fun key => reviews "组织" key == some true)
theorem rule_b5cedd6ce132_42 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b5cedd6ce132_42 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_b5cedd6ce132_42, r "组织" k = some true := by
  simp [meets_b5cedd6ce132_42, List.all_eq_true, and_assoc]
example : meets_b5cedd6ce132_42 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b5cedd6ce132_42 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b5cedd6ce132_42 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_b5cedd6ce132_42 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_b5cedd6ce132_42 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第九条（节选）　及时研究
地方程序中的时间与方式要求
-/
def criteria_86cf78450574_9 : List String := ["及时"]
def meets_86cf78450574_9 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "研究" == some true &&
    (criteria_86cf78450574_9.all fun key => reviews "研究" key == some true)
theorem rule_86cf78450574_9 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_86cf78450574_9 a s e r = true ↔ a = true ∧ s = true ∧ e "研究" = some true ∧
    ∀ k ∈ criteria_86cf78450574_9, r "研究" k = some true := by
  simp [meets_86cf78450574_9, List.all_eq_true, and_assoc]
example : meets_86cf78450574_9 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_86cf78450574_9 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_86cf78450574_9 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_86cf78450574_9 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_86cf78450574_9 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十四条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_e18947a3f914_34 : List String := ["符合国家有关规定"]
def meets_e18947a3f914_34 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_e18947a3f914_34.all fun key => reviews "执行" key == some true)
theorem rule_e18947a3f914_34 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e18947a3f914_34 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_e18947a3f914_34, r "执行" k = some true := by
  simp [meets_e18947a3f914_34, List.all_eq_true, and_assoc]
example : meets_e18947a3f914_34 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e18947a3f914_34 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e18947a3f914_34 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_e18947a3f914_34 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_e18947a3f914_34 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十条（节选）　及时接受
地方程序中的时间与方式要求
-/
def criteria_e18947a3f914_40 : List String := ["及时"]
def meets_e18947a3f914_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "接受" == some true &&
    (criteria_e18947a3f914_40.all fun key => reviews "接受" key == some true)
theorem rule_e18947a3f914_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e18947a3f914_40 a s e r = true ↔ a = true ∧ s = true ∧ e "接受" = some true ∧
    ∀ k ∈ criteria_e18947a3f914_40, r "接受" k = some true := by
  simp [meets_e18947a3f914_40, List.all_eq_true, and_assoc]
example : meets_e18947a3f914_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e18947a3f914_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e18947a3f914_40 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_e18947a3f914_40 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_e18947a3f914_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
