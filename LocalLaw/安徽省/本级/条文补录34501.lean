import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_69b69d4a2061_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_69b69d4a2061_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_69b69d4a2061_2 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_69b69d4a2061_2, h]
example : guidingRole_69b69d4a2061_2 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_69b69d4a2061_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_69b69d4a2061_2 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_60c97001bf12_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_60c97001bf12_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_60c97001bf12_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_60c97001bf12_3, h]
example : guidingRole_60c97001bf12_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_60c97001bf12_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_60c97001bf12_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
