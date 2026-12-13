import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_8de74ae6bae2_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_8de74ae6bae2_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_8de74ae6bae2_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_8de74ae6bae2_3, h]
example : guidingRole_8de74ae6bae2_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_8de74ae6bae2_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_8de74ae6bae2_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第三条（节选）　与经济建设协调发展
协作与治理中的角色分配
-/
def guidingRole_d12e171e09d9_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "经济建设" with
  | some roles => roles.contains "协调发展"
  | none => false
theorem rule_d12e171e09d9_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "经济建设" = some xs) :
    guidingRole_d12e171e09d9_3 w r = true ↔ "协调发展" ∈ xs := by simp [guidingRole_d12e171e09d9_3, h]
example : guidingRole_d12e171e09d9_3 2 (fun w k => if w == 2 && k == "经济建设" then some ["协调发展"] else none) = true := by decide
example : guidingRole_d12e171e09d9_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_d12e171e09d9_3 2 (fun w _ => if w == 3 then some ["协调发展"] else none) = false := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_84b20201eed3_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_84b20201eed3_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_84b20201eed3_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_84b20201eed3_2, h]
example : guidingRole_84b20201eed3_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_84b20201eed3_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_84b20201eed3_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第三条（节选）　全民参与
协作与治理中的角色分配
-/
def guidingRole_7c426a115fcb_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "全民" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_7c426a115fcb_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "全民" = some xs) :
    guidingRole_7c426a115fcb_3 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_7c426a115fcb_3, h]
example : guidingRole_7c426a115fcb_3 2 (fun w k => if w == 2 && k == "全民" then some ["参与"] else none) = true := by decide
example : guidingRole_7c426a115fcb_3 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_7c426a115fcb_3 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

end LocalLaw.Supplement
