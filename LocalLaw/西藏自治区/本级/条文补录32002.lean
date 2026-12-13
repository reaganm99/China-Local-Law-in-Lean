import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第十三条（节选）　法定代表人或者主要负责人
列举的两种以上主体身份
-/
def party_2e27e3878e01_13 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_2e27e3878e01_13 (qualified : Bool) (status : String → Bool) :
    party_2e27e3878e01_13 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_2e27e3878e01_13]
example : party_2e27e3878e01_13 true (fun x => x == "法定代表人") = true := by decide
example : party_2e27e3878e01_13 true (fun x => x == "主要负责人") = true := by decide
example : party_2e27e3878e01_13 true (fun _ => false) = false := by decide
example : party_2e27e3878e01_13 false (fun _ => true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二十一条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_0d8d622ac03a_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0d8d622ac03a_21 (qualified : Bool) (status : String → Bool) :
    party_0d8d622ac03a_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0d8d622ac03a_21]
example : party_0d8d622ac03a_21 true (fun x => x == "单位") = true := by decide
example : party_0d8d622ac03a_21 true (fun x => x == "个人") = true := by decide
example : party_0d8d622ac03a_21 true (fun _ => false) = false := by decide
example : party_0d8d622ac03a_21 false (fun _ => true) = false := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二十四条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_0d8d622ac03a_24 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_0d8d622ac03a_24 (qualified : Bool) (status : String → Bool) :
    party_0d8d622ac03a_24 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_0d8d622ac03a_24]
example : party_0d8d622ac03a_24 true (fun x => x == "个人") = true := by decide
example : party_0d8d622ac03a_24 true (fun x => x == "组织") = true := by decide
example : party_0d8d622ac03a_24 true (fun _ => false) = false := by decide
example : party_0d8d622ac03a_24 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
