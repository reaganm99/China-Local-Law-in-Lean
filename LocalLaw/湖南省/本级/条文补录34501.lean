import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第三条（节选）　政府引导
协作与治理中的角色分配
-/
def guidingRole_3c4cde2b26c8_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "引导"
  | none => false
theorem rule_3c4cde2b26c8_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_3c4cde2b26c8_3 w r = true ↔ "引导" ∈ xs := by simp [guidingRole_3c4cde2b26c8_3, h]
example : guidingRole_3c4cde2b26c8_3 2 (fun w k => if w == 2 && k == "政府" then some ["引导"] else none) = true := by decide
example : guidingRole_3c4cde2b26c8_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_3c4cde2b26c8_3 2 (fun w _ => if w == 3 then some ["引导"] else none) = false := by decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第三条（节选）　公众参与
协作与治理中的角色分配
-/
def guidingRole_a23e6517915b_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "公众" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_a23e6517915b_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "公众" = some xs) :
    guidingRole_a23e6517915b_3 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_a23e6517915b_3, h]
example : guidingRole_a23e6517915b_3 2 (fun w k => if w == 2 && k == "公众" then some ["参与"] else none) = true := by decide
example : guidingRole_a23e6517915b_3 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_a23e6517915b_3 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_99c123dc9228_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_99c123dc9228_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_99c123dc9228_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_99c123dc9228_2, h]
example : guidingRole_99c123dc9228_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_99c123dc9228_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_99c123dc9228_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第一条（节选）　政府领导
协作与治理中的角色分配
-/
def guidingRole_e4035c4df3bb_1 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_e4035c4df3bb_1 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_e4035c4df3bb_1 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_e4035c4df3bb_1, h]
example : guidingRole_e4035c4df3bb_1 2 (fun w k => if w == 2 && k == "政府" then some ["领导"] else none) = true := by decide
example : guidingRole_e4035c4df3bb_1 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_e4035c4df3bb_1 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
