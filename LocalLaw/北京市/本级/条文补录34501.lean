import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二条（节选）　与经济建设协调发展
协作与治理中的角色分配
-/
def guidingRole_233cc09763ac_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "经济建设" with
  | some roles => roles.contains "协调发展"
  | none => false
theorem rule_233cc09763ac_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "经济建设" = some xs) :
    guidingRole_233cc09763ac_2 w r = true ↔ "协调发展" ∈ xs := by simp [guidingRole_233cc09763ac_2, h]
example : guidingRole_233cc09763ac_2 2 (fun w k => if w == 2 && k == "经济建设" then some ["协调发展"] else none) = true := by decide
example : guidingRole_233cc09763ac_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_233cc09763ac_2 2 (fun w _ => if w == 3 then some ["协调发展"] else none) = false := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第三条（节选）　坚持党的领导
协作与治理中的角色分配
-/
def guidingRole_51829f9577e9_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_51829f9577e9_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "党" = some xs) :
    guidingRole_51829f9577e9_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_51829f9577e9_3, h]
example : guidingRole_51829f9577e9_3 2 (fun w k => if w == 2 && k == "党" then some ["领导"] else none) = true := by decide
example : guidingRole_51829f9577e9_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_51829f9577e9_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
