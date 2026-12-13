import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第六条（节选）　以爱国主义为核心
地方工作方针中的主次和定位
-/
def guidingRole_1c798feebd99_6 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "爱国主义" with
  | some roles => roles.contains "核心"
  | none => false
theorem rule_1c798feebd99_6 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "爱国主义" = some xs) :
    guidingRole_1c798feebd99_6 w r = true ↔ "核心" ∈ xs := by simp [guidingRole_1c798feebd99_6, h]
example : guidingRole_1c798feebd99_6 2 (fun w k => if w == 2 && k == "爱国主义" then some ["核心"] else none) = true := by decide
example : guidingRole_1c798feebd99_6 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1c798feebd99_6 2 (fun w _ => if w == 3 then some ["核心"] else none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_1465f11e94df_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_1465f11e94df_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_1465f11e94df_2 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_1465f11e94df_2, h]
example : guidingRole_1465f11e94df_2 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_1465f11e94df_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1465f11e94df_2 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_462d6246078b_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_462d6246078b_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_462d6246078b_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_462d6246078b_3, h]
example : guidingRole_462d6246078b_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_462d6246078b_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_462d6246078b_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
