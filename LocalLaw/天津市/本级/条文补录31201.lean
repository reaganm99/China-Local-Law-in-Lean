import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十五条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_9b878f7b56ad_35 : List String := ["面向社会"]
def meets_9b878f7b56ad_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_9b878f7b56ad_35.all fun key => reviews "公布" key == some true)
theorem rule_9b878f7b56ad_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9b878f7b56ad_35 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_9b878f7b56ad_35, r "公布" k = some true := by
  simp [meets_9b878f7b56ad_35, List.all_eq_true, and_assoc]
example : meets_9b878f7b56ad_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9b878f7b56ad_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9b878f7b56ad_35 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_9b878f7b56ad_35 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_9b878f7b56ad_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十四条（节选）　依法订立
地方分句中的行为和依据核对
-/
def criteria_4b0d181c5d4e_14 : List String := ["法律依据"]
def meets_4b0d181c5d4e_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "订立" == some true &&
    (criteria_4b0d181c5d4e_14.all fun key => reviews "订立" key == some true)
theorem rule_4b0d181c5d4e_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4b0d181c5d4e_14 a s e r = true ↔ a = true ∧ s = true ∧ e "订立" = some true ∧
    ∀ k ∈ criteria_4b0d181c5d4e_14, r "订立" k = some true := by
  simp [meets_4b0d181c5d4e_14, List.all_eq_true, and_assoc]
example : meets_4b0d181c5d4e_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4b0d181c5d4e_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4b0d181c5d4e_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_4b0d181c5d4e_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_4b0d181c5d4e_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十五条（节选）　依法完善
地方分句中的行为和依据核对
-/
def criteria_cde4d7109e23_25 : List String := ["法律依据"]
def meets_cde4d7109e23_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "完善" == some true &&
    (criteria_cde4d7109e23_25.all fun key => reviews "完善" key == some true)
theorem rule_cde4d7109e23_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cde4d7109e23_25 a s e r = true ↔ a = true ∧ s = true ∧ e "完善" = some true ∧
    ∀ k ∈ criteria_cde4d7109e23_25, r "完善" k = some true := by
  simp [meets_cde4d7109e23_25, List.all_eq_true, and_assoc]
example : meets_cde4d7109e23_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cde4d7109e23_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cde4d7109e23_25 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_cde4d7109e23_25 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_cde4d7109e23_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十六条（节选）　向社会公告
地方程序中的时间与方式要求
-/
def criteria_b53dc4842997_16 : List String := ["面向社会"]
def meets_b53dc4842997_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公告" == some true &&
    (criteria_b53dc4842997_16.all fun key => reviews "公告" key == some true)
theorem rule_b53dc4842997_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b53dc4842997_16 a s e r = true ↔ a = true ∧ s = true ∧ e "公告" = some true ∧
    ∀ k ∈ criteria_b53dc4842997_16, r "公告" k = some true := by
  simp [meets_b53dc4842997_16, List.all_eq_true, and_assoc]
example : meets_b53dc4842997_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b53dc4842997_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b53dc4842997_16 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_b53dc4842997_16 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_b53dc4842997_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十四条（节选）　及时受理
地方程序中的时间与方式要求
-/
def criteria_e3984df81cb9_74 : List String := ["及时"]
def meets_e3984df81cb9_74 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "受理" == some true &&
    (criteria_e3984df81cb9_74.all fun key => reviews "受理" key == some true)
theorem rule_e3984df81cb9_74 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e3984df81cb9_74 a s e r = true ↔ a = true ∧ s = true ∧ e "受理" = some true ∧
    ∀ k ∈ criteria_e3984df81cb9_74, r "受理" k = some true := by
  simp [meets_e3984df81cb9_74, List.all_eq_true, and_assoc]
example : meets_e3984df81cb9_74 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e3984df81cb9_74 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e3984df81cb9_74 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_e3984df81cb9_74 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_e3984df81cb9_74 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第八条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_2aa8d306f41a_8 : List String := ["及时"]
def meets_2aa8d306f41a_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_2aa8d306f41a_8.all fun key => reviews "通报" key == some true)
theorem rule_2aa8d306f41a_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2aa8d306f41a_8 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_2aa8d306f41a_8, r "通报" k = some true := by
  simp [meets_2aa8d306f41a_8, List.all_eq_true, and_assoc]
example : meets_2aa8d306f41a_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2aa8d306f41a_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2aa8d306f41a_8 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2aa8d306f41a_8 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_2aa8d306f41a_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十六条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_82fe368a224f_36 : List String := ["符合国家有关规定"]
def meets_82fe368a224f_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_82fe368a224f_36.all fun key => reviews "执行" key == some true)
theorem rule_82fe368a224f_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_82fe368a224f_36 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_82fe368a224f_36, r "执行" k = some true := by
  simp [meets_82fe368a224f_36, List.all_eq_true, and_assoc]
example : meets_82fe368a224f_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_82fe368a224f_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_82fe368a224f_36 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_82fe368a224f_36 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_82fe368a224f_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
