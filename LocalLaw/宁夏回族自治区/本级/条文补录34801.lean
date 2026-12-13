import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十二条（节选）　教育部门
办理机构的职能领域和组织类别
-/
def officeCapacity_256171ac2db3_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "教育" = some true)
theorem rule_256171ac2db3_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "教育" = none) :
    officeCapacity_256171ac2db3_32 body matter types area = false := by simp [officeCapacity_256171ac2db3_32, missing]
example : officeCapacity_256171ac2db3_32 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "教育")) = true := by decide
example : officeCapacity_256171ac2db3_32 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_256171ac2db3_32 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第九条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_ccf5c4647fde_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_ccf5c4647fde_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_ccf5c4647fde_9 body matter types area = false := by simp [officeCapacity_ccf5c4647fde_9, missing]
example : officeCapacity_ccf5c4647fde_9 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_ccf5c4647fde_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ccf5c4647fde_9 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十四条（节选）　监察机关
办理机构的职能领域和组织类别
-/
def officeCapacity_f69ec1744fd5_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "监察" = some true)
theorem rule_f69ec1744fd5_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "监察" = none) :
    officeCapacity_f69ec1744fd5_14 body matter types area = false := by simp [officeCapacity_f69ec1744fd5_14, missing]
example : officeCapacity_f69ec1744fd5_14 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "监察")) = true := by decide
example : officeCapacity_f69ec1744fd5_14 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f69ec1744fd5_14 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第五条（节选）　村民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_5a3e4f3f5065_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "村民" = some true)
theorem rule_5a3e4f3f5065_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "村民" = none) :
    officeCapacity_5a3e4f3f5065_5 body matter types area = false := by simp [officeCapacity_5a3e4f3f5065_5, missing]
example : officeCapacity_5a3e4f3f5065_5 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "村民")) = true := by decide
example : officeCapacity_5a3e4f3f5065_5 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5a3e4f3f5065_5 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十二条（节选）　街道办事处
办理机构的职能领域和组织类别
-/
def officeCapacity_4a2c796ccf81_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "办事处" = true ∧ area body matter "街道" = some true)
theorem rule_4a2c796ccf81_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "街道" = none) :
    officeCapacity_4a2c796ccf81_12 body matter types area = false := by simp [officeCapacity_4a2c796ccf81_12, missing]
example : officeCapacity_4a2c796ccf81_12 2 8 (fun _ _ => some ["办事处"])
    (fun n i k => some (n == 2 && i == 8 && k == "街道")) = true := by decide
example : officeCapacity_4a2c796ccf81_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4a2c796ccf81_12 2 8 (fun _ _ => some ["办事处"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十一条（节选）　审计机关
办理机构的职能领域和组织类别
-/
def officeCapacity_4fb2fbdb2a09_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "审计" = some true)
theorem rule_4fb2fbdb2a09_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "审计" = none) :
    officeCapacity_4fb2fbdb2a09_21 body matter types area = false := by simp [officeCapacity_4fb2fbdb2a09_21, missing]
example : officeCapacity_4fb2fbdb2a09_21 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "审计")) = true := by decide
example : officeCapacity_4fb2fbdb2a09_21 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4fb2fbdb2a09_21 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十二条（节选）　司法机关
办理机构的职能领域和组织类别
-/
def officeCapacity_1563c21dc89d_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "司法" = some true)
theorem rule_1563c21dc89d_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "司法" = none) :
    officeCapacity_1563c21dc89d_12 body matter types area = false := by simp [officeCapacity_1563c21dc89d_12, missing]
example : officeCapacity_1563c21dc89d_12 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "司法")) = true := by decide
example : officeCapacity_1563c21dc89d_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_1563c21dc89d_12 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第九条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2e395d601de4_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2e395d601de4_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2e395d601de4_9 body matter types area = false := by simp [officeCapacity_2e395d601de4_9, missing]
example : officeCapacity_2e395d601de4_9 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2e395d601de4_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2e395d601de4_9 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十三条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2e395d601de4_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2e395d601de4_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2e395d601de4_13 body matter types area = false := by simp [officeCapacity_2e395d601de4_13, missing]
example : officeCapacity_2e395d601de4_13 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2e395d601de4_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2e395d601de4_13 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十七条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2e395d601de4_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2e395d601de4_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2e395d601de4_17 body matter types area = false := by simp [officeCapacity_2e395d601de4_17, missing]
example : officeCapacity_2e395d601de4_17 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2e395d601de4_17 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2e395d601de4_17 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十八条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2e395d601de4_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2e395d601de4_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2e395d601de4_28 body matter types area = false := by simp [officeCapacity_2e395d601de4_28, missing]
example : officeCapacity_2e395d601de4_28 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2e395d601de4_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2e395d601de4_28 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十六条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2e395d601de4_36 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2e395d601de4_36 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2e395d601de4_36 body matter types area = false := by simp [officeCapacity_2e395d601de4_36, missing]
example : officeCapacity_2e395d601de4_36 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2e395d601de4_36 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2e395d601de4_36 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
