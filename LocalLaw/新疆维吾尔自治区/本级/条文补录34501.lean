import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第四条（节选）　坚持党的领导
协作与治理中的角色分配
-/
def guidingRole_0f91cdb3f4e2_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_0f91cdb3f4e2_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "党" = some xs) :
    guidingRole_0f91cdb3f4e2_4 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_0f91cdb3f4e2_4, h]
example : guidingRole_0f91cdb3f4e2_4 2 (fun w k => if w == 2 && k == "党" then some ["领导"] else none) = true := by decide
example : guidingRole_0f91cdb3f4e2_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_0f91cdb3f4e2_4 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三条（节选）　与经济建设协调发展
协作与治理中的角色分配
-/
def guidingRole_5696afbbb09f_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "经济建设" with
  | some roles => roles.contains "协调发展"
  | none => false
theorem rule_5696afbbb09f_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "经济建设" = some xs) :
    guidingRole_5696afbbb09f_3 w r = true ↔ "协调发展" ∈ xs := by simp [guidingRole_5696afbbb09f_3, h]
example : guidingRole_5696afbbb09f_3 2 (fun w k => if w == 2 && k == "经济建设" then some ["协调发展"] else none) = true := by decide
example : guidingRole_5696afbbb09f_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_5696afbbb09f_3 2 (fun w _ => if w == 3 then some ["协调发展"] else none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四条（节选）　全民参与
协作与治理中的角色分配
-/
def guidingRole_e68acf1bd3be_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "全民" with
  | some roles => roles.contains "参与"
  | none => false
theorem rule_e68acf1bd3be_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "全民" = some xs) :
    guidingRole_e68acf1bd3be_4 w r = true ↔ "参与" ∈ xs := by simp [guidingRole_e68acf1bd3be_4, h]
example : guidingRole_e68acf1bd3be_4 2 (fun w k => if w == 2 && k == "全民" then some ["参与"] else none) = true := by decide
example : guidingRole_e68acf1bd3be_4 2 (fun _ _ => some ["主导"]) = false := by decide
example : guidingRole_e68acf1bd3be_4 2 (fun w _ => if w == 3 then some ["参与"] else none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_3eae60db6476_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_3eae60db6476_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_3eae60db6476_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_3eae60db6476_3, h]
example : guidingRole_3eae60db6476_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_3eae60db6476_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_3eae60db6476_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_4d2536d2ddb1_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_4d2536d2ddb1_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_4d2536d2ddb1_3 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_4d2536d2ddb1_3, h]
example : guidingRole_4d2536d2ddb1_3 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_4d2536d2ddb1_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_4d2536d2ddb1_3 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第四条（节选）　坚持中国共产党的领导
协作与治理中的角色分配
-/
def guidingRole_fc88c3d63b66_4 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "中国共产党" with
  | some roles => roles.contains "领导"
  | none => false
theorem rule_fc88c3d63b66_4 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "中国共产党" = some xs) :
    guidingRole_fc88c3d63b66_4 w r = true ↔ "领导" ∈ xs := by simp [guidingRole_fc88c3d63b66_4, h]
example : guidingRole_fc88c3d63b66_4 2 (fun w k => if w == 2 && k == "中国共产党" then some ["领导"] else none) = true := by decide
example : guidingRole_fc88c3d63b66_4 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_fc88c3d63b66_4 2 (fun w _ => if w == 3 then some ["领导"] else none) = false := by decide

end LocalLaw.Supplement
