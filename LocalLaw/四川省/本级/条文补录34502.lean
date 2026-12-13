import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三条（节选）　政府负责
协作与治理中的角色分配
-/
def guidingRole_2734ba00ba2a_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_2734ba00ba2a_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_2734ba00ba2a_3 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_2734ba00ba2a_3, h]
example : guidingRole_2734ba00ba2a_3 2 (fun w k => if w == 2 && k == "政府" then some ["负责"] else none) = true := by decide
example : guidingRole_2734ba00ba2a_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_2734ba00ba2a_3 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_426e0aff018a_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_426e0aff018a_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_426e0aff018a_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_426e0aff018a_3, h]
example : guidingRole_426e0aff018a_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_426e0aff018a_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_426e0aff018a_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
