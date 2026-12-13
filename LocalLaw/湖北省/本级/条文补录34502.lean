import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四条（节选）　全民参与
协作与治理中的角色分配
-/
def guidingRole_34a2ba448c9c_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "全民" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_34a2ba448c9c_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "全民" = some xs) :
    guidingRole_34a2ba448c9c_4 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_34a2ba448c9c_4, h]
example : guidingRole_34a2ba448c9c_4 2 (fun w k => if w == 2 && k == "全民" then some ["参与"] else none) = true := by decide
example : guidingRole_34a2ba448c9c_4 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_34a2ba448c9c_4 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三条（节选）　企业负责
协作与治理中的角色分配
-/
def guidingRole_1b9e4bea41df_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "企业" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_1b9e4bea41df_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "企业" = some xs) :
    guidingRole_1b9e4bea41df_3 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_1b9e4bea41df_3, h]
example : guidingRole_1b9e4bea41df_3 2 (fun w k => if w == 2 && k == "企业" then some ["负责"] else none) = true := by decide
example : guidingRole_1b9e4bea41df_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1b9e4bea41df_3 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_968c326561c4_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_968c326561c4_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_968c326561c4_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_968c326561c4_2, h]
example : guidingRole_968c326561c4_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_968c326561c4_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_968c326561c4_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十二条（节选）　部门配合
协作与治理中的角色分配
-/
def guidingRole_cfc90dae5a2f_12 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "部门" with
  | some roles => roles.contains "配合"
  | none => false
theorem rule_cfc90dae5a2f_12 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "部门" = some xs) :
    guidingRole_cfc90dae5a2f_12 w r = true ↔ "配合" ∈ xs := by simp [guidingRole_cfc90dae5a2f_12, h]
example : guidingRole_cfc90dae5a2f_12 2 (fun w k => if w == 2 && k == "部门" then some ["配合"] else none) = true := by decide
example : guidingRole_cfc90dae5a2f_12 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_cfc90dae5a2f_12 2 (fun w _ => if w == 3 then some ["配合"] else none) = false := by decide

end LocalLaw.Supplement
