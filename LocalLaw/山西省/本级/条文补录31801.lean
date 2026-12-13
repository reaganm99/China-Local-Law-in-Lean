import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十二条（节选）　用人单位与劳动者
列举的两种以上主体身份
-/
def party_7eb5d47f2ead_12 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true))
theorem rule_7eb5d47f2ead_12 (qualified : Bool) (status : String → Bool) :
    party_7eb5d47f2ead_12 qualified status = true ↔ qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true) := by simp [party_7eb5d47f2ead_12]
example : party_7eb5d47f2ead_12 true (fun x => x == "劳动者") = true := by decide
example : party_7eb5d47f2ead_12 true (fun x => x == "用人单位") = true := by decide
example : party_7eb5d47f2ead_12 true (fun _ => false) = false := by decide
example : party_7eb5d47f2ead_12 false (fun _ => true) = false := by decide

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第四条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_0ca0daf1bf8e_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_0ca0daf1bf8e_4 (qualified : Bool) (status : String → Bool) :
    party_0ca0daf1bf8e_4 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_0ca0daf1bf8e_4]
example : party_0ca0daf1bf8e_4 true (fun x => x == "父母") = true := by decide
example : party_0ca0daf1bf8e_4 true (fun x => x == "其他监护人") = true := by decide
example : party_0ca0daf1bf8e_4 true (fun _ => false) = false := by decide
example : party_0ca0daf1bf8e_4 false (fun _ => true) = false := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第二十条（节选）　任何组织或者个人
列举的两种以上主体身份
-/
def party_18b91f7b3923_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_18b91f7b3923_20 (qualified : Bool) (status : String → Bool) :
    party_18b91f7b3923_20 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_18b91f7b3923_20]
example : party_18b91f7b3923_20 true (fun x => x == "个人") = true := by decide
example : party_18b91f7b3923_20 true (fun x => x == "组织") = true := by decide
example : party_18b91f7b3923_20 true (fun _ => false) = false := by decide
example : party_18b91f7b3923_20 false (fun _ => true) = false := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_22c37e5f6dd7_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_22c37e5f6dd7_29 (qualified : Bool) (status : String → Bool) :
    party_22c37e5f6dd7_29 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_22c37e5f6dd7_29]
example : party_22c37e5f6dd7_29 true (fun x => x == "单位") = true := by decide
example : party_22c37e5f6dd7_29 true (fun x => x == "个人") = true := by decide
example : party_22c37e5f6dd7_29 true (fun _ => false) = false := by decide
example : party_22c37e5f6dd7_29 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
