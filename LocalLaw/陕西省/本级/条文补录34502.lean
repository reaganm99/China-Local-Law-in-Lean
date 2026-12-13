import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十一条（节选）　以集体活动为主
地方工作方针中的主次和定位
-/
def guidingRole_b2b4f1052571_21 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "集体活动" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_b2b4f1052571_21 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "集体活动" = some xs) :
    guidingRole_b2b4f1052571_21 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_b2b4f1052571_21, h]
example : guidingRole_b2b4f1052571_21 2 (fun w k => if w == 2 && k == "集体活动" then some ["为主"] else none) = true := by decide
example : guidingRole_b2b4f1052571_21 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_b2b4f1052571_21 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_9bcc500c60e1_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_9bcc500c60e1_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_9bcc500c60e1_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_9bcc500c60e1_3, h]
example : guidingRole_9bcc500c60e1_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_9bcc500c60e1_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_9bcc500c60e1_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_22c99d627fbe_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_22c99d627fbe_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_22c99d627fbe_4 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_22c99d627fbe_4, h]
example : guidingRole_22c99d627fbe_4 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_22c99d627fbe_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_22c99d627fbe_4 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_8aee92e0b832_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_8aee92e0b832_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_8aee92e0b832_4 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_8aee92e0b832_4, h]
example : guidingRole_8aee92e0b832_4 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_8aee92e0b832_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_8aee92e0b832_4 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三条（节选）　安全第一
地方工作方针中的主次和定位
-/
def guidingRole_66410aa3f088_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "安全" with
  | some roles => roles.contains "第一"
  | none => false
theorem rule_66410aa3f088_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "安全" = some xs) :
    guidingRole_66410aa3f088_3 w r = true ↔ "第一" ∈ xs := by simp [guidingRole_66410aa3f088_3, h]
example : guidingRole_66410aa3f088_3 2 (fun w k => if w == 2 && k == "安全" then some ["第一"] else none) = true := by decide
example : guidingRole_66410aa3f088_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_66410aa3f088_3 2 (fun w _ => if w == 3 then some ["第一"] else none) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_c71534bd0c83_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_c71534bd0c83_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_c71534bd0c83_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_c71534bd0c83_3, h]
example : guidingRole_c71534bd0c83_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_c71534bd0c83_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_c71534bd0c83_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
