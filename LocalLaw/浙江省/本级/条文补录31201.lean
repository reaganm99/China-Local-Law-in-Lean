import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十五条（节选）　书面答复
地方程序中的时间与方式要求
-/
def criteria_c378060d1ceb_55 : List String := ["书面形式"]
def meets_c378060d1ceb_55 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "答复" == some true &&
    (criteria_c378060d1ceb_55.all fun key => reviews "答复" key == some true)
theorem rule_c378060d1ceb_55 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c378060d1ceb_55 a s e r = true ↔ a = true ∧ s = true ∧ e "答复" = some true ∧
    ∀ k ∈ criteria_c378060d1ceb_55, r "答复" k = some true := by
  simp [meets_c378060d1ceb_55, List.all_eq_true, and_assoc]
example : meets_c378060d1ceb_55 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c378060d1ceb_55 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c378060d1ceb_55 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_c378060d1ceb_55 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_c378060d1ceb_55 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第七条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_e17812b3f9ad_7 : List String := ["法律依据"]
def meets_e17812b3f9ad_7 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_e17812b3f9ad_7.all fun key => reviews "实行" key == some true)
theorem rule_e17812b3f9ad_7 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e17812b3f9ad_7 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_e17812b3f9ad_7, r "实行" k = some true := by
  simp [meets_e17812b3f9ad_7, List.all_eq_true, and_assoc]
example : meets_e17812b3f9ad_7 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e17812b3f9ad_7 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e17812b3f9ad_7 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_e17812b3f9ad_7 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_e17812b3f9ad_7 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十一条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_8466f6c8c5a3_71 : List String := ["法律依据"]
def meets_8466f6c8c5a3_71 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_8466f6c8c5a3_71.all fun key => reviews "实行" key == some true)
theorem rule_8466f6c8c5a3_71 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8466f6c8c5a3_71 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_8466f6c8c5a3_71, r "实行" k = some true := by
  simp [meets_8466f6c8c5a3_71, List.all_eq_true, and_assoc]
example : meets_8466f6c8c5a3_71 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8466f6c8c5a3_71 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8466f6c8c5a3_71 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_8466f6c8c5a3_71 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_8466f6c8c5a3_71 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第二十一条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_78ffd45f68da_21 : List String := ["在相应事项之前"]
def meets_78ffd45f68da_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_78ffd45f68da_21.all fun key => reviews "告知" key == some true)
theorem rule_78ffd45f68da_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_78ffd45f68da_21 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_78ffd45f68da_21, r "告知" k = some true := by
  simp [meets_78ffd45f68da_21, List.all_eq_true, and_assoc]
example : meets_78ffd45f68da_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_78ffd45f68da_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_78ffd45f68da_21 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_78ffd45f68da_21 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_78ffd45f68da_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十四条（节选）　依法登记
地方分句中的行为和依据核对
-/
def criteria_92bb65534183_14 : List String := ["法律依据"]
def meets_92bb65534183_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "登记" == some true &&
    (criteria_92bb65534183_14.all fun key => reviews "登记" key == some true)
theorem rule_92bb65534183_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_92bb65534183_14 a s e r = true ↔ a = true ∧ s = true ∧ e "登记" = some true ∧
    ∀ k ∈ criteria_92bb65534183_14, r "登记" k = some true := by
  simp [meets_92bb65534183_14, List.all_eq_true, and_assoc]
example : meets_92bb65534183_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_92bb65534183_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_92bb65534183_14 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_92bb65534183_14 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_92bb65534183_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十九条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_c27d52a2c860_39 : List String := ["符合国家有关规定"]
def meets_c27d52a2c860_39 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_c27d52a2c860_39.all fun key => reviews "执行" key == some true)
theorem rule_c27d52a2c860_39 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c27d52a2c860_39 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_c27d52a2c860_39, r "执行" k = some true := by
  simp [meets_c27d52a2c860_39, List.all_eq_true, and_assoc]
example : meets_c27d52a2c860_39 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c27d52a2c860_39 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c27d52a2c860_39 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_c27d52a2c860_39 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_c27d52a2c860_39 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十二条（节选）　如实告知
地方程序中的时间与方式要求
-/
def criteria_c27d52a2c860_42 : List String := ["真实"]
def meets_c27d52a2c860_42 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_c27d52a2c860_42.all fun key => reviews "告知" key == some true)
theorem rule_c27d52a2c860_42 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c27d52a2c860_42 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_c27d52a2c860_42, r "告知" k = some true := by
  simp [meets_c27d52a2c860_42, List.all_eq_true, and_assoc]
example : meets_c27d52a2c860_42 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c27d52a2c860_42 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c27d52a2c860_42 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_c27d52a2c860_42 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_c27d52a2c860_42 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
