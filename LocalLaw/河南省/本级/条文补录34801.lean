import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四条（节选）　铁路主管部门
办理机构的职能领域和组织类别
-/
def officeCapacity_0a94fb1f6351_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "主管部门" = true ∧ area body matter "铁路" = some true)
theorem rule_0a94fb1f6351_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "铁路" = none) :
    officeCapacity_0a94fb1f6351_4 body matter types area = false := by simp [officeCapacity_0a94fb1f6351_4, missing]
example : officeCapacity_0a94fb1f6351_4 2 8 (fun _ _ => some ["主管部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "铁路")) = true := by decide
example : officeCapacity_0a94fb1f6351_4 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0a94fb1f6351_4 2 8 (fun _ _ => some ["主管部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十八条（节选）　公安部门
办理机构的职能领域和组织类别
-/
def officeCapacity_e509b97f3bfb_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "公安" = some true)
theorem rule_e509b97f3bfb_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_e509b97f3bfb_18 body matter types area = false := by simp [officeCapacity_e509b97f3bfb_18, missing]
example : officeCapacity_e509b97f3bfb_18 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_e509b97f3bfb_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e509b97f3bfb_18 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第八十六条（节选）　人民代表大会常务委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_59572cad7cb7_86 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "常务委员会" = true ∧ area body matter "人民代表大会" = some true)
theorem rule_59572cad7cb7_86 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民代表大会" = none) :
    officeCapacity_59572cad7cb7_86 body matter types area = false := by simp [officeCapacity_59572cad7cb7_86, missing]
example : officeCapacity_59572cad7cb7_86 2 8 (fun _ _ => some ["常务委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民代表大会")) = true := by decide
example : officeCapacity_59572cad7cb7_86 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_59572cad7cb7_86 2 8 (fun _ _ => some ["常务委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十条（节选）　行政执法机关
办理机构的职能领域和组织类别
-/
def officeCapacity_7a7a9e3bc31f_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "行政执法" = some true)
theorem rule_7a7a9e3bc31f_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "行政执法" = none) :
    officeCapacity_7a7a9e3bc31f_10 body matter types area = false := by simp [officeCapacity_7a7a9e3bc31f_10, missing]
example : officeCapacity_7a7a9e3bc31f_10 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "行政执法")) = true := by decide
example : officeCapacity_7a7a9e3bc31f_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_7a7a9e3bc31f_10 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第十三条（节选）　民政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_4fce27b38f0f_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "民政" = some true)
theorem rule_4fce27b38f0f_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "民政" = none) :
    officeCapacity_4fce27b38f0f_13 body matter types area = false := by simp [officeCapacity_4fce27b38f0f_13, missing]
example : officeCapacity_4fce27b38f0f_13 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "民政")) = true := by decide
example : officeCapacity_4fce27b38f0f_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4fce27b38f0f_13 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第五条（节选）　国家安全机关
办理机构的职能领域和组织类别
-/
def officeCapacity_01a0511e2fc0_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true)
theorem rule_01a0511e2fc0_5 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_01a0511e2fc0_5 body matter types area = false := by simp [officeCapacity_01a0511e2fc0_5, missing]
example : officeCapacity_01a0511e2fc0_5 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) = true := by decide
example : officeCapacity_01a0511e2fc0_5 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_01a0511e2fc0_5 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_c05832e41427_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_c05832e41427_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_c05832e41427_10 body matter types area = false := by simp [officeCapacity_c05832e41427_10, missing]
example : officeCapacity_c05832e41427_10 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_c05832e41427_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_c05832e41427_10 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十五条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_af5bc69ebd3e_35 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_af5bc69ebd3e_35 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_af5bc69ebd3e_35 body matter types area = false := by simp [officeCapacity_af5bc69ebd3e_35, missing]
example : officeCapacity_af5bc69ebd3e_35 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_af5bc69ebd3e_35 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_af5bc69ebd3e_35 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
