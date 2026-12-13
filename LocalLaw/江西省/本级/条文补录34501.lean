import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_1e6ac418b375_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_1e6ac418b375_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_1e6ac418b375_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_1e6ac418b375_3, h]
example : guidingRole_1e6ac418b375_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_1e6ac418b375_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1e6ac418b375_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三条（节选）　政府主导
协作与治理中的角色分配
-/
def guidingRole_bbfd0346473f_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "主导"
  | none => false
theorem rule_bbfd0346473f_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_bbfd0346473f_3 w r = true ↔ "主导" ∈ xs := by simp [guidingRole_bbfd0346473f_3, h]
example : guidingRole_bbfd0346473f_3 2 (fun w k => if w == 2 && k == "政府" then some ["主导"] else none) = true := by decide
example : guidingRole_bbfd0346473f_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_bbfd0346473f_3 2 (fun w _ => if w == 3 then some ["主导"] else none) = false := by decide

end LocalLaw.Supplement
