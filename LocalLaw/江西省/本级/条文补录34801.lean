import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十九条（节选）　国家安全机关
办理机构的职能领域和组织类别
-/
def officeCapacity_a2d805f53855_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true)
theorem rule_a2d805f53855_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_a2d805f53855_39 body matter types area = false := by simp [officeCapacity_a2d805f53855_39, missing]
example : officeCapacity_a2d805f53855_39 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) = true := by decide
example : officeCapacity_a2d805f53855_39 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_a2d805f53855_39 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十一条（节选）　农业农村部门
办理机构的职能领域和组织类别
-/
def officeCapacity_57b3eac4a48f_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "农业农村" = some true)
theorem rule_57b3eac4a48f_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "农业农村" = none) :
    officeCapacity_57b3eac4a48f_11 body matter types area = false := by simp [officeCapacity_57b3eac4a48f_11, missing]
example : officeCapacity_57b3eac4a48f_11 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "农业农村")) = true := by decide
example : officeCapacity_57b3eac4a48f_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_57b3eac4a48f_11 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十五条（节选）　农业农村部门
办理机构的职能领域和组织类别
-/
def officeCapacity_57b3eac4a48f_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "农业农村" = some true)
theorem rule_57b3eac4a48f_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "农业农村" = none) :
    officeCapacity_57b3eac4a48f_15 body matter types area = false := by simp [officeCapacity_57b3eac4a48f_15, missing]
example : officeCapacity_57b3eac4a48f_15 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "农业农村")) = true := by decide
example : officeCapacity_57b3eac4a48f_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_57b3eac4a48f_15 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
