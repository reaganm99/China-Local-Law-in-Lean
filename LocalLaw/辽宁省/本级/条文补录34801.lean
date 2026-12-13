import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第二十八条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_e126017d3aba_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_e126017d3aba_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_e126017d3aba_28 body matter types area = false := by simp [officeCapacity_e126017d3aba_28, missing]
example : officeCapacity_e126017d3aba_28 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_e126017d3aba_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e126017d3aba_28 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十一条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_db8fea1af39f_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_db8fea1af39f_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_db8fea1af39f_11 body matter types area = false := by simp [officeCapacity_db8fea1af39f_11, missing]
example : officeCapacity_db8fea1af39f_11 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_db8fea1af39f_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_db8fea1af39f_11 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十二条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_db8fea1af39f_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_db8fea1af39f_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_db8fea1af39f_12 body matter types area = false := by simp [officeCapacity_db8fea1af39f_12, missing]
example : officeCapacity_db8fea1af39f_12 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_db8fea1af39f_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_db8fea1af39f_12 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十六条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_db8fea1af39f_26 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_db8fea1af39f_26 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_db8fea1af39f_26 body matter types area = false := by simp [officeCapacity_db8fea1af39f_26, missing]
example : officeCapacity_db8fea1af39f_26 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_db8fea1af39f_26 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_db8fea1af39f_26 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第九条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_6d71afaefa2a_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_6d71afaefa2a_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_6d71afaefa2a_9 body matter types area = false := by simp [officeCapacity_6d71afaefa2a_9, missing]
example : officeCapacity_6d71afaefa2a_9 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_6d71afaefa2a_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6d71afaefa2a_9 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十一条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_6d71afaefa2a_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_6d71afaefa2a_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_6d71afaefa2a_11 body matter types area = false := by simp [officeCapacity_6d71afaefa2a_11, missing]
example : officeCapacity_6d71afaefa2a_11 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_6d71afaefa2a_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6d71afaefa2a_11 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二十二条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_e4c371b8f299_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_e4c371b8f299_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_e4c371b8f299_22 body matter types area = false := by simp [officeCapacity_e4c371b8f299_22, missing]
example : officeCapacity_e4c371b8f299_22 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_e4c371b8f299_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e4c371b8f299_22 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十条（节选）　计划生育部门
办理机构的职能领域和组织类别
-/
def officeCapacity_b3c01b660b25_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "计划生育" = some true)
theorem rule_b3c01b660b25_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "计划生育" = none) :
    officeCapacity_b3c01b660b25_10 body matter types area = false := by simp [officeCapacity_b3c01b660b25_10, missing]
example : officeCapacity_b3c01b660b25_10 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "计划生育")) = true := by decide
example : officeCapacity_b3c01b660b25_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_b3c01b660b25_10 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十六条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_cb6b65fc9be5_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_cb6b65fc9be5_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_cb6b65fc9be5_16 body matter types area = false := by simp [officeCapacity_cb6b65fc9be5_16, missing]
example : officeCapacity_cb6b65fc9be5_16 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_cb6b65fc9be5_16 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_cb6b65fc9be5_16 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第三条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_f66d40c6aacc_3 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_f66d40c6aacc_3 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_f66d40c6aacc_3 body matter types area = false := by simp [officeCapacity_f66d40c6aacc_3, missing]
example : officeCapacity_f66d40c6aacc_3 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_f66d40c6aacc_3 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f66d40c6aacc_3 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十二条（节选）　计量检定机构
办理机构的职能领域和组织类别
-/
def officeCapacity_f7b27afeea21_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "计量检定" = some true)
theorem rule_f7b27afeea21_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "计量检定" = none) :
    officeCapacity_f7b27afeea21_12 body matter types area = false := by simp [officeCapacity_f7b27afeea21_12, missing]
example : officeCapacity_f7b27afeea21_12 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "计量检定")) = true := by decide
example : officeCapacity_f7b27afeea21_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f7b27afeea21_12 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
