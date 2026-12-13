import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十五条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_cb1dedc137d1_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_cb1dedc137d1_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_cb1dedc137d1_15 body matter types area = false := by simp [officeCapacity_cb1dedc137d1_15, missing]
example : officeCapacity_cb1dedc137d1_15 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_cb1dedc137d1_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_cb1dedc137d1_15 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十三条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_0e82387f850e_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_0e82387f850e_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_0e82387f850e_13 body matter types area = false := by simp [officeCapacity_0e82387f850e_13, missing]
example : officeCapacity_0e82387f850e_13 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_0e82387f850e_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0e82387f850e_13 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十二条（节选）　教育部门
办理机构的职能领域和组织类别
-/
def officeCapacity_d97fede34703_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "教育" = some true)
theorem rule_d97fede34703_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "教育" = none) :
    officeCapacity_d97fede34703_12 body matter types area = false := by simp [officeCapacity_d97fede34703_12, missing]
example : officeCapacity_d97fede34703_12 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "教育")) = true := by decide
example : officeCapacity_d97fede34703_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d97fede34703_12 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十六条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_d97fede34703_36 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_d97fede34703_36 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_d97fede34703_36 body matter types area = false := by simp [officeCapacity_d97fede34703_36, missing]
example : officeCapacity_d97fede34703_36 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_d97fede34703_36 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d97fede34703_36 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十六条（节选）　税务机关
办理机构的职能领域和组织类别
-/
def officeCapacity_ba140424a521_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "税务" = some true)
theorem rule_ba140424a521_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "税务" = none) :
    officeCapacity_ba140424a521_16 body matter types area = false := by simp [officeCapacity_ba140424a521_16, missing]
example : officeCapacity_ba140424a521_16 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "税务")) = true := by decide
example : officeCapacity_ba140424a521_16 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ba140424a521_16 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十九条（节选）　卫生健康部门
办理机构的职能领域和组织类别
-/
def officeCapacity_9a3a72d2880f_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "卫生健康" = some true)
theorem rule_9a3a72d2880f_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "卫生健康" = none) :
    officeCapacity_9a3a72d2880f_19 body matter types area = false := by simp [officeCapacity_9a3a72d2880f_19, missing]
example : officeCapacity_9a3a72d2880f_19 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "卫生健康")) = true := by decide
example : officeCapacity_9a3a72d2880f_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_9a3a72d2880f_19 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第二十一条（节选）　医疗保健机构
办理机构的职能领域和组织类别
-/
def officeCapacity_66e0ce365311_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗保健" = some true)
theorem rule_66e0ce365311_21 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗保健" = none) :
    officeCapacity_66e0ce365311_21 body matter types area = false := by simp [officeCapacity_66e0ce365311_21, missing]
example : officeCapacity_66e0ce365311_21 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗保健")) = true := by decide
example : officeCapacity_66e0ce365311_21 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_66e0ce365311_21 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第六条（节选）　街道办事处
办理机构的职能领域和组织类别
-/
def officeCapacity_0e1c11fbaba7_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "办事处" = true ∧ area body matter "街道" = some true)
theorem rule_0e1c11fbaba7_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "街道" = none) :
    officeCapacity_0e1c11fbaba7_6 body matter types area = false := by simp [officeCapacity_0e1c11fbaba7_6, missing]
example : officeCapacity_0e1c11fbaba7_6 2 8 (fun _ _ => some ["办事处"])
    (fun n i k => some (n == 2 && i == 8 && k == "街道")) = true := by decide
example : officeCapacity_0e1c11fbaba7_6 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0e1c11fbaba7_6 2 8 (fun _ _ => some ["办事处"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
