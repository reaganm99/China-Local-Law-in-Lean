import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第九条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_98bcad48424e_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_98bcad48424e_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_98bcad48424e_9 body matter types area = false := by simp [officeCapacity_98bcad48424e_9, missing]
example : officeCapacity_98bcad48424e_9 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_98bcad48424e_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_98bcad48424e_9 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_476f89d34f92_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_476f89d34f92_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_476f89d34f92_30 body matter types area = false := by simp [officeCapacity_476f89d34f92_30, missing]
example : officeCapacity_476f89d34f92_30 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_476f89d34f92_30 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_476f89d34f92_30 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十一条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_476f89d34f92_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_476f89d34f92_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_476f89d34f92_31 body matter types area = false := by simp [officeCapacity_476f89d34f92_31, missing]
example : officeCapacity_476f89d34f92_31 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_476f89d34f92_31 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_476f89d34f92_31 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第十二条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_edad8907ec2f_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_edad8907ec2f_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_edad8907ec2f_12 body matter types area = false := by simp [officeCapacity_edad8907ec2f_12, missing]
example : officeCapacity_edad8907ec2f_12 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_edad8907ec2f_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_edad8907ec2f_12 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十八条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_107e7062defb_38 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_107e7062defb_38 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_107e7062defb_38 body matter types area = false := by simp [officeCapacity_107e7062defb_38, missing]
example : officeCapacity_107e7062defb_38 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_107e7062defb_38 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_107e7062defb_38 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十九条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_86cf78450574_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_86cf78450574_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_86cf78450574_19 body matter types area = false := by simp [officeCapacity_86cf78450574_19, missing]
example : officeCapacity_86cf78450574_19 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_86cf78450574_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_86cf78450574_19 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
