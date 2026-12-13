import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_aa4864d0c08a_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_aa4864d0c08a_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_aa4864d0c08a_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_aa4864d0c08a_3, h]
example : guidingRole_aa4864d0c08a_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_aa4864d0c08a_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_aa4864d0c08a_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_4d4f4eb0ccae_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_4d4f4eb0ccae_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_4d4f4eb0ccae_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_4d4f4eb0ccae_2, h]
example : guidingRole_4d4f4eb0ccae_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_4d4f4eb0ccae_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_4d4f4eb0ccae_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第三条（节选）　政府引导
协作与治理中的角色分配
-/
def guidingRole_353f3def5c6e_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "引导"
  | none => false
theorem rule_353f3def5c6e_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_353f3def5c6e_3 w r = true ↔ "引导" ∈ xs := by simp [guidingRole_353f3def5c6e_3, h]
example : guidingRole_353f3def5c6e_3 2 (fun w k => if w == 2 && k == "政府" then some ["引导"] else none) = true := by decide
example : guidingRole_353f3def5c6e_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_353f3def5c6e_3 2 (fun w _ => if w == 3 then some ["引导"] else none) = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三条（节选）　全民参与
协作与治理中的角色分配
-/
def guidingRole_c3ed34ecc74f_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "全民" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_c3ed34ecc74f_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "全民" = some xs) :
    guidingRole_c3ed34ecc74f_3 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_c3ed34ecc74f_3, h]
example : guidingRole_c3ed34ecc74f_3 2 (fun w k => if w == 2 && k == "全民" then some ["参与"] else none) = true := by decide
example : guidingRole_c3ed34ecc74f_3 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_c3ed34ecc74f_3 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_a825328a09d5_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_a825328a09d5_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_a825328a09d5_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_a825328a09d5_2, h]
example : guidingRole_a825328a09d5_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_a825328a09d5_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_a825328a09d5_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
