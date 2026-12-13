import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_2e27e3878e01_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_2e27e3878e01_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_2e27e3878e01_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_2e27e3878e01_3, h]
example : guidingRole_2e27e3878e01_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_2e27e3878e01_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_2e27e3878e01_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二条（节选）　以爱国主义为核心
地方工作方针中的主次和定位
-/
def guidingRole_0d8d622ac03a_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "爱国主义" with
  | some roles => roles.contains "核心"
  | none => false
theorem rule_0d8d622ac03a_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "爱国主义" = some xs) :
    guidingRole_0d8d622ac03a_2 w r = true ↔ "核心" ∈ xs := by simp [guidingRole_0d8d622ac03a_2, h]
example : guidingRole_0d8d622ac03a_2 2 (fun w k => if w == 2 && k == "爱国主义" then some ["核心"] else none) = true := by decide
example : guidingRole_0d8d622ac03a_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_0d8d622ac03a_2 2 (fun w _ => if w == 3 then some ["核心"] else none) = false := by decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_2d3f842df26e_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_2d3f842df26e_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_2d3f842df26e_2 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_2d3f842df26e_2, h]
example : guidingRole_2d3f842df26e_2 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_2d3f842df26e_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_2d3f842df26e_2 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
