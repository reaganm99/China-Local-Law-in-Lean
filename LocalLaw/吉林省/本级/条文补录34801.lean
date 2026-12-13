import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十九条（节选）　选举委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_b609e7393bec_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "选举" = some true)
theorem rule_b609e7393bec_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "选举" = none) :
    officeCapacity_b609e7393bec_29 body matter types area = false := by simp [officeCapacity_b609e7393bec_29, missing]
example : officeCapacity_b609e7393bec_29 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "选举")) = true := by decide
example : officeCapacity_b609e7393bec_29 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_b609e7393bec_29 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十八条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_d7341324dec9_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_d7341324dec9_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_d7341324dec9_28 body matter types area = false := by simp [officeCapacity_d7341324dec9_28, missing]
example : officeCapacity_d7341324dec9_28 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_d7341324dec9_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_d7341324dec9_28 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第十五条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_78b7ebe0ec96_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_78b7ebe0ec96_15 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_78b7ebe0ec96_15 body matter types area = false := by simp [officeCapacity_78b7ebe0ec96_15, missing]
example : officeCapacity_78b7ebe0ec96_15 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_78b7ebe0ec96_15 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_78b7ebe0ec96_15 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十二条（节选）　民政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_6af593f55ae3_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "民政" = some true)
theorem rule_6af593f55ae3_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "民政" = none) :
    officeCapacity_6af593f55ae3_22 body matter types area = false := by simp [officeCapacity_6af593f55ae3_22, missing]
example : officeCapacity_6af593f55ae3_22 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "民政")) = true := by decide
example : officeCapacity_6af593f55ae3_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_6af593f55ae3_22 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十八条（节选）　市场监管部门
办理机构的职能领域和组织类别
-/
def officeCapacity_788e56ce49a4_38 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "市场监管" = some true)
theorem rule_788e56ce49a4_38 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "市场监管" = none) :
    officeCapacity_788e56ce49a4_38 body matter types area = false := by simp [officeCapacity_788e56ce49a4_38, missing]
example : officeCapacity_788e56ce49a4_38 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "市场监管")) = true := by decide
example : officeCapacity_788e56ce49a4_38 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_788e56ce49a4_38 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十二条（节选）　村民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_7844bf58a150_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "村民" = some true)
theorem rule_7844bf58a150_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "村民" = none) :
    officeCapacity_7844bf58a150_32 body matter types area = false := by simp [officeCapacity_7844bf58a150_32, missing]
example : officeCapacity_7844bf58a150_32 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "村民")) = true := by decide
example : officeCapacity_7844bf58a150_32 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_7844bf58a150_32 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十八条（节选）　林业部门
办理机构的职能领域和组织类别
-/
def officeCapacity_686679d1da66_48 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "林业" = some true)
theorem rule_686679d1da66_48 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "林业" = none) :
    officeCapacity_686679d1da66_48 body matter types area = false := by simp [officeCapacity_686679d1da66_48, missing]
example : officeCapacity_686679d1da66_48 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "林业")) = true := by decide
example : officeCapacity_686679d1da66_48 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_686679d1da66_48 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第九条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_5bf8b144e547_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_5bf8b144e547_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_5bf8b144e547_9 body matter types area = false := by simp [officeCapacity_5bf8b144e547_9, missing]
example : officeCapacity_5bf8b144e547_9 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_5bf8b144e547_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5bf8b144e547_9 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十八条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_5bf8b144e547_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_5bf8b144e547_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_5bf8b144e547_28 body matter types area = false := by simp [officeCapacity_5bf8b144e547_28, missing]
example : officeCapacity_5bf8b144e547_28 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_5bf8b144e547_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5bf8b144e547_28 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十九条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2ec210b2fe84_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_2ec210b2fe84_29 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_2ec210b2fe84_29 body matter types area = false := by simp [officeCapacity_2ec210b2fe84_29, missing]
example : officeCapacity_2ec210b2fe84_29 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_2ec210b2fe84_29 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2ec210b2fe84_29 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十三条（节选）　行政复议机关
办理机构的职能领域和组织类别
-/
def officeCapacity_f7e7571aa064_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "行政复议" = some true)
theorem rule_f7e7571aa064_23 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "行政复议" = none) :
    officeCapacity_f7e7571aa064_23 body matter types area = false := by simp [officeCapacity_f7e7571aa064_23, missing]
example : officeCapacity_f7e7571aa064_23 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "行政复议")) = true := by decide
example : officeCapacity_f7e7571aa064_23 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_f7e7571aa064_23 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
