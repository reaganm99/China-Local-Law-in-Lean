import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十三条（节选）　企事业单位
列举的两种以上主体身份
-/
def party_fdfd2162f3a1_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_fdfd2162f3a1_23 (qualified : Bool) (status : String → Bool) :
    party_fdfd2162f3a1_23 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_fdfd2162f3a1_23]
example : party_fdfd2162f3a1_23 true (fun x => x == "企业") = true := by decide
example : party_fdfd2162f3a1_23 true (fun x => x == "事业单位") = true := by decide
example : party_fdfd2162f3a1_23 true (fun _ => false) = false := by decide
example : party_fdfd2162f3a1_23 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
