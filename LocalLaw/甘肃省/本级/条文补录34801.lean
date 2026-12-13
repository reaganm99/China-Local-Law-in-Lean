import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第十一条（节选）　国防教育领导机构
办理机构的职能领域和组织类别
-/
def officeCapacity_4bb9b6de2c35_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "领导机构" = true ∧ area body matter "国防教育" = some true)
theorem rule_4bb9b6de2c35_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_4bb9b6de2c35_11 body matter types area = false := by simp [officeCapacity_4bb9b6de2c35_11, missing]
example : officeCapacity_4bb9b6de2c35_11 2 8 (fun _ _ => some ["领导机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_4bb9b6de2c35_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4bb9b6de2c35_11 2 8 (fun _ _ => some ["领导机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第十五条（节选）　国防教育领导机构
办理机构的职能领域和组织类别
-/
def officeCapacity_4bb9b6de2c35_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "领导机构" = true ∧ area body matter "国防教育" = some true)
theorem rule_4bb9b6de2c35_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_4bb9b6de2c35_15 body matter types area = false := by simp [officeCapacity_4bb9b6de2c35_15, missing]
example : officeCapacity_4bb9b6de2c35_15 2 8 (fun _ _ => some ["领导机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_4bb9b6de2c35_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4bb9b6de2c35_15 2 8 (fun _ _ => some ["领导机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十五条（节选）　法律援助机构
办理机构的职能领域和组织类别
-/
def officeCapacity_a6b504e9dcdb_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "法律援助" = some true)
theorem rule_a6b504e9dcdb_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "法律援助" = none) :
    officeCapacity_a6b504e9dcdb_15 body matter types area = false := by simp [officeCapacity_a6b504e9dcdb_15, missing]
example : officeCapacity_a6b504e9dcdb_15 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "法律援助")) = true := by decide
example : officeCapacity_a6b504e9dcdb_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_a6b504e9dcdb_15 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第五条（节选）　文化和旅游部门
办理机构的职能领域和组织类别
-/
def officeCapacity_746700117999_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "文化和旅游" = some true)
theorem rule_746700117999_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "文化和旅游" = none) :
    officeCapacity_746700117999_5 body matter types area = false := by simp [officeCapacity_746700117999_5, missing]
example : officeCapacity_746700117999_5 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "文化和旅游")) = true := by decide
example : officeCapacity_746700117999_5 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_746700117999_5 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十二条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_6f8d478bc6cb_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_6f8d478bc6cb_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_6f8d478bc6cb_22 body matter types area = false := by simp [officeCapacity_6f8d478bc6cb_22, missing]
example : officeCapacity_6f8d478bc6cb_22 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_6f8d478bc6cb_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6f8d478bc6cb_22 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
