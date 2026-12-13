import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十一条（节选）　企业和职工
列举的两种以上主体身份
-/
def party_724d51797d69_31 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_724d51797d69_31 (qualified : Bool) (status : String → Bool) :
    party_724d51797d69_31 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_724d51797d69_31]
example : party_724d51797d69_31 true (fun x => x == "职工") = true := by decide
example : party_724d51797d69_31 true (fun x => x == "企业") = true := by decide
example : party_724d51797d69_31 true (fun _ => false) = false := by decide
example : party_724d51797d69_31 false (fun _ => true) = false := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十七条（节选）　机关、团体、企事业单位
列举的两种以上主体身份
-/
def party_c6b6ef9adba5_27 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_c6b6ef9adba5_27 (qualified : Bool) (status : String → Bool) :
    party_c6b6ef9adba5_27 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_c6b6ef9adba5_27]
example : party_c6b6ef9adba5_27 true (fun x => x == "机关") = true := by decide
example : party_c6b6ef9adba5_27 true (fun x => x == "事业单位") = true := by decide
example : party_c6b6ef9adba5_27 true (fun _ => false) = false := by decide
example : party_c6b6ef9adba5_27 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
