import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十四条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_dc0456dfb0b0_34 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_dc0456dfb0b0_34 (qualified : Bool) (status : String → Bool) :
    party_dc0456dfb0b0_34 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_dc0456dfb0b0_34]
example : party_dc0456dfb0b0_34 true (fun x => x == "学校") = true := by decide
example : party_dc0456dfb0b0_34 true (fun x => x == "工作单位") = true := by decide
example : party_dc0456dfb0b0_34 true (fun _ => false) = false := by decide
example : party_dc0456dfb0b0_34 false (fun _ => true) = false := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四十一条（节选）　单位及其工作人员
单位和所属人员的关联身份
-/
def party_dc0456dfb0b0_41 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ (status "工作人员" = true ∧ affiliation "单位" = true)))
theorem rule_dc0456dfb0b0_41 (qualified : Bool) (status affiliation : String → Bool) :
    party_dc0456dfb0b0_41 qualified status affiliation = true ↔ qualified = true ∧ (status "单位" = true ∨ (status "工作人员" = true ∧ affiliation "单位" = true)) := by simp [party_dc0456dfb0b0_41]
example : party_dc0456dfb0b0_41 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_dc0456dfb0b0_41 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_dc0456dfb0b0_41 true (fun x => x == "单位") (fun _ => false) = true := by decide

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第五条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_c88e19429304_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_c88e19429304_5 (qualified : Bool) (status : String → Bool) :
    party_c88e19429304_5 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_c88e19429304_5]
example : party_c88e19429304_5 true (fun x => x == "父母") = true := by decide
example : party_c88e19429304_5 true (fun x => x == "其他监护人") = true := by decide
example : party_c88e19429304_5 true (fun _ => false) = false := by decide
example : party_c88e19429304_5 false (fun _ => true) = false := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十四条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_3319b6f498f7_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_3319b6f498f7_14 (qualified : Bool) (status : String → Bool) :
    party_3319b6f498f7_14 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_3319b6f498f7_14]
example : party_3319b6f498f7_14 true (fun x => x == "父母") = true := by decide
example : party_3319b6f498f7_14 true (fun x => x == "其他监护人") = true := by decide
example : party_3319b6f498f7_14 true (fun _ => false) = false := by decide
example : party_3319b6f498f7_14 false (fun _ => true) = false := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第二十条（节选）　行政机关及其工作人员
单位和所属人员的关联身份
-/
def party_2ec2ddb23cfc_20 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "行政机关" = true ∨ (status "工作人员" = true ∧ affiliation "行政机关" = true)))
theorem rule_2ec2ddb23cfc_20 (qualified : Bool) (status affiliation : String → Bool) :
    party_2ec2ddb23cfc_20 qualified status affiliation = true ↔ qualified = true ∧ (status "行政机关" = true ∨ (status "工作人员" = true ∧ affiliation "行政机关" = true)) := by simp [party_2ec2ddb23cfc_20]
example : party_2ec2ddb23cfc_20 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_2ec2ddb23cfc_20 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_2ec2ddb23cfc_20 true (fun x => x == "行政机关") (fun _ => false) = true := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十九条（节选）　邮政企业及其从业人员
单位和所属人员的关联身份
-/
def party_579a902cfc87_49 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)))
theorem rule_579a902cfc87_49 (qualified : Bool) (status affiliation : String → Bool) :
    party_579a902cfc87_49 qualified status affiliation = true ↔ qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)) := by simp [party_579a902cfc87_49]
example : party_579a902cfc87_49 true (fun x => x == "从业人员") (fun _ => true) = true := by decide
example : party_579a902cfc87_49 true (fun x => x == "从业人员") (fun _ => false) = false := by decide
example : party_579a902cfc87_49 true (fun x => x == "邮政企业") (fun _ => false) = true := by decide

end LocalLaw.Supplement
