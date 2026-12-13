import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_869e5ca53212_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_869e5ca53212_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_869e5ca53212_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_869e5ca53212_3, h]
example : guidingRole_869e5ca53212_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_869e5ca53212_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_869e5ca53212_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_5b45c14116b7_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_5b45c14116b7_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_5b45c14116b7_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_5b45c14116b7_3, h]
example : guidingRole_5b45c14116b7_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_5b45c14116b7_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_5b45c14116b7_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
