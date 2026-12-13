import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十四条（节选）　由人民防空主管部门负责
机关与事项之间明示的程序关系
-/
def officeCapacity_1ea174deb3c7_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "主管部门" = true ∧ area body matter "人民防空" = some true ∧ step body matter "由…负责" = some true)
theorem rule_1ea174deb3c7_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) (missing : area body matter "人民防空" = none) :
    officeCapacity_1ea174deb3c7_14 body matter types area step = false := by simp [officeCapacity_1ea174deb3c7_14, missing]
example : officeCapacity_1ea174deb3c7_14 2 8 (fun _ _ => some ["主管部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "人民防空")) (fun n i k => some (n == 2 && i == 8 && k == "由…负责")) = true := by decide
example : officeCapacity_1ea174deb3c7_14 2 8 (fun _ _ => some []) (fun _ _ _ => some true) (fun n i k => some (n == 2 && i == 8 && k == "由…负责")) = false := by decide
example : officeCapacity_1ea174deb3c7_14 2 8 (fun _ _ => some ["主管部门"]) (fun n _ _ => some (n == 3)) (fun n i k => some (n == 2 && i == 8 && k == "由…负责")) = false := by decide
example : officeCapacity_1ea174deb3c7_14 2 8 (fun _ _ => some ["主管部门"]) (fun _ _ _ => some true) (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
