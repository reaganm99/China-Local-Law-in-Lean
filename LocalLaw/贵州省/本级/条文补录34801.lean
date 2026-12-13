import Std

/- 只核对条文所指机构的组织类别、职能领域和原文直接给出的关系。
   同一机构可有不同职能。按机构编号和事项分别核实，不能以其他机构的职能补足。
   例如，向某机关报告与由该机关批准分开核实。没有截取程序动词时不推断谁有审批权。
   对所属部门、工作人员、机构成员等，只核对其上文所指机构身份。人员资格及实体处理另核。
   外部身份表由适用辖区和时点的档案提供，未知结果不能用于确认身份。 -/
namespace LocalLaw.Supplement

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十二条（节选）　社会工作服务机构
办理机构的职能领域和组织类别
-/
def officeCapacity_3bca8d2c5830_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "服务机构" = true ∧ area body matter "社会工作" = some true)
theorem rule_3bca8d2c5830_22 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "社会工作" = none) :
    officeCapacity_3bca8d2c5830_22 body matter types area = false := by simp [officeCapacity_3bca8d2c5830_22, missing]
example : officeCapacity_3bca8d2c5830_22 2 8 (fun _ _ => some ["服务机构"])
    (fun n i k => some (n == 2 && i == 8 && k == "社会工作")) = true := by decide
example : officeCapacity_3bca8d2c5830_22 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_3bca8d2c5830_22 2 8 (fun _ _ => some ["服务机构"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第十四条（节选）　城乡规划部门
办理机构的职能领域和组织类别
-/
def officeCapacity_b581e6e7ef0b_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "城乡规划" = some true)
theorem rule_b581e6e7ef0b_14 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "城乡规划" = none) :
    officeCapacity_b581e6e7ef0b_14 body matter types area = false := by simp [officeCapacity_b581e6e7ef0b_14, missing]
example : officeCapacity_b581e6e7ef0b_14 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "城乡规划")) = true := by decide
example : officeCapacity_b581e6e7ef0b_14 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_b581e6e7ef0b_14 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第四条（节选）　国防教育委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_1cba9b5b6430_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "国防教育" = some true)
theorem rule_1cba9b5b6430_4 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "国防教育" = none) :
    officeCapacity_1cba9b5b6430_4 body matter types area = false := by simp [officeCapacity_1cba9b5b6430_4, missing]
example : officeCapacity_1cba9b5b6430_4 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "国防教育")) = true := by decide
example : officeCapacity_1cba9b5b6430_4 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_1cba9b5b6430_4 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第八条（节选）　人力资源社会保障部门
办理机构的职能领域和组织类别
-/
def officeCapacity_26decd41d314_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "部门" = true ∧ area body matter "人力资源社会保障" = some true)
theorem rule_26decd41d314_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "人力资源社会保障" = none) :
    officeCapacity_26decd41d314_8 body matter types area = false := by simp [officeCapacity_26decd41d314_8, missing]
example : officeCapacity_26decd41d314_8 2 8 (fun _ _ => some ["部门"])
    (fun n i k => some (n == 2 && i == 8 && k == "人力资源社会保障")) = true := by decide
example : officeCapacity_26decd41d314_8 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_26decd41d314_8 2 8 (fun _ _ => some ["部门"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十二条（节选）　公安机关
办理机构的职能领域和组织类别
-/
def officeCapacity_5022c4c628c6_42 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "机关" = true ∧ area body matter "公安" = some true)
theorem rule_5022c4c628c6_42 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "公安" = none) :
    officeCapacity_5022c4c628c6_42 body matter types area = false := by simp [officeCapacity_5022c4c628c6_42, missing]
example : officeCapacity_5022c4c628c6_42 2 8 (fun _ _ => some ["机关"])
    (fun n i k => some (n == 2 && i == 8 && k == "公安")) = true := by decide
example : officeCapacity_5022c4c628c6_42 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_5022c4c628c6_42 2 8 (fun _ _ => some ["机关"]) (fun n _ _ => some (n == 3)) = false := by decide

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第八条（节选）　专家咨询委员会
办理机构的职能领域和组织类别
-/
def officeCapacity_19b0f537fac5_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) : Bool :=
  decide (((types body matter).getD []).contains "委员会" = true ∧ area body matter "专家咨询" = some true)
theorem rule_19b0f537fac5_8 (body matter : Nat) (types : Nat → Nat → Option (List String))
    (area : Nat → Nat → String → Option Bool) (missing : area body matter "专家咨询" = none) :
    officeCapacity_19b0f537fac5_8 body matter types area = false := by simp [officeCapacity_19b0f537fac5_8, missing]
example : officeCapacity_19b0f537fac5_8 2 8 (fun _ _ => some ["委员会"])
    (fun n i k => some (n == 2 && i == 8 && k == "专家咨询")) = true := by decide
example : officeCapacity_19b0f537fac5_8 2 8 (fun _ _ => some []) (fun _ _ _ => some true) = false := by decide
example : officeCapacity_19b0f537fac5_8 2 8 (fun _ _ => some ["委员会"]) (fun n _ _ => some (n == 3)) = false := by decide

end LocalLaw.Supplement
