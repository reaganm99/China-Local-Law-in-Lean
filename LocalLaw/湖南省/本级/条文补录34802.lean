import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第九条（节选）　向法律援助机构申请
机关与事项之间明示的程序关系
-/
def officeCapacity_750fb3fb3356_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机构" = true ∧ area body matter "法律援助" = some true ∧ step body matter "向…申请" = some true)
theorem rule_750fb3fb3356_9 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (step : Nat → Nat → String → Option Bool) (missing : area body matter "法律援助" = none) :
    officeCapacity_750fb3fb3356_9 body matter types area step = false := by simp [officeCapacity_750fb3fb3356_9, missing]
example : officeCapacity_750fb3fb3356_9 2 8 (fun _ _ => some ["机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "法律援助")) (fun n i k => some (n == 2 && i == 8 && k == "向…申请")) = true := by decide
example : officeCapacity_750fb3fb3356_9 2 8 (fun _ _ => some []) (fun _ _ _ => some true) (fun n i k => some (n == 2 && i == 8 && k == "向…申请")) = false := by decide
example : officeCapacity_750fb3fb3356_9 2 8 (fun _ _ => some ["机构"]) (fun n _ _ => some (n == 3)) (fun n i k => some (n == 2 && i == 8 && k == "向…申请")) = false := by decide
example : officeCapacity_750fb3fb3356_9 2 8 (fun _ _ => some ["机构"]) (fun _ _ _ => some true) (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
