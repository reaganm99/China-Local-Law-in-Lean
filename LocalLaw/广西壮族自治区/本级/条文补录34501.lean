import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二条（节选）　与经济建设协调发展
协作与治理中的角色分配
-/
def guidingRole_46bc5766f329_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "经济建设" with
  | some roles => roles.contains "协调发展"
  | none => false
theorem rule_46bc5766f329_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "经济建设" = some xs) :
    guidingRole_46bc5766f329_2 w r = true ↔ "协调发展" ∈ xs := by simp [guidingRole_46bc5766f329_2, h]
example : guidingRole_46bc5766f329_2 2 (fun w k => if w == 2 && k == "经济建设" then some ["协调发展"] else none) = true := by decide
example : guidingRole_46bc5766f329_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_46bc5766f329_2 2 (fun w _ => if w == 3 then some ["协调发展"] else none) = false := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_e77a4d17dba5_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_e77a4d17dba5_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_e77a4d17dba5_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_e77a4d17dba5_3, h]
example : guidingRole_e77a4d17dba5_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_e77a4d17dba5_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_e77a4d17dba5_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五条（节选）　政府负责
协作与治理中的角色分配
-/
def guidingRole_0e52eec342f2_5 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_0e52eec342f2_5 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_0e52eec342f2_5 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_0e52eec342f2_5, h]
example : guidingRole_0e52eec342f2_5 2 (fun w k => if w == 2 && k == "政府" then some ["负责"] else none) = true := by decide
example : guidingRole_0e52eec342f2_5 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_0e52eec342f2_5 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

end LocalLaw.Supplement
