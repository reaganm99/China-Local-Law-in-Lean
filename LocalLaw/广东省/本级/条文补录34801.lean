import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第三条（节选）　检察机关
办理机构的职能领域和组织类别
-/
def officeCapacity_faca61ffbb45_3 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "检察" = some true)
theorem rule_faca61ffbb45_3 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "检察" = none) :
    officeCapacity_faca61ffbb45_3 body matter types area = false := by simp [officeCapacity_faca61ffbb45_3, missing]
example : officeCapacity_faca61ffbb45_3 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "检察")) = true := by decide
example : officeCapacity_faca61ffbb45_3 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_faca61ffbb45_3 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第九条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2ea226a6781a_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_2ea226a6781a_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_2ea226a6781a_9 body matter types area = false := by simp [officeCapacity_2ea226a6781a_9, missing]
example : officeCapacity_2ea226a6781a_9 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_2ea226a6781a_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2ea226a6781a_9 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十八条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2ea226a6781a_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_2ea226a6781a_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_2ea226a6781a_18 body matter types area = false := by simp [officeCapacity_2ea226a6781a_18, missing]
example : officeCapacity_2ea226a6781a_18 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_2ea226a6781a_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2ea226a6781a_18 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十九条（节选）　医疗卫生机构
办理机构的职能领域和组织类别
-/
def officeCapacity_2ea226a6781a_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "医疗卫生" = some true)
theorem rule_2ea226a6781a_19 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "医疗卫生" = none) :
    officeCapacity_2ea226a6781a_19 body matter types area = false := by simp [officeCapacity_2ea226a6781a_19, missing]
example : officeCapacity_2ea226a6781a_19 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "医疗卫生")) = true := by decide
example : officeCapacity_2ea226a6781a_19 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_2ea226a6781a_19 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十八条（节选）　人民调解委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_7bba3c8420ee_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "人民调解" = some true)
theorem rule_7bba3c8420ee_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人民调解" = none) :
    officeCapacity_7bba3c8420ee_18 body matter types area = false := by simp [officeCapacity_7bba3c8420ee_18, missing]
example : officeCapacity_7bba3c8420ee_18 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民调解")) = true := by decide
example : officeCapacity_7bba3c8420ee_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_7bba3c8420ee_18 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十一条（节选）　规划部门
办理机构的职能领域和组织类别
-/
def officeCapacity_310e80837642_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "规划" = some true)
theorem rule_310e80837642_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "规划" = none) :
    officeCapacity_310e80837642_11 body matter types area = false := by simp [officeCapacity_310e80837642_11, missing]
example : officeCapacity_310e80837642_11 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "规划")) = true := by decide
example : officeCapacity_310e80837642_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_310e80837642_11 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第十三条（节选）　民政部门
办理机构的职能领域和组织类别
-/
def officeCapacity_abc328e3d9af_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "民政" = some true)
theorem rule_abc328e3d9af_13 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "民政" = none) :
    officeCapacity_abc328e3d9af_13 body matter types area = false := by simp [officeCapacity_abc328e3d9af_13, missing]
example : officeCapacity_abc328e3d9af_13 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "民政")) = true := by decide
example : officeCapacity_abc328e3d9af_13 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_abc328e3d9af_13 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十一条（节选）　公安部门
办理机构的职能领域和组织类别
-/
def officeCapacity_0450a1482a92_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "公安" = some true)
theorem rule_0450a1482a92_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_0450a1482a92_11 body matter types area = false := by simp [officeCapacity_0450a1482a92_11, missing]
example : officeCapacity_0450a1482a92_11 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_0450a1482a92_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0450a1482a92_11 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十一条（节选）　审计机关
办理机构的职能领域和组织类别
-/
def officeCapacity_25e18ebc5137_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "审计" = some true)
theorem rule_25e18ebc5137_11 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "审计" = none) :
    officeCapacity_25e18ebc5137_11 body matter types area = false := by simp [officeCapacity_25e18ebc5137_11, missing]
example : officeCapacity_25e18ebc5137_11 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "审计")) = true := by decide
example : officeCapacity_25e18ebc5137_11 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_25e18ebc5137_11 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
