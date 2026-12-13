import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_63e1be03f22c_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_63e1be03f22c_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_63e1be03f22c_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_63e1be03f22c_3, h]
example : guidingRole_63e1be03f22c_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_63e1be03f22c_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_63e1be03f22c_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第六条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_3daff42bd4b6_6 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_3daff42bd4b6_6 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_3daff42bd4b6_6 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_3daff42bd4b6_6, h]
example : guidingRole_3daff42bd4b6_6 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_3daff42bd4b6_6 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_3daff42bd4b6_6 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三条（节选）　以人为本
地方工作方针中的主次和定位
-/
def guidingRole_be94c747ad50_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "人" with
  | some roles => roles.contains "根本"
  | none => false
theorem rule_be94c747ad50_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "人" = some xs) :
    guidingRole_be94c747ad50_3 w r = true ↔ "根本" ∈ xs := by simp [guidingRole_be94c747ad50_3, h]
example : guidingRole_be94c747ad50_3 2 (fun w k => if w == 2 && k == "人" then some ["根本"] else none) = true := by decide
example : guidingRole_be94c747ad50_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_be94c747ad50_3 2 (fun w _ => if w == 3 then some ["根本"] else none) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三条（节选）　预防为主
地方工作方针中的主次和定位
-/
def guidingRole_2931ddd6b3a4_3 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "预防" with
  | some roles => roles.contains "为主"
  | none => false
theorem rule_2931ddd6b3a4_3 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "预防" = some xs) :
    guidingRole_2931ddd6b3a4_3 w r = true ↔ "为主" ∈ xs := by simp [guidingRole_2931ddd6b3a4_3, h]
example : guidingRole_2931ddd6b3a4_3 2 (fun w k => if w == 2 && k == "预防" then some ["为主"] else none) = true := by decide
example : guidingRole_2931ddd6b3a4_3 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_2931ddd6b3a4_3 2 (fun w _ => if w == 3 then some ["为主"] else none) = false := by decide

end LocalLaw.Supplement
