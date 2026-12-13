import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_a57b32c2d1d4_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_a57b32c2d1d4_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_a57b32c2d1d4_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_a57b32c2d1d4_3, h]
example : guidingRole_a57b32c2d1d4_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_a57b32c2d1d4_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_a57b32c2d1d4_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三条（节选）　以保健为中心
地方工作方针中的主次和定位
-/
def guidingRole_e4c371b8f299_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "保健" with
  | some roles => roles.contains "中心"
  | none => false
theorem rule_e4c371b8f299_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "保健" = some xs) :
    guidingRole_e4c371b8f299_3 w r = true ↔ "中心" ∈ xs := by simp [guidingRole_e4c371b8f299_3, h]
example : guidingRole_e4c371b8f299_3 2 (fun w k => if w == 2 && k == "保健" then some ["中心"] else none) = true := by decide
example : guidingRole_e4c371b8f299_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_e4c371b8f299_3 2 (fun w _ => if w == 3 then some ["中心"] else none) = false := by decide

end LocalLaw.Supplement
