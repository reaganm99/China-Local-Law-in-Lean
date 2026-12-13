import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_4a0f2003a56d_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_4a0f2003a56d_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_4a0f2003a56d_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_4a0f2003a56d_2, h]
example : guidingRole_4a0f2003a56d_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_4a0f2003a56d_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_4a0f2003a56d_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_491f1fac0240_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_491f1fac0240_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_491f1fac0240_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_491f1fac0240_3, h]
example : guidingRole_491f1fac0240_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_491f1fac0240_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_491f1fac0240_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三条（节选）　企业负责
协作与治理中的角色分配
-/
def guidingRole_536d3066d874_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "企业" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_536d3066d874_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "企业" = some xs) :
    guidingRole_536d3066d874_3 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_536d3066d874_3, h]
example : guidingRole_536d3066d874_3 2 (fun w k => if w == 2 && k == "企业" then some ["负责"] else none) = true := by decide
example : guidingRole_536d3066d874_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_536d3066d874_3 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

end LocalLaw.Supplement
