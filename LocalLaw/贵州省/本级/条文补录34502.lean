import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_a29264758ec6_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_a29264758ec6_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_a29264758ec6_4 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_a29264758ec6_4, h]
example : guidingRole_a29264758ec6_4 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_a29264758ec6_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_a29264758ec6_4 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_ac5a545a3520_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_ac5a545a3520_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_ac5a545a3520_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_ac5a545a3520_3, h]
example : guidingRole_ac5a545a3520_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_ac5a545a3520_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_ac5a545a3520_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第三条（节选）　保护优先
地方工作方针中的主次和定位
-/
def guidingRole_41498039b0bb_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "保护" with
  | some roles => roles.contains "优先"
  | none => false
theorem rule_41498039b0bb_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "保护" = some xs) :
    guidingRole_41498039b0bb_3 w r = true ↔ "优先" ∈ xs := by simp [guidingRole_41498039b0bb_3, h]
example : guidingRole_41498039b0bb_3 2 (fun w k => if w == 2 && k == "保护" then some ["优先"] else none) = true := by decide
example : guidingRole_41498039b0bb_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_41498039b0bb_3 2 (fun w _ => if w == 3 then some ["优先"] else none) = false := by decide

end LocalLaw.Supplement
