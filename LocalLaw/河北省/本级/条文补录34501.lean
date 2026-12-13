import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二条（节选）　与城市建设相结合
协作与治理中的角色分配
-/
def guidingRole_028a31227bda_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "城市建设" with
  | some roles => roles.contains "相结合"
  | none => false
theorem rule_028a31227bda_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "城市建设" = some xs) :
    guidingRole_028a31227bda_2 w r = true ↔ "相结合" ∈ xs := by simp [guidingRole_028a31227bda_2, h]
example : guidingRole_028a31227bda_2 2 (fun w k => if w == 2 && k == "城市建设" then some ["相结合"] else none) = true := by decide
example : guidingRole_028a31227bda_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_028a31227bda_2 2 (fun w _ => if w == 3 then some ["相结合"] else none) = false := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_e6db9c955604_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_e6db9c955604_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_e6db9c955604_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_e6db9c955604_3, h]
example : guidingRole_e6db9c955604_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_e6db9c955604_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_e6db9c955604_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第四条（节选）　部门协作
协作与治理中的角色分配
-/
def guidingRole_b40629d06a8d_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "部门" with
  | some roles => roles.contains "协作"
  | none => false
theorem rule_b40629d06a8d_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "部门" = some xs) :
    guidingRole_b40629d06a8d_4 w r = true ↔ "协作" ∈ xs := by simp [guidingRole_b40629d06a8d_4, h]
example : guidingRole_b40629d06a8d_4 2 (fun w k => if w == 2 && k == "部门" then some ["协作"] else none) = true := by decide
example : guidingRole_b40629d06a8d_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_b40629d06a8d_4 2 (fun w _ => if w == 3 then some ["协作"] else none) = false := by decide

end LocalLaw.Supplement
