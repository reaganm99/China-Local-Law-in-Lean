import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第三条（节选）　以爱国主义为核心
地方工作方针中的主次和定位
-/
def guidingRole_4bb9b6de2c35_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "爱国主义" with
  | some roles => roles.contains "核心"
  | none => false
theorem rule_4bb9b6de2c35_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "爱国主义" = some xs) :
    guidingRole_4bb9b6de2c35_3 w r = true ↔ "核心" ∈ xs := by simp [guidingRole_4bb9b6de2c35_3, h]
example : guidingRole_4bb9b6de2c35_3 2 (fun w k => if w == 2 && k == "爱国主义" then some ["核心"] else none) = true := by decide
example : guidingRole_4bb9b6de2c35_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_4bb9b6de2c35_3 2 (fun w _ => if w == 3 then some ["核心"] else none) = false := by decide

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第四条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_3d2631f4608e_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_3d2631f4608e_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_3d2631f4608e_4 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_3d2631f4608e_4, h]
example : guidingRole_3d2631f4608e_4 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_3d2631f4608e_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_3d2631f4608e_4 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_633c78c6f876_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_633c78c6f876_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_633c78c6f876_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_633c78c6f876_3, h]
example : guidingRole_633c78c6f876_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_633c78c6f876_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_633c78c6f876_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_56fc0a052800_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_56fc0a052800_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_56fc0a052800_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_56fc0a052800_3, h]
example : guidingRole_56fc0a052800_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_56fc0a052800_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_56fc0a052800_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
