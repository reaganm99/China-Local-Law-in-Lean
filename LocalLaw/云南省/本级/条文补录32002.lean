import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十四条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_d16edf810fe1_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_d16edf810fe1_14 (qualified : Bool) (status : String → Bool) :
    party_d16edf810fe1_14 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_d16edf810fe1_14]
example : party_d16edf810fe1_14 true (fun x => x == "企业") = true := by decide
example : party_d16edf810fe1_14 true (fun x => x == "事业单位") = true := by decide
example : party_d16edf810fe1_14 true (fun _ => false) = false := by decide
example : party_d16edf810fe1_14 false (fun _ => true) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十九条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_d16edf810fe1_19 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_d16edf810fe1_19 (qualified : Bool) (status : String → Bool) :
    party_d16edf810fe1_19 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_d16edf810fe1_19]
example : party_d16edf810fe1_19 true (fun x => x == "国家机关") = true := by decide
example : party_d16edf810fe1_19 true (fun x => x == "事业单位") = true := by decide
example : party_d16edf810fe1_19 true (fun _ => false) = false := by decide
example : party_d16edf810fe1_19 false (fun _ => true) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十二条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_d16edf810fe1_22 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_d16edf810fe1_22 (qualified : Bool) (status : String → Bool) :
    party_d16edf810fe1_22 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_d16edf810fe1_22]
example : party_d16edf810fe1_22 true (fun x => x == "单位") = true := by decide
example : party_d16edf810fe1_22 true (fun x => x == "个人") = true := by decide
example : party_d16edf810fe1_22 true (fun _ => false) = false := by decide
example : party_d16edf810fe1_22 false (fun _ => true) = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四十六条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_476f89d34f92_46 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_476f89d34f92_46 (qualified : Bool) (status : String → Bool) :
    party_476f89d34f92_46 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_476f89d34f92_46]
example : party_476f89d34f92_46 true (fun x => x == "单位") = true := by decide
example : party_476f89d34f92_46 true (fun x => x == "个人") = true := by decide
example : party_476f89d34f92_46 true (fun _ => false) = false := by decide
example : party_476f89d34f92_46 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
