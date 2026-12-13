import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第二十八条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_864f6caba34a_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_864f6caba34a_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_864f6caba34a_28 body matter types area = false := by simp [officeCapacity_864f6caba34a_28, missing]
example : officeCapacity_864f6caba34a_28 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_864f6caba34a_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_864f6caba34a_28 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第六条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_4291c2ce2b84_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_4291c2ce2b84_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_4291c2ce2b84_6 body matter types area = false := by simp [officeCapacity_4291c2ce2b84_6, missing]
example : officeCapacity_4291c2ce2b84_6 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_4291c2ce2b84_6 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4291c2ce2b84_6 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十五条（节选）　仲裁委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_0df572eb6a0a_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "仲裁" = some true)
theorem rule_0df572eb6a0a_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "仲裁" = none) :
    officeCapacity_0df572eb6a0a_15 body matter types area = false := by simp [officeCapacity_0df572eb6a0a_15, missing]
example : officeCapacity_0df572eb6a0a_15 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "仲裁")) = true := by decide
example : officeCapacity_0df572eb6a0a_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0df572eb6a0a_15 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十五条（节选）　税务部门
办理机构的职能领域和组织类别
-/
def officeCapacity_afcbd31cdcbd_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "税务" = some true)
theorem rule_afcbd31cdcbd_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "税务" = none) :
    officeCapacity_afcbd31cdcbd_15 body matter types area = false := by simp [officeCapacity_afcbd31cdcbd_15, missing]
example : officeCapacity_afcbd31cdcbd_15 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "税务")) = true := by decide
example : officeCapacity_afcbd31cdcbd_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_afcbd31cdcbd_15 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十二条（节选）　选举委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_187968d4aeae_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "选举" = some true)
theorem rule_187968d4aeae_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "选举" = none) :
    officeCapacity_187968d4aeae_12 body matter types area = false := by simp [officeCapacity_187968d4aeae_12, missing]
example : officeCapacity_187968d4aeae_12 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "选举")) = true := by decide
example : officeCapacity_187968d4aeae_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_187968d4aeae_12 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十条（节选）　选举委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_187968d4aeae_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "选举" = some true)
theorem rule_187968d4aeae_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "选举" = none) :
    officeCapacity_187968d4aeae_30 body matter types area = false := by simp [officeCapacity_187968d4aeae_30, missing]
example : officeCapacity_187968d4aeae_30 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "选举")) = true := by decide
example : officeCapacity_187968d4aeae_30 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_187968d4aeae_30 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十七条（节选）　国防教育领导机构
办理机构的职能领域和组织类别
-/
def officeCapacity_6a34983e078d_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "领导机构" = true ∧ area body matter "国防教育" = some true)
theorem rule_6a34983e078d_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_6a34983e078d_17 body matter types area = false := by simp [officeCapacity_6a34983e078d_17, missing]
example : officeCapacity_6a34983e078d_17 2 8 (fun _ _ => some ["领导机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_6a34983e078d_17 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6a34983e078d_17 2 8 (fun _ _ => some ["领导机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十三条（节选）　国防教育领导机构
办理机构的职能领域和组织类别
-/
def officeCapacity_6a34983e078d_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "领导机构" = true ∧ area body matter "国防教育" = some true)
theorem rule_6a34983e078d_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_6a34983e078d_23 body matter types area = false := by simp [officeCapacity_6a34983e078d_23, missing]
example : officeCapacity_6a34983e078d_23 2 8 (fun _ _ => some ["领导机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_6a34983e078d_23 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6a34983e078d_23 2 8 (fun _ _ => some ["领导机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十四条（节选）　国防教育领导机构
办理机构的职能领域和组织类别
-/
def officeCapacity_6a34983e078d_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "领导机构" = true ∧ area body matter "国防教育" = some true)
theorem rule_6a34983e078d_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_6a34983e078d_24 body matter types area = false := by simp [officeCapacity_6a34983e078d_24, missing]
example : officeCapacity_6a34983e078d_24 2 8 (fun _ _ => some ["领导机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_6a34983e078d_24 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6a34983e078d_24 2 8 (fun _ _ => some ["领导机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十九条（节选）　司法机关
办理机构的职能领域和组织类别
-/
def officeCapacity_ffe702c5e8ef_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "司法" = some true)
theorem rule_ffe702c5e8ef_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "司法" = none) :
    officeCapacity_ffe702c5e8ef_29 body matter types area = false := by simp [officeCapacity_ffe702c5e8ef_29, missing]
example : officeCapacity_ffe702c5e8ef_29 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "司法")) = true := by decide
example : officeCapacity_ffe702c5e8ef_29 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ffe702c5e8ef_29 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十五条（节选）　气象部门
办理机构的职能领域和组织类别
-/
def officeCapacity_b7c3712e1ee0_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "气象" = some true)
theorem rule_b7c3712e1ee0_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "气象" = none) :
    officeCapacity_b7c3712e1ee0_25 body matter types area = false := by simp [officeCapacity_b7c3712e1ee0_25, missing]
example : officeCapacity_b7c3712e1ee0_25 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "气象")) = true := by decide
example : officeCapacity_b7c3712e1ee0_25 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_b7c3712e1ee0_25 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十一条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2faecfb8e650_41 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_2faecfb8e650_41 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_2faecfb8e650_41 body matter types area = false := by simp [officeCapacity_2faecfb8e650_41, missing]
example : officeCapacity_2faecfb8e650_41 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_2faecfb8e650_41 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2faecfb8e650_41 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十九条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_0bad8bc0616e_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_0bad8bc0616e_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_0bad8bc0616e_29 body matter types area = false := by simp [officeCapacity_0bad8bc0616e_29, missing]
example : officeCapacity_0bad8bc0616e_29 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_0bad8bc0616e_29 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0bad8bc0616e_29 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十七条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_0bad8bc0616e_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_0bad8bc0616e_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_0bad8bc0616e_37 body matter types area = false := by simp [officeCapacity_0bad8bc0616e_37, missing]
example : officeCapacity_0bad8bc0616e_37 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_0bad8bc0616e_37 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0bad8bc0616e_37 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第十七条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_f2c9fc2b78f2_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_f2c9fc2b78f2_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_f2c9fc2b78f2_17 body matter types area = false := by simp [officeCapacity_f2c9fc2b78f2_17, missing]
example : officeCapacity_f2c9fc2b78f2_17 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_f2c9fc2b78f2_17 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f2c9fc2b78f2_17 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
