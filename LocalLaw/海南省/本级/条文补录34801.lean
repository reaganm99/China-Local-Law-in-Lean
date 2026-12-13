import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十九条（节选）　选举委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_0c99e12c1a6d_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "选举" = some true)
theorem rule_0c99e12c1a6d_39 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "选举" = none) :
    officeCapacity_0c99e12c1a6d_39 body matter types area = false := by simp [officeCapacity_0c99e12c1a6d_39, missing]
example : officeCapacity_0c99e12c1a6d_39 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "选举")) = true := by decide
example : officeCapacity_0c99e12c1a6d_39 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_0c99e12c1a6d_39 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十六条（节选）　教育联席会议
办理机构的职能领域和组织类别
-/
def officeCapacity_40bead4a1e9c_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "联席会议" = true ∧ area body matter "教育" = some true)
theorem rule_40bead4a1e9c_16 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "教育" = none) :
    officeCapacity_40bead4a1e9c_16 body matter types area = false := by simp [officeCapacity_40bead4a1e9c_16, missing]
example : officeCapacity_40bead4a1e9c_16 2 8 (fun _ _ => some ["联席会议"])
    (fun n i k => some (n == 2 && i == 8 && k == "教育")) = true := by decide
example : officeCapacity_40bead4a1e9c_16 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_40bead4a1e9c_16 2 8 (fun _ _ => some ["联席会议"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十二条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_87004d71769d_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_87004d71769d_12 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_87004d71769d_12 body matter types area = false := by simp [officeCapacity_87004d71769d_12, missing]
example : officeCapacity_87004d71769d_12 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_87004d71769d_12 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_87004d71769d_12 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
