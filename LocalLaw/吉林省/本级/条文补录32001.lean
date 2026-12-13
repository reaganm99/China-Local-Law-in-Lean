import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十六条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_d7341324dec9_26 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_d7341324dec9_26 (qualified : Bool) (status : String → Bool) :
    party_d7341324dec9_26 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_d7341324dec9_26]
example : party_d7341324dec9_26 true (fun x => x == "个人") = true := by decide
example : party_d7341324dec9_26 true (fun x => x == "组织") = true := by decide
example : party_d7341324dec9_26 true (fun _ => false) = false := by decide
example : party_d7341324dec9_26 false (fun _ => true) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十一条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_d7341324dec9_31 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_d7341324dec9_31 (qualified : Bool) (status : String → Bool) :
    party_d7341324dec9_31 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_d7341324dec9_31]
example : party_d7341324dec9_31 true (fun x => x == "单位") = true := by decide
example : party_d7341324dec9_31 true (fun x => x == "个人") = true := by decide
example : party_d7341324dec9_31 true (fun _ => false) = false := by decide
example : party_d7341324dec9_31 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
