import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_52d9ef2a5f71_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_52d9ef2a5f71_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_52d9ef2a5f71_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_52d9ef2a5f71_2, h]
example : guidingRole_52d9ef2a5f71_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_52d9ef2a5f71_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_52d9ef2a5f71_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_bdb3d05b3392_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_bdb3d05b3392_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_bdb3d05b3392_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_bdb3d05b3392_3, h]
example : guidingRole_bdb3d05b3392_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_bdb3d05b3392_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_bdb3d05b3392_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第四条（节选）　群众参与
协作与治理中的角色分配
-/
def guidingRole_ac633ebc2004_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "群众" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_ac633ebc2004_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "群众" = some xs) :
    guidingRole_ac633ebc2004_4 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_ac633ebc2004_4, h]
example : guidingRole_ac633ebc2004_4 2 (fun w k => if w == 2 && k == "群众" then some ["参与"] else none) = true := by decide
example : guidingRole_ac633ebc2004_4 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_ac633ebc2004_4 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

end LocalLaw.Supplement
