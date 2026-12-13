import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十四条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_0534e4eb8b9b_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0534e4eb8b9b_14 (qualified : Bool) (status : String → Bool) :
    party_0534e4eb8b9b_14 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0534e4eb8b9b_14]
example : party_0534e4eb8b9b_14 true (fun x => x == "单位") = true := by decide
example : party_0534e4eb8b9b_14 true (fun x => x == "个人") = true := by decide
example : party_0534e4eb8b9b_14 true (fun _ => false) = false := by decide
example : party_0534e4eb8b9b_14 false (fun _ => true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十四条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_0534e4eb8b9b_34 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0534e4eb8b9b_34 (qualified : Bool) (status : String → Bool) :
    party_0534e4eb8b9b_34 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0534e4eb8b9b_34]
example : party_0534e4eb8b9b_34 true (fun x => x == "单位") = true := by decide
example : party_0534e4eb8b9b_34 true (fun x => x == "个人") = true := by decide
example : party_0534e4eb8b9b_34 true (fun _ => false) = false := by decide
example : party_0534e4eb8b9b_34 false (fun _ => true) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十一条（节选）　个人或者组织
列举的两种以上主体身份
-/
def party_01a0511e2fc0_31 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_01a0511e2fc0_31 (qualified : Bool) (status : String → Bool) :
    party_01a0511e2fc0_31 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_01a0511e2fc0_31]
example : party_01a0511e2fc0_31 true (fun x => x == "个人") = true := by decide
example : party_01a0511e2fc0_31 true (fun x => x == "组织") = true := by decide
example : party_01a0511e2fc0_31 true (fun _ => false) = false := by decide
example : party_01a0511e2fc0_31 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
