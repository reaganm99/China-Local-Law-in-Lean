import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第三条（节选）　坚持党的领导
协作与治理中的角色分配
-/
def guidingRole_845ea936d5af_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_845ea936d5af_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "党" = some xs) :
    guidingRole_845ea936d5af_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_845ea936d5af_3, h]
example : guidingRole_845ea936d5af_3 2 (fun w k => if w == 2 && k == "党" then some ["领导"] else none) = true := by decide
example : guidingRole_845ea936d5af_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_845ea936d5af_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
