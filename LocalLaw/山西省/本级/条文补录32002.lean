import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_eee1ab8ac9ee_19 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_eee1ab8ac9ee_19 (qualified : Bool) (status : String → Bool) :
    party_eee1ab8ac9ee_19 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_eee1ab8ac9ee_19]
example : party_eee1ab8ac9ee_19 true (fun x => x == "单位") = true := by decide
example : party_eee1ab8ac9ee_19 true (fun x => x == "个人") = true := by decide
example : party_eee1ab8ac9ee_19 true (fun _ => false) = false := by decide
example : party_eee1ab8ac9ee_19 false (fun _ => true) = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第五十一条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_c3ed34ecc74f_51 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_c3ed34ecc74f_51 (qualified : Bool) (status : String → Bool) :
    party_c3ed34ecc74f_51 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_c3ed34ecc74f_51]
example : party_c3ed34ecc74f_51 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_c3ed34ecc74f_51 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_c3ed34ecc74f_51 true (fun _ => false) = false := by decide
example : party_c3ed34ecc74f_51 false (fun _ => true) = false := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第九条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_f9f04e62cf01_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_f9f04e62cf01_9 (qualified : Bool) (status : String → Bool) :
    party_f9f04e62cf01_9 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_f9f04e62cf01_9]
example : party_f9f04e62cf01_9 true (fun x => x == "个人") = true := by decide
example : party_f9f04e62cf01_9 true (fun x => x == "组织") = true := by decide
example : party_f9f04e62cf01_9 true (fun _ => false) = false := by decide
example : party_f9f04e62cf01_9 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
