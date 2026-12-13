import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第三条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_fcf4b47e77f3_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_fcf4b47e77f3_3 (qualified : Bool) (status : String → Bool) :
    party_fcf4b47e77f3_3 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_fcf4b47e77f3_3]
example : party_fcf4b47e77f3_3 true (fun x => x == "企业") = true := by decide
example : party_fcf4b47e77f3_3 true (fun x => x == "事业单位") = true := by decide
example : party_fcf4b47e77f3_3 true (fun _ => false) = false := by decide
example : party_fcf4b47e77f3_3 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十三条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_63e1be03f22c_33 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_63e1be03f22c_33 (qualified : Bool) (status : String → Bool) :
    party_63e1be03f22c_33 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_63e1be03f22c_33]
example : party_63e1be03f22c_33 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_63e1be03f22c_33 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_63e1be03f22c_33 true (fun _ => false) = false := by decide
example : party_63e1be03f22c_33 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十六条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_52977c5b15ff_36 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_52977c5b15ff_36 (qualified : Bool) (status : String → Bool) :
    party_52977c5b15ff_36 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_52977c5b15ff_36]
example : party_52977c5b15ff_36 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_52977c5b15ff_36 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_52977c5b15ff_36 true (fun _ => false) = false := by decide
example : party_52977c5b15ff_36 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处
列举的两种以上主体身份
-/
def party_2931ddd6b3a4_38 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "乡镇人民政府" = true ∨ status "街道办事处" = true))
theorem rule_2931ddd6b3a4_38 (qualified : Bool) (status : String → Bool) :
    party_2931ddd6b3a4_38 qualified status = true ↔ qualified = true ∧ (status "乡镇人民政府" = true ∨ status "街道办事处" = true) := by simp [party_2931ddd6b3a4_38]
example : party_2931ddd6b3a4_38 true (fun x => x == "乡镇人民政府") = true := by decide
example : party_2931ddd6b3a4_38 true (fun x => x == "街道办事处") = true := by decide
example : party_2931ddd6b3a4_38 true (fun _ => false) = false := by decide
example : party_2931ddd6b3a4_38 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
