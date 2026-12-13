import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十六条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_f66958f37e39_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_f66958f37e39_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_f66958f37e39_16 body matter types area = false := by simp [officeCapacity_f66958f37e39_16, missing]
example : officeCapacity_f66958f37e39_16 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_f66958f37e39_16 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f66958f37e39_16 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第二十四条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_6a402c77fa88_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_6a402c77fa88_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_6a402c77fa88_24 body matter types area = false := by simp [officeCapacity_6a402c77fa88_24, missing]
example : officeCapacity_6a402c77fa88_24 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_6a402c77fa88_24 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6a402c77fa88_24 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第九条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_767fbe7d3fb1_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_767fbe7d3fb1_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_767fbe7d3fb1_9 body matter types area = false := by simp [officeCapacity_767fbe7d3fb1_9, missing]
example : officeCapacity_767fbe7d3fb1_9 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_767fbe7d3fb1_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_767fbe7d3fb1_9 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十三条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_767fbe7d3fb1_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_767fbe7d3fb1_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_767fbe7d3fb1_13 body matter types area = false := by simp [officeCapacity_767fbe7d3fb1_13, missing]
example : officeCapacity_767fbe7d3fb1_13 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_767fbe7d3fb1_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_767fbe7d3fb1_13 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十四条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_767fbe7d3fb1_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_767fbe7d3fb1_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_767fbe7d3fb1_14 body matter types area = false := by simp [officeCapacity_767fbe7d3fb1_14, missing]
example : officeCapacity_767fbe7d3fb1_14 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_767fbe7d3fb1_14 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_767fbe7d3fb1_14 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十五条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_464f23542bda_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_464f23542bda_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_464f23542bda_15 body matter types area = false := by simp [officeCapacity_464f23542bda_15, missing]
example : officeCapacity_464f23542bda_15 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_464f23542bda_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_464f23542bda_15 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十一条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_5354f9d80627_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_5354f9d80627_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_5354f9d80627_21 body matter types area = false := by simp [officeCapacity_5354f9d80627_21, missing]
example : officeCapacity_5354f9d80627_21 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_5354f9d80627_21 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5354f9d80627_21 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十二条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_436973e351c5_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_436973e351c5_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_436973e351c5_32 body matter types area = false := by simp [officeCapacity_436973e351c5_32, missing]
example : officeCapacity_436973e351c5_32 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_436973e351c5_32 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_436973e351c5_32 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十一条（节选）　村民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_862d13e5b518_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "村民" = some true)
theorem rule_862d13e5b518_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "村民" = none) :
    officeCapacity_862d13e5b518_11 body matter types area = false := by simp [officeCapacity_862d13e5b518_11, missing]
example : officeCapacity_862d13e5b518_11 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "村民")) = true := by decide
example : officeCapacity_862d13e5b518_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_862d13e5b518_11 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十八条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_3a961b5359b9_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_3a961b5359b9_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_3a961b5359b9_18 body matter types area = false := by simp [officeCapacity_3a961b5359b9_18, missing]
example : officeCapacity_3a961b5359b9_18 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_3a961b5359b9_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_3a961b5359b9_18 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十五条（节选）　计量检定机构
办理机构的职能领域和组织类别
-/
def officeCapacity_419863ec2cee_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "计量检定" = some true)
theorem rule_419863ec2cee_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "计量检定" = none) :
    officeCapacity_419863ec2cee_15 body matter types area = false := by simp [officeCapacity_419863ec2cee_15, missing]
example : officeCapacity_419863ec2cee_15 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "计量检定")) = true := by decide
example : officeCapacity_419863ec2cee_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_419863ec2cee_15 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
