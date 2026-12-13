import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十八条（节选）　国家安全机关
办理机构的职能领域和组织类别
-/
def officeCapacity_09fa367ed826_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true)
theorem rule_09fa367ed826_28 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_09fa367ed826_28 body matter types area = false := by simp [officeCapacity_09fa367ed826_28, missing]
example : officeCapacity_09fa367ed826_28 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) = true := by decide
example : officeCapacity_09fa367ed826_28 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_09fa367ed826_28 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十二条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_056e36bc6b07_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_056e36bc6b07_32 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_056e36bc6b07_32 body matter types area = false := by simp [officeCapacity_056e36bc6b07_32, missing]
example : officeCapacity_056e36bc6b07_32 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_056e36bc6b07_32 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_056e36bc6b07_32 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十八条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_0a7041358959_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_0a7041358959_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_0a7041358959_18 body matter types area = false := by simp [officeCapacity_0a7041358959_18, missing]
example : officeCapacity_0a7041358959_18 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_0a7041358959_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0a7041358959_18 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第三十五条（节选）　业主委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_4a45af942e52_35 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "业主" = some true)
theorem rule_4a45af942e52_35 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "业主" = none) :
    officeCapacity_4a45af942e52_35 body matter types area = false := by simp [officeCapacity_4a45af942e52_35, missing]
example : officeCapacity_4a45af942e52_35 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "业主")) = true := by decide
example : officeCapacity_4a45af942e52_35 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_4a45af942e52_35 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_e5fa8420741b_2 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_e5fa8420741b_2 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_e5fa8420741b_2 body matter types area = false := by simp [officeCapacity_e5fa8420741b_2, missing]
example : officeCapacity_e5fa8420741b_2 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_e5fa8420741b_2 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_e5fa8420741b_2 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
