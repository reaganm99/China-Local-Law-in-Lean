import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十二条（节选）　居民委员会、村民委员会
列举的两种以上主体身份
-/
def party_828322b7f24b_12 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_828322b7f24b_12 (qualified : Bool) (status : String → Bool) :
    party_828322b7f24b_12 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_828322b7f24b_12]
example : party_828322b7f24b_12 true (fun x => x == "居民委员会") = true := by decide
example : party_828322b7f24b_12 true (fun x => x == "村民委员会") = true := by decide
example : party_828322b7f24b_12 true (fun _ => false) = false := by decide
example : party_828322b7f24b_12 false (fun _ => true) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第四条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_b125842349c3_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_b125842349c3_4 (qualified : Bool) (status : String → Bool) :
    party_b125842349c3_4 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_b125842349c3_4]
example : party_b125842349c3_4 true (fun x => x == "企业") = true := by decide
example : party_b125842349c3_4 true (fun x => x == "事业单位") = true := by decide
example : party_b125842349c3_4 true (fun _ => false) = false := by decide
example : party_b125842349c3_4 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
