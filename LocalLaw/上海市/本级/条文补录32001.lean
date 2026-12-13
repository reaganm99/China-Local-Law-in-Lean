import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第五条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_23c078f79e1b_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_23c078f79e1b_5 (qualified : Bool) (status : String → Bool) :
    party_23c078f79e1b_5 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_23c078f79e1b_5]
example : party_23c078f79e1b_5 true (fun x => x == "企业") = true := by decide
example : party_23c078f79e1b_5 true (fun x => x == "事业单位") = true := by decide
example : party_23c078f79e1b_5 true (fun _ => false) = false := by decide
example : party_23c078f79e1b_5 false (fun _ => true) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第九条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_23c078f79e1b_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_23c078f79e1b_9 (qualified : Bool) (status : String → Bool) :
    party_23c078f79e1b_9 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_23c078f79e1b_9]
example : party_23c078f79e1b_9 true (fun x => x == "企业") = true := by decide
example : party_23c078f79e1b_9 true (fun x => x == "事业单位") = true := by decide
example : party_23c078f79e1b_9 true (fun _ => false) = false := by decide
example : party_23c078f79e1b_9 false (fun _ => true) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第十三条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_23c078f79e1b_13 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_23c078f79e1b_13 (qualified : Bool) (status : String → Bool) :
    party_23c078f79e1b_13 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_23c078f79e1b_13]
example : party_23c078f79e1b_13 true (fun x => x == "企业") = true := by decide
example : party_23c078f79e1b_13 true (fun x => x == "事业单位") = true := by decide
example : party_23c078f79e1b_13 true (fun _ => false) = false := by decide
example : party_23c078f79e1b_13 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
