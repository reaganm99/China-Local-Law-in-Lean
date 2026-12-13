import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三条（节选）　企业负责
协作与治理中的角色分配
-/
def guidingRole_f641ea2e23fc_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "企业" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_f641ea2e23fc_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "企业" = some xs) :
    guidingRole_f641ea2e23fc_3 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_f641ea2e23fc_3, h]
example : guidingRole_f641ea2e23fc_3 2 (fun w k => if w == 2 && k == "企业" then some ["负责"] else none) = true := by decide
example : guidingRole_f641ea2e23fc_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_f641ea2e23fc_3 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第四条（节选）　社会参与
协作与治理中的角色分配
-/
def guidingRole_43547675e9f6_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "社会" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_43547675e9f6_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "社会" = some xs) :
    guidingRole_43547675e9f6_4 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_43547675e9f6_4, h]
example : guidingRole_43547675e9f6_4 2 (fun w k => if w == 2 && k == "社会" then some ["参与"] else none) = true := by decide
example : guidingRole_43547675e9f6_4 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_43547675e9f6_4 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_57076d6f3e8a_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_57076d6f3e8a_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_57076d6f3e8a_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_57076d6f3e8a_3, h]
example : guidingRole_57076d6f3e8a_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_57076d6f3e8a_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_57076d6f3e8a_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
