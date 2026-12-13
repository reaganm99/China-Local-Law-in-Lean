import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十三条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_971ca9ff90e5_13 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_971ca9ff90e5_13 (qualified : Bool) (status : String → Bool) :
    party_971ca9ff90e5_13 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_971ca9ff90e5_13]
example : party_971ca9ff90e5_13 true (fun x => x == "单位") = true := by decide
example : party_971ca9ff90e5_13 true (fun x => x == "个人") = true := by decide
example : party_971ca9ff90e5_13 true (fun _ => false) = false := by decide
example : party_971ca9ff90e5_13 false (fun _ => true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十九条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_e3255757ff90_19 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_e3255757ff90_19 (qualified : Bool) (status : String → Bool) :
    party_e3255757ff90_19 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_e3255757ff90_19]
example : party_e3255757ff90_19 true (fun x => x == "单位") = true := by decide
example : party_e3255757ff90_19 true (fun x => x == "个人") = true := by decide
example : party_e3255757ff90_19 true (fun _ => false) = false := by decide
example : party_e3255757ff90_19 false (fun _ => true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四十条（节选）　公民、法人和其他组织
列举的两种以上主体身份
-/
def party_e3255757ff90_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true))
theorem rule_e3255757ff90_40 (qualified : Bool) (status : String → Bool) :
    party_e3255757ff90_40 qualified status = true ↔ qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true) := by simp [party_e3255757ff90_40]
example : party_e3255757ff90_40 true (fun x => x == "公民") = true := by decide
example : party_e3255757ff90_40 true (fun x => x == "其他组织") = true := by decide
example : party_e3255757ff90_40 true (fun _ => false) = false := by decide
example : party_e3255757ff90_40 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
