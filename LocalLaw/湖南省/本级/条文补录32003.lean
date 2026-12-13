import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十七条（节选）　任何单位或者个人
列举的两种以上主体身份
-/
def party_e41c11b29d9b_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_e41c11b29d9b_17 (qualified : Bool) (status : String → Bool) :
    party_e41c11b29d9b_17 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_e41c11b29d9b_17]
example : party_e41c11b29d9b_17 true (fun x => x == "单位") = true := by decide
example : party_e41c11b29d9b_17 true (fun x => x == "个人") = true := by decide
example : party_e41c11b29d9b_17 true (fun _ => false) = false := by decide
example : party_e41c11b29d9b_17 false (fun _ => true) = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十一条（节选）　公民、法人和其他组织
列举的两种以上主体身份
-/
def party_99c123dc9228_31 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true))
theorem rule_99c123dc9228_31 (qualified : Bool) (status : String → Bool) :
    party_99c123dc9228_31 qualified status = true ↔ qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true) := by simp [party_99c123dc9228_31]
example : party_99c123dc9228_31 true (fun x => x == "公民") = true := by decide
example : party_99c123dc9228_31 true (fun x => x == "其他组织") = true := by decide
example : party_99c123dc9228_31 true (fun _ => false) = false := by decide
example : party_99c123dc9228_31 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
