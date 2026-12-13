import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十四条（节选）　报公安机关备案
机关与事项之间明示的程序关系
-/
def officeCapacity_d544f69c1a05_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true ∧ step body matter "报…备案" = some true)
theorem rule_d544f69c1a05_24 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_d544f69c1a05_24 body matter types area step = false := by simp [officeCapacity_d544f69c1a05_24, missing]
example : officeCapacity_d544f69c1a05_24 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) (fun n i k => some (n == 2 && i == 8 && k == "报…备案")) = true := by decide
example : officeCapacity_d544f69c1a05_24 2 8 (fun _ _ => some []) (fun _ _ _ => some true) (fun n i k => some (n == 2 && i == 8 && k == "报…备案")) = false := by decide
example : officeCapacity_d544f69c1a05_24 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) (fun n i k => some (n == 2 && i == 8 && k == "报…备案")) = false := by decide
example : officeCapacity_d544f69c1a05_24 2 8 (fun _ _ => some ["机关"]) (fun _ _ _ => some true) (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
