import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_78aeaaba71f9_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_78aeaaba71f9_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_78aeaaba71f9_2 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_78aeaaba71f9_2, h]
example : guidingRole_78aeaaba71f9_2 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_78aeaaba71f9_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_78aeaaba71f9_2 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三条（节选）　以人为本
地方工作方针中的主次和定位
-/
def guidingRole_9542cafb405c_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "人" with
  | some roles => roles.contains "根本"
  | none => false
theorem rule_9542cafb405c_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "人" = some xs) :
    guidingRole_9542cafb405c_3 w r = true ↔ "根本" ∈ xs := by simp [guidingRole_9542cafb405c_3, h]
example : guidingRole_9542cafb405c_3 2 (fun w k => if w == 2 && k == "人" then some ["根本"] else none) = true := by decide
example : guidingRole_9542cafb405c_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_9542cafb405c_3 2 (fun w _ => if w == 3 then some ["根本"] else none) = false := by decide

end LocalLaw.Supplement
