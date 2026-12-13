import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十四条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_21ef2179a007_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_21ef2179a007_14 (qualified : Bool) (status : String → Bool) :
    party_21ef2179a007_14 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_21ef2179a007_14]
example : party_21ef2179a007_14 true (fun x => x == "单位") = true := by decide
example : party_21ef2179a007_14 true (fun x => x == "个人") = true := by decide
example : party_21ef2179a007_14 true (fun _ => false) = false := by decide
example : party_21ef2179a007_14 false (fun _ => true) = false := by decide

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十六条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_e7f397a13336_26 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_e7f397a13336_26 (qualified : Bool) (status : String → Bool) :
    party_e7f397a13336_26 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_e7f397a13336_26]
example : party_e7f397a13336_26 true (fun x => x == "学校") = true := by decide
example : party_e7f397a13336_26 true (fun x => x == "工作单位") = true := by decide
example : party_e7f397a13336_26 true (fun _ => false) = false := by decide
example : party_e7f397a13336_26 false (fun _ => true) = false := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十九条（节选）　法定代表人、主要负责人
列举的两种以上主体身份
-/
def party_c1ad6430e66b_39 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_c1ad6430e66b_39 (qualified : Bool) (status : String → Bool) :
    party_c1ad6430e66b_39 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_c1ad6430e66b_39]
example : party_c1ad6430e66b_39 true (fun x => x == "法定代表人") = true := by decide
example : party_c1ad6430e66b_39 true (fun x => x == "主要负责人") = true := by decide
example : party_c1ad6430e66b_39 true (fun _ => false) = false := by decide
example : party_c1ad6430e66b_39 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
