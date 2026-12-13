import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_cb1dedc137d1_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_cb1dedc137d1_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_cb1dedc137d1_2 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_cb1dedc137d1_2, h]
example : guidingRole_cb1dedc137d1_2 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_cb1dedc137d1_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_cb1dedc137d1_2 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_cdf282c000bd_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_cdf282c000bd_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_cdf282c000bd_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_cdf282c000bd_3, h]
example : guidingRole_cdf282c000bd_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_cdf282c000bd_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_cdf282c000bd_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_7241dc953955_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_7241dc953955_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_7241dc953955_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_7241dc953955_3, h]
example : guidingRole_7241dc953955_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_7241dc953955_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_7241dc953955_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
