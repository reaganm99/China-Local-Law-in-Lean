import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十九条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_5f75d21c9deb_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_5f75d21c9deb_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_5f75d21c9deb_29 body matter types area = false := by simp [officeCapacity_5f75d21c9deb_29, missing]
example : officeCapacity_5f75d21c9deb_29 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_5f75d21c9deb_29 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5f75d21c9deb_29 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十一条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_5f75d21c9deb_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_5f75d21c9deb_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_5f75d21c9deb_31 body matter types area = false := by simp [officeCapacity_5f75d21c9deb_31, missing]
example : officeCapacity_5f75d21c9deb_31 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_5f75d21c9deb_31 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5f75d21c9deb_31 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第八条（节选）　审计机关
办理机构的职能领域和组织类别
-/
def officeCapacity_17f1625481ff_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "审计" = some true)
theorem rule_17f1625481ff_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "审计" = none) :
    officeCapacity_17f1625481ff_8 body matter types area = false := by simp [officeCapacity_17f1625481ff_8, missing]
example : officeCapacity_17f1625481ff_8 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "审计")) = true := by decide
example : officeCapacity_17f1625481ff_8 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_17f1625481ff_8 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十五条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_ab29e1352fde_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_ab29e1352fde_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_ab29e1352fde_25 body matter types area = false := by simp [officeCapacity_ab29e1352fde_25, missing]
example : officeCapacity_ab29e1352fde_25 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_ab29e1352fde_25 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ab29e1352fde_25 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第八条（节选）　社会工作服务机构
办理机构的职能领域和组织类别
-/
def officeCapacity_77f92a76a749_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "服务机构" = true ∧ area body matter "社会工作" = some true)
theorem rule_77f92a76a749_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "社会工作" = none) :
    officeCapacity_77f92a76a749_8 body matter types area = false := by simp [officeCapacity_77f92a76a749_8, missing]
example : officeCapacity_77f92a76a749_8 2 8 (fun _ _ => some ["服务机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "社会工作")) = true := by decide
example : officeCapacity_77f92a76a749_8 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_77f92a76a749_8 2 8 (fun _ _ => some ["服务机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十七条（节选）　公安部门
办理机构的职能领域和组织类别
-/
def officeCapacity_44d0d7093bf8_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "公安" = some true)
theorem rule_44d0d7093bf8_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_44d0d7093bf8_37 body matter types area = false := by simp [officeCapacity_44d0d7093bf8_37, missing]
example : officeCapacity_44d0d7093bf8_37 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_44d0d7093bf8_37 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_44d0d7093bf8_37 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十二条（节选）　计量检定机构
办理机构的职能领域和组织类别
-/
def officeCapacity_4fd6db380f87_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "计量检定" = some true)
theorem rule_4fd6db380f87_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "计量检定" = none) :
    officeCapacity_4fd6db380f87_22 body matter types area = false := by simp [officeCapacity_4fd6db380f87_22, missing]
example : officeCapacity_4fd6db380f87_22 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "计量检定")) = true := by decide
example : officeCapacity_4fd6db380f87_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4fd6db380f87_22 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十八条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_e4fbd3fe73ca_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_e4fbd3fe73ca_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_e4fbd3fe73ca_18 body matter types area = false := by simp [officeCapacity_e4fbd3fe73ca_18, missing]
example : officeCapacity_e4fbd3fe73ca_18 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_e4fbd3fe73ca_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e4fbd3fe73ca_18 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
