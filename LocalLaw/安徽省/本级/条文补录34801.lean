import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第六条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d4b4f63cb8ab_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_d4b4f63cb8ab_6 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_d4b4f63cb8ab_6 body matter types area = false := by simp [officeCapacity_d4b4f63cb8ab_6, missing]
example : officeCapacity_d4b4f63cb8ab_6 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_d4b4f63cb8ab_6 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d4b4f63cb8ab_6 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十二条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d4b4f63cb8ab_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_d4b4f63cb8ab_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_d4b4f63cb8ab_12 body matter types area = false := by simp [officeCapacity_d4b4f63cb8ab_12, missing]
example : officeCapacity_d4b4f63cb8ab_12 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_d4b4f63cb8ab_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d4b4f63cb8ab_12 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十七条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d4b4f63cb8ab_27 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_d4b4f63cb8ab_27 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_d4b4f63cb8ab_27 body matter types area = false := by simp [officeCapacity_d4b4f63cb8ab_27, missing]
example : officeCapacity_d4b4f63cb8ab_27 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_d4b4f63cb8ab_27 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d4b4f63cb8ab_27 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d4b4f63cb8ab_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_d4b4f63cb8ab_30 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_d4b4f63cb8ab_30 body matter types area = false := by simp [officeCapacity_d4b4f63cb8ab_30, missing]
example : officeCapacity_d4b4f63cb8ab_30 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_d4b4f63cb8ab_30 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d4b4f63cb8ab_30 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十条（节选）　民政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_d6a58bc94946_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "民政" = some true)
theorem rule_d6a58bc94946_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "民政" = none) :
    officeCapacity_d6a58bc94946_10 body matter types area = false := by simp [officeCapacity_d6a58bc94946_10, missing]
example : officeCapacity_d6a58bc94946_10 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "民政")) = true := by decide
example : officeCapacity_d6a58bc94946_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d6a58bc94946_10 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十七条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d6a58bc94946_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_d6a58bc94946_17 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_d6a58bc94946_17 body matter types area = false := by simp [officeCapacity_d6a58bc94946_17, missing]
example : officeCapacity_d6a58bc94946_17 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_d6a58bc94946_17 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d6a58bc94946_17 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第二十二条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d6a58bc94946_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_d6a58bc94946_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_d6a58bc94946_22 body matter types area = false := by simp [officeCapacity_d6a58bc94946_22, missing]
example : officeCapacity_d6a58bc94946_22 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_d6a58bc94946_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d6a58bc94946_22 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第七条（节选）　村民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_f13257741bc5_7 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "村民" = some true)
theorem rule_f13257741bc5_7 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "村民" = none) :
    officeCapacity_f13257741bc5_7 body matter types area = false := by simp [officeCapacity_f13257741bc5_7, missing]
example : officeCapacity_f13257741bc5_7 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "村民")) = true := by decide
example : officeCapacity_f13257741bc5_7 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f13257741bc5_7 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第九条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_207c37535c43_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_207c37535c43_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_207c37535c43_9 body matter types area = false := by simp [officeCapacity_207c37535c43_9, missing]
example : officeCapacity_207c37535c43_9 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_207c37535c43_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_207c37535c43_9 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十八条（节选）　审计机关
办理机构的职能领域和组织类别
-/
def officeCapacity_21f3867fc71d_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "审计" = some true)
theorem rule_21f3867fc71d_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "审计" = none) :
    officeCapacity_21f3867fc71d_28 body matter types area = false := by simp [officeCapacity_21f3867fc71d_28, missing]
example : officeCapacity_21f3867fc71d_28 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "审计")) = true := by decide
example : officeCapacity_21f3867fc71d_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_21f3867fc71d_28 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十六条（节选）　应急管理部门
办理机构的职能领域和组织类别
-/
def officeCapacity_797aea3f5e44_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "应急管理" = some true)
theorem rule_797aea3f5e44_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "应急管理" = none) :
    officeCapacity_797aea3f5e44_16 body matter types area = false := by simp [officeCapacity_797aea3f5e44_16, missing]
example : officeCapacity_797aea3f5e44_16 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "应急管理")) = true := by decide
example : officeCapacity_797aea3f5e44_16 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_797aea3f5e44_16 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十五条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_87282fd196db_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_87282fd196db_25 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_87282fd196db_25 body matter types area = false := by simp [officeCapacity_87282fd196db_25, missing]
example : officeCapacity_87282fd196db_25 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_87282fd196db_25 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_87282fd196db_25 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十九条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_5438c35b5889_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_5438c35b5889_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_5438c35b5889_19 body matter types area = false := by simp [officeCapacity_5438c35b5889_19, missing]
example : officeCapacity_5438c35b5889_19 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_5438c35b5889_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5438c35b5889_19 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第二条（节选）　人民代表大会常务委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_ec58fb61238f_2 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "常务委员会" = true ∧ area body matter "人民代表大会" = some true)
theorem rule_ec58fb61238f_2 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民代表大会" = none) :
    officeCapacity_ec58fb61238f_2 body matter types area = false := by simp [officeCapacity_ec58fb61238f_2, missing]
example : officeCapacity_ec58fb61238f_2 2 8 (fun _ _ => some ["常务委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民代表大会")) = true := by decide
example : officeCapacity_ec58fb61238f_2 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ec58fb61238f_2 2 8 (fun _ _ => some ["常务委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
