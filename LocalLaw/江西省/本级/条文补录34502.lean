import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_e318118f0e45_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_e318118f0e45_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_e318118f0e45_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_e318118f0e45_3, h]
example : guidingRole_e318118f0e45_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_e318118f0e45_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_e318118f0e45_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第二条（节选）　以爱国主义为核心
地方工作方针中的主次和定位
-/
def guidingRole_6946faa686b2_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "爱国主义" with
  | some roles => roles.contains "核心"
  | none => false
theorem rule_6946faa686b2_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "爱国主义" = some xs) :
    guidingRole_6946faa686b2_2 w r = true ↔ "核心" ∈ xs := by simp [guidingRole_6946faa686b2_2, h]
example : guidingRole_6946faa686b2_2 2 (fun w k => if w == 2 && k == "爱国主义" then some ["核心"] else none) = true := by decide
example : guidingRole_6946faa686b2_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_6946faa686b2_2 2 (fun w _ => if w == 3 then some ["核心"] else none) = false := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十四条（节选）　以集体活动为主
地方工作方针中的主次和定位
-/
def guidingRole_edbfb52739d6_14 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "集体活动" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_edbfb52739d6_14 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "集体活动" = some xs) :
    guidingRole_edbfb52739d6_14 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_edbfb52739d6_14, h]
example : guidingRole_edbfb52739d6_14 2 (fun w k => if w == 2 && k == "集体活动" then some ["为主"] else none) = true := by decide
example : guidingRole_edbfb52739d6_14 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_edbfb52739d6_14 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_06fceebdb4c2_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_06fceebdb4c2_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_06fceebdb4c2_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_06fceebdb4c2_3, h]
example : guidingRole_06fceebdb4c2_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_06fceebdb4c2_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_06fceebdb4c2_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_f06651661462_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_f06651661462_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_f06651661462_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_f06651661462_3, h]
example : guidingRole_f06651661462_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_f06651661462_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_f06651661462_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
