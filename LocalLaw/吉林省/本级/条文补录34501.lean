import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十三条（节选）　以集体活动为主
地方工作方针中的主次和定位
-/
def guidingRole_1ff4c66268bc_23 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "集体活动" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_1ff4c66268bc_23 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "集体活动" = some xs) :
    guidingRole_1ff4c66268bc_23 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_1ff4c66268bc_23, h]
example : guidingRole_1ff4c66268bc_23 2 (fun w k => if w == 2 && k == "集体活动" then some ["为主"] else none) = true := by decide
example : guidingRole_1ff4c66268bc_23 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_1ff4c66268bc_23 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_49e360636412_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_49e360636412_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_49e360636412_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_49e360636412_3, h]
example : guidingRole_49e360636412_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_49e360636412_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_49e360636412_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_016e878c4211_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_016e878c4211_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_016e878c4211_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_016e878c4211_3, h]
example : guidingRole_016e878c4211_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_016e878c4211_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_016e878c4211_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
