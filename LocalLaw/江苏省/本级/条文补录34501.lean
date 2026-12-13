import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二条（节选）　以爱国主义为核心
地方工作方针中的主次和定位
-/
def guidingRole_3954124550da_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "爱国主义" with
  | some roles => roles.contains "核心"
  | none => false
theorem rule_3954124550da_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "爱国主义" = some xs) :
    guidingRole_3954124550da_2 w r = true ↔ "核心" ∈ xs := by simp [guidingRole_3954124550da_2, h]
example : guidingRole_3954124550da_2 2 (fun w k => if w == 2 && k == "爱国主义" then some ["核心"] else none) = true := by decide
example : guidingRole_3954124550da_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_3954124550da_2 2 (fun w _ => if w == 3 then some ["核心"] else none) = false := by decide

end LocalLaw.Supplement
