import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十条（节选）　仲裁委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_ee0877faad2f_60 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "仲裁" = some true)
theorem rule_ee0877faad2f_60 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "仲裁" = none) :
    officeCapacity_ee0877faad2f_60 body matter types area = false := by simp [officeCapacity_ee0877faad2f_60, missing]
example : officeCapacity_ee0877faad2f_60 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "仲裁")) = true := by decide
example : officeCapacity_ee0877faad2f_60 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_ee0877faad2f_60 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_875437753adb_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_875437753adb_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_875437753adb_10 body matter types area = false := by simp [officeCapacity_875437753adb_10, missing]
example : officeCapacity_875437753adb_10 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_875437753adb_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_875437753adb_10 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十九条（节选）　街道办事处
办理机构的职能领域和组织类别
-/
def officeCapacity_a1748d8fa2ae_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "办事处" = true ∧ area body matter "街道" = some true)
theorem rule_a1748d8fa2ae_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "街道" = none) :
    officeCapacity_a1748d8fa2ae_19 body matter types area = false := by simp [officeCapacity_a1748d8fa2ae_19, missing]
example : officeCapacity_a1748d8fa2ae_19 2 8 (fun _ _ => some ["办事处"])
    (fun n i k => some (n == 2 && i == 8 && k == "街道")) = true := by decide
example : officeCapacity_a1748d8fa2ae_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_a1748d8fa2ae_19 2 8 (fun _ _ => some ["办事处"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十一条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_65ff37285e87_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_65ff37285e87_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_65ff37285e87_11 body matter types area = false := by simp [officeCapacity_65ff37285e87_11, missing]
example : officeCapacity_65ff37285e87_11 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_65ff37285e87_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_65ff37285e87_11 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第二十二条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_bb4dc76cee02_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_bb4dc76cee02_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_bb4dc76cee02_22 body matter types area = false := by simp [officeCapacity_bb4dc76cee02_22, missing]
example : officeCapacity_bb4dc76cee02_22 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_bb4dc76cee02_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_bb4dc76cee02_22 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
