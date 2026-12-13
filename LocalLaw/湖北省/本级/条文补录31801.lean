import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第八条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_fad502b8d07c_8 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_fad502b8d07c_8 (qualified : Bool) (status : String → Bool) :
    party_fad502b8d07c_8 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_fad502b8d07c_8]
example : party_fad502b8d07c_8 true (fun x => x == "单位") = true := by decide
example : party_fad502b8d07c_8 true (fun x => x == "个人") = true := by decide
example : party_fad502b8d07c_8 true (fun _ => false) = false := by decide
example : party_fad502b8d07c_8 false (fun _ => true) = false := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三十四条（节选）　法定代表人、主要负责人
列举的两种以上主体身份
-/
def party_a22c73038ed0_34 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_a22c73038ed0_34 (qualified : Bool) (status : String → Bool) :
    party_a22c73038ed0_34 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_a22c73038ed0_34]
example : party_a22c73038ed0_34 true (fun x => x == "法定代表人") = true := by decide
example : party_a22c73038ed0_34 true (fun x => x == "主要负责人") = true := by decide
example : party_a22c73038ed0_34 true (fun _ => false) = false := by decide
example : party_a22c73038ed0_34 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
