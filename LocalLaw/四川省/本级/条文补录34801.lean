import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十四条（节选）　选举委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_9dd5f7b353fc_54 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "选举" = some true)
theorem rule_9dd5f7b353fc_54 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "选举" = none) :
    officeCapacity_9dd5f7b353fc_54 body matter types area = false := by simp [officeCapacity_9dd5f7b353fc_54, missing]
example : officeCapacity_9dd5f7b353fc_54 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "选举")) = true := by decide
example : officeCapacity_9dd5f7b353fc_54 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_9dd5f7b353fc_54 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十三条（节选）　财政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_971ca9ff90e5_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "财政" = some true)
theorem rule_971ca9ff90e5_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "财政" = none) :
    officeCapacity_971ca9ff90e5_23 body matter types area = false := by simp [officeCapacity_971ca9ff90e5_23, missing]
example : officeCapacity_971ca9ff90e5_23 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "财政")) = true := by decide
example : officeCapacity_971ca9ff90e5_23 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_971ca9ff90e5_23 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_89eb25c392be_70 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_89eb25c392be_70 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_89eb25c392be_70 body matter types area = false := by simp [officeCapacity_89eb25c392be_70, missing]
example : officeCapacity_89eb25c392be_70 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_89eb25c392be_70 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_89eb25c392be_70 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第四条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_93e482a949c5_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_93e482a949c5_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_93e482a949c5_4 body matter types area = false := by simp [officeCapacity_93e482a949c5_4, missing]
example : officeCapacity_93e482a949c5_4 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_93e482a949c5_4 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_93e482a949c5_4 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十四条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_460ad363fe79_34 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_460ad363fe79_34 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_460ad363fe79_34 body matter types area = false := by simp [officeCapacity_460ad363fe79_34, missing]
example : officeCapacity_460ad363fe79_34 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_460ad363fe79_34 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_460ad363fe79_34 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第十条（节选）　审计机关
办理机构的职能领域和组织类别
-/
def officeCapacity_cf9894ad5548_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "审计" = some true)
theorem rule_cf9894ad5548_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "审计" = none) :
    officeCapacity_cf9894ad5548_10 body matter types area = false := by simp [officeCapacity_cf9894ad5548_10, missing]
example : officeCapacity_cf9894ad5548_10 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "审计")) = true := by decide
example : officeCapacity_cf9894ad5548_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_cf9894ad5548_10 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十九条（节选）　国家安全机关
办理机构的职能领域和组织类别
-/
def officeCapacity_728a3ac85c09_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true)
theorem rule_728a3ac85c09_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_728a3ac85c09_19 body matter types area = false := by simp [officeCapacity_728a3ac85c09_19, missing]
example : officeCapacity_728a3ac85c09_19 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) = true := by decide
example : officeCapacity_728a3ac85c09_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_728a3ac85c09_19 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十一条（节选）　计量行政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_1cb93e0d50bb_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "行政部门" = true ∧ area body matter "计量" = some true)
theorem rule_1cb93e0d50bb_31 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "计量" = none) :
    officeCapacity_1cb93e0d50bb_31 body matter types area = false := by simp [officeCapacity_1cb93e0d50bb_31, missing]
example : officeCapacity_1cb93e0d50bb_31 2 8 (fun _ _ => some ["行政部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "计量")) = true := by decide
example : officeCapacity_1cb93e0d50bb_31 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_1cb93e0d50bb_31 2 8 (fun _ _ => some ["行政部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十六条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_176ca4b79cef_46 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_176ca4b79cef_46 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_176ca4b79cef_46 body matter types area = false := by simp [officeCapacity_176ca4b79cef_46, missing]
example : officeCapacity_176ca4b79cef_46 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_176ca4b79cef_46 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_176ca4b79cef_46 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
