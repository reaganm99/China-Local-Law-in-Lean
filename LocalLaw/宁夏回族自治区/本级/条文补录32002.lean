import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第五条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_9d7d8f4f1e0e_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_9d7d8f4f1e0e_5 (qualified : Bool) (status : String → Bool) :
    party_9d7d8f4f1e0e_5 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_9d7d8f4f1e0e_5]
example : party_9d7d8f4f1e0e_5 true (fun x => x == "个人") = true := by decide
example : party_9d7d8f4f1e0e_5 true (fun x => x == "组织") = true := by decide
example : party_9d7d8f4f1e0e_5 true (fun _ => false) = false := by decide
example : party_9d7d8f4f1e0e_5 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第二十条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_d3b9d52bebc2_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_d3b9d52bebc2_20 (qualified : Bool) (status : String → Bool) :
    party_d3b9d52bebc2_20 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_d3b9d52bebc2_20]
example : party_d3b9d52bebc2_20 true (fun x => x == "企业") = true := by decide
example : party_d3b9d52bebc2_20 true (fun x => x == "事业单位") = true := by decide
example : party_d3b9d52bebc2_20 true (fun _ => false) = false := by decide
example : party_d3b9d52bebc2_20 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
