import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第四十六条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_396b79cd5006_46 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_396b79cd5006_46 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_396b79cd5006_46 body matter types area = false := by simp [officeCapacity_396b79cd5006_46, missing]
example : officeCapacity_396b79cd5006_46 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_396b79cd5006_46 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_396b79cd5006_46 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十三条（节选）　居民委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_67c994c5df06_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "居民" = some true)
theorem rule_67c994c5df06_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "居民" = none) :
    officeCapacity_67c994c5df06_13 body matter types area = false := by simp [officeCapacity_67c994c5df06_13, missing]
example : officeCapacity_67c994c5df06_13 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "居民")) = true := by decide
example : officeCapacity_67c994c5df06_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_67c994c5df06_13 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十六条（节选）　医疗机构
办理机构的职能领域和组织类别
-/
def officeCapacity_942944ab0fa6_26 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗" = some true)
theorem rule_942944ab0fa6_26 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗" = none) :
    officeCapacity_942944ab0fa6_26 body matter types area = false := by simp [officeCapacity_942944ab0fa6_26, missing]
example : officeCapacity_942944ab0fa6_26 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗")) = true := by decide
example : officeCapacity_942944ab0fa6_26 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_942944ab0fa6_26 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第九条（节选）　社会工作服务机构
办理机构的职能领域和组织类别
-/
def officeCapacity_b7d1c1323c52_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "服务机构" = true ∧ area body matter "社会工作" = some true)
theorem rule_b7d1c1323c52_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "社会工作" = none) :
    officeCapacity_b7d1c1323c52_9 body matter types area = false := by simp [officeCapacity_b7d1c1323c52_9, missing]
example : officeCapacity_b7d1c1323c52_9 2 8 (fun _ _ => some ["服务机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "社会工作")) = true := by decide
example : officeCapacity_b7d1c1323c52_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_b7d1c1323c52_9 2 8 (fun _ _ => some ["服务机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十九条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_80f33d97f99c_59 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_80f33d97f99c_59 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_80f33d97f99c_59 body matter types area = false := by simp [officeCapacity_80f33d97f99c_59, missing]
example : officeCapacity_80f33d97f99c_59 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_80f33d97f99c_59 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_80f33d97f99c_59 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十条（节选）　林业草原主管部门
办理机构的职能领域和组织类别
-/
def officeCapacity_c480ad08e44b_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "主管部门" = true ∧ area body matter "林业草原" = some true)
theorem rule_c480ad08e44b_10 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "林业草原" = none) :
    officeCapacity_c480ad08e44b_10 body matter types area = false := by simp [officeCapacity_c480ad08e44b_10, missing]
example : officeCapacity_c480ad08e44b_10 2 8 (fun _ _ => some ["主管部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "林业草原")) = true := by decide
example : officeCapacity_c480ad08e44b_10 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_c480ad08e44b_10 2 8 (fun _ _ => some ["主管部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十九条（节选）　邮政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_c351da1cef2c_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "邮政" = some true)
theorem rule_c351da1cef2c_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "邮政" = none) :
    officeCapacity_c351da1cef2c_39 body matter types area = false := by simp [officeCapacity_c351da1cef2c_39, missing]
example : officeCapacity_c351da1cef2c_39 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "邮政")) = true := by decide
example : officeCapacity_c351da1cef2c_39 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_c351da1cef2c_39 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
