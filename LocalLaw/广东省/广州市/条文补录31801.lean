import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第十五条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_f869bbc21598_15 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_f869bbc21598_15 (qualified : Bool) (status : String → Bool) :
    party_f869bbc21598_15 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_f869bbc21598_15]
example : party_f869bbc21598_15 true (fun x => x == "单位") = true := by decide
example : party_f869bbc21598_15 true (fun x => x == "个人") = true := by decide
example : party_f869bbc21598_15 true (fun _ => false) = false := by decide
example : party_f869bbc21598_15 false (fun _ => true) = false := by decide

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_4b067e99f7ea_30 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_4b067e99f7ea_30 (qualified : Bool) (status : String → Bool) :
    party_4b067e99f7ea_30 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_4b067e99f7ea_30]
example : party_4b067e99f7ea_30 true (fun x => x == "单位") = true := by decide
example : party_4b067e99f7ea_30 true (fun x => x == "个人") = true := by decide
example : party_4b067e99f7ea_30 true (fun _ => false) = false := by decide
example : party_4b067e99f7ea_30 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
