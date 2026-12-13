import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十八条（节选）　向国家安全机关报告
机关与事项之间明示的程序关系
-/
def officeCapacity_d97fede34703_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "国家安全" = some true ∧ step body matter "向…报告" = some true)
theorem rule_d97fede34703_18 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) (missing : area body matter "国家安全" = none) :
    officeCapacity_d97fede34703_18 body matter types area step = false := by simp [officeCapacity_d97fede34703_18, missing]
example : officeCapacity_d97fede34703_18 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "国家安全")) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = true := by decide
example : officeCapacity_d97fede34703_18 2 8 (fun _ _ => some []) (fun _ _ _ => some true) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = false := by decide
example : officeCapacity_d97fede34703_18 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = false := by decide
example : officeCapacity_d97fede34703_18 2 8 (fun _ _ => some ["机关"]) (fun _ _ _ => some true) (fun _ _ _ => some false) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三十七条（节选）　向公安机关报告
机关与事项之间明示的程序关系
-/
def officeCapacity_9a3a72d2880f_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true ∧ step body matter "向…报告" = some true)
theorem rule_9a3a72d2880f_37 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_9a3a72d2880f_37 body matter types area step = false := by simp [officeCapacity_9a3a72d2880f_37, missing]
example : officeCapacity_9a3a72d2880f_37 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = true := by decide
example : officeCapacity_9a3a72d2880f_37 2 8 (fun _ _ => some []) (fun _ _ _ => some true) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = false := by decide
example : officeCapacity_9a3a72d2880f_37 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) (fun n i k => some (n == 2 && i == 8 && k == "向…报告")) = false := by decide
example : officeCapacity_9a3a72d2880f_37 2 8 (fun _ _ => some ["机关"]) (fun _ _ _ => some true) (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
