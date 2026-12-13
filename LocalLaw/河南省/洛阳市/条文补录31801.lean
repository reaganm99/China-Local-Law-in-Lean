import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_12c9344db151_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_12c9344db151_3 (qualified : Bool) (status : String → Bool) :
    party_12c9344db151_3 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_12c9344db151_3]
example : party_12c9344db151_3 true (fun x => x == "企业") = true := by decide
example : party_12c9344db151_3 true (fun x => x == "事业单位") = true := by decide
example : party_12c9344db151_3 true (fun _ => false) = false := by decide
example : party_12c9344db151_3 false (fun _ => true) = false := by decide

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_12c9344db151_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_12c9344db151_32 (qualified : Bool) (status : String → Bool) :
    party_12c9344db151_32 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_12c9344db151_32]
example : party_12c9344db151_32 true (fun x => x == "单位") = true := by decide
example : party_12c9344db151_32 true (fun x => x == "个人") = true := by decide
example : party_12c9344db151_32 true (fun _ => false) = false := by decide
example : party_12c9344db151_32 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
