import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第三十九条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_e6d1aa177d08_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_e6d1aa177d08_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_e6d1aa177d08_39 body matter types area = false := by simp [officeCapacity_e6d1aa177d08_39, missing]
example : officeCapacity_e6d1aa177d08_39 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_e6d1aa177d08_39 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e6d1aa177d08_39 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第四十一条（节选）　国家安全机关
办理机构的职能领域和组织类别
-/
def officeCapacity_e6d1aa177d08_41 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true)
theorem rule_e6d1aa177d08_41 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_e6d1aa177d08_41 body matter types area = false := by simp [officeCapacity_e6d1aa177d08_41, missing]
example : officeCapacity_e6d1aa177d08_41 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) = true := by decide
example : officeCapacity_e6d1aa177d08_41 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e6d1aa177d08_41 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十四条（节选）　社会保险经办机构
办理机构的职能领域和组织类别
-/
def officeCapacity_01e6c2befb13_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "经办机构" = true ∧ area body matter "社会保险" = some true)
theorem rule_01e6c2befb13_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "社会保险" = none) :
    officeCapacity_01e6c2befb13_24 body matter types area = false := by simp [officeCapacity_01e6c2befb13_24, missing]
example : officeCapacity_01e6c2befb13_24 2 8 (fun _ _ => some ["经办机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "社会保险")) = true := by decide
example : officeCapacity_01e6c2befb13_24 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_01e6c2befb13_24 2 8 (fun _ _ => some ["经办机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十一条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_c27d52a2c860_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_c27d52a2c860_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_c27d52a2c860_21 body matter types area = false := by simp [officeCapacity_c27d52a2c860_21, missing]
example : officeCapacity_c27d52a2c860_21 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_c27d52a2c860_21 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_c27d52a2c860_21 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
