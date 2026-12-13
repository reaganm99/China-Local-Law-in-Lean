import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十条（节选）　如实记录
地方程序中的时间与方式要求
-/
def criteria_b1f945b5241f_20 : List String := ["真实"]
def meets_b1f945b5241f_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "记录" == some true &&
    (criteria_b1f945b5241f_20.all fun key => reviews "记录" key == some true)
theorem rule_b1f945b5241f_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b1f945b5241f_20 a s e r = true ↔ a = true ∧ s = true ∧ e "记录" = some true ∧
    ∀ k ∈ criteria_b1f945b5241f_20, r "记录" k = some true := by
  simp [meets_b1f945b5241f_20, List.all_eq_true, and_assoc]
example : meets_b1f945b5241f_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b1f945b5241f_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b1f945b5241f_20 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_b1f945b5241f_20 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_b1f945b5241f_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_bfd7338bf585_20 : List String := ["面向社会"]
def meets_bfd7338bf585_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_bfd7338bf585_20.all fun key => reviews "公布" key == some true)
theorem rule_bfd7338bf585_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bfd7338bf585_20 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_bfd7338bf585_20, r "公布" k = some true := by
  simp [meets_bfd7338bf585_20, List.all_eq_true, and_assoc]
example : meets_bfd7338bf585_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bfd7338bf585_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bfd7338bf585_20 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_bfd7338bf585_20 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_bfd7338bf585_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十九条（节选）　及时组织
地方程序中的时间与方式要求
-/
def criteria_68dcd8146f67_19 : List String := ["及时"]
def meets_68dcd8146f67_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_68dcd8146f67_19.all fun key => reviews "组织" key == some true)
theorem rule_68dcd8146f67_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_68dcd8146f67_19 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_68dcd8146f67_19, r "组织" k = some true := by
  simp [meets_68dcd8146f67_19, List.all_eq_true, and_assoc]
example : meets_68dcd8146f67_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_68dcd8146f67_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_68dcd8146f67_19 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_68dcd8146f67_19 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_68dcd8146f67_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第四十三条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_918676760e8d_43 : List String := ["符合国家有关规定"]
def meets_918676760e8d_43 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_918676760e8d_43.all fun key => reviews "执行" key == some true)
theorem rule_918676760e8d_43 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_918676760e8d_43 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_918676760e8d_43, r "执行" k = some true := by
  simp [meets_918676760e8d_43, List.all_eq_true, and_assoc]
example : meets_918676760e8d_43 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_918676760e8d_43 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_918676760e8d_43 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_918676760e8d_43 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_918676760e8d_43 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十五条（节选）　及时处理
地方程序中的时间与方式要求
-/
def criteria_0bad8bc0616e_25 : List String := ["及时"]
def meets_0bad8bc0616e_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_0bad8bc0616e_25.all fun key => reviews "处理" key == some true)
theorem rule_0bad8bc0616e_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0bad8bc0616e_25 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_0bad8bc0616e_25, r "处理" k = some true := by
  simp [meets_0bad8bc0616e_25, List.all_eq_true, and_assoc]
example : meets_0bad8bc0616e_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0bad8bc0616e_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0bad8bc0616e_25 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0bad8bc0616e_25 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_0bad8bc0616e_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_dd381af9db56_30 : List String := ["在相应事项之前"]
def meets_dd381af9db56_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_dd381af9db56_30.all fun key => reviews "告知" key == some true)
theorem rule_dd381af9db56_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_dd381af9db56_30 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_dd381af9db56_30, r "告知" k = some true := by
  simp [meets_dd381af9db56_30, List.all_eq_true, and_assoc]
example : meets_dd381af9db56_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_dd381af9db56_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_dd381af9db56_30 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_dd381af9db56_30 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_dd381af9db56_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十五条（节选）　及时组织
地方程序中的时间与方式要求
-/
def criteria_8120980145dc_35 : List String := ["及时"]
def meets_8120980145dc_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_8120980145dc_35.all fun key => reviews "组织" key == some true)
theorem rule_8120980145dc_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8120980145dc_35 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_8120980145dc_35, r "组织" k = some true := by
  simp [meets_8120980145dc_35, List.all_eq_true, and_assoc]
example : meets_8120980145dc_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8120980145dc_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8120980145dc_35 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_8120980145dc_35 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_8120980145dc_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
