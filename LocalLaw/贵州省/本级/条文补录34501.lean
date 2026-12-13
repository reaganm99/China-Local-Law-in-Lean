import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_4b702b7d787b_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_4b702b7d787b_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_4b702b7d787b_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_4b702b7d787b_3, h]
example : guidingRole_4b702b7d787b_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_4b702b7d787b_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_4b702b7d787b_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_26decd41d314_2 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_26decd41d314_2 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_26decd41d314_2 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_26decd41d314_2, h]
example : guidingRole_26decd41d314_2 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_26decd41d314_2 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_26decd41d314_2 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第七条（节选）　政府主导
协作与治理中的角色分配
-/
def guidingRole_0b7bbd2bd614_7 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "政府" with
  | some roles => roles.contains "主导"
  | none => false
theorem rule_0b7bbd2bd614_7 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "政府" = some xs) :
    guidingRole_0b7bbd2bd614_7 w r = true ↔ "主导" ∈ xs := by simp [guidingRole_0b7bbd2bd614_7, h]
example : guidingRole_0b7bbd2bd614_7 2 (fun w k => if w == 2 && k == "政府" then some ["主导"] else none) = true := by decide
example : guidingRole_0b7bbd2bd614_7 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_0b7bbd2bd614_7 2 (fun w _ => if w == 3 then some ["主导"] else none) = false := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_62ffca8ef43f_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_62ffca8ef43f_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_62ffca8ef43f_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_62ffca8ef43f_3, h]
example : guidingRole_62ffca8ef43f_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_62ffca8ef43f_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_62ffca8ef43f_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_46c6e8b741f1_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_46c6e8b741f1_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_46c6e8b741f1_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_46c6e8b741f1_3, h]
example : guidingRole_46c6e8b741f1_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_46c6e8b741f1_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_46c6e8b741f1_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
