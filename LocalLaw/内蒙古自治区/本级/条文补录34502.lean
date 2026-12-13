import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三条（节选）　与经济建设协调发展
协作与治理中的角色分配
-/
def guidingRole_1ea174deb3c7_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "经济建设" with
  | some roles => roles.contains "协调发展"
  | none => false
theorem rule_1ea174deb3c7_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "经济建设" = some xs) :
    guidingRole_1ea174deb3c7_3 w r = true ↔ "协调发展" ∈ xs := by simp [guidingRole_1ea174deb3c7_3, h]
example : guidingRole_1ea174deb3c7_3 2 (fun w k => if w == 2 && k == "经济建设" then some ["协调发展"] else none) = true := by decide
example : guidingRole_1ea174deb3c7_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1ea174deb3c7_3 2 (fun w _ => if w == 3 then some ["协调发展"] else none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_54f2369f4c56_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_54f2369f4c56_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_54f2369f4c56_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_54f2369f4c56_3, h]
example : guidingRole_54f2369f4c56_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_54f2369f4c56_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_54f2369f4c56_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_d6f02c8458f9_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_d6f02c8458f9_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_d6f02c8458f9_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_d6f02c8458f9_3, h]
example : guidingRole_d6f02c8458f9_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_d6f02c8458f9_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_d6f02c8458f9_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
