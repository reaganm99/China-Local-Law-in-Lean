import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十六条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_563c5e062326_16 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_563c5e062326_16 (qualified : Bool) (status : String → Bool) :
    party_563c5e062326_16 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_563c5e062326_16]
example : party_563c5e062326_16 true (fun x => x == "个人") = true := by decide
example : party_563c5e062326_16 true (fun x => x == "组织") = true := by decide
example : party_563c5e062326_16 true (fun _ => false) = false := by decide
example : party_563c5e062326_16 false (fun _ => true) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第三条（节选）　机关、团体、企业事业单位
列举的两种以上主体身份
-/
def party_3c2745aeaba3_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_3c2745aeaba3_3 (qualified : Bool) (status : String → Bool) :
    party_3c2745aeaba3_3 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_3c2745aeaba3_3]
example : party_3c2745aeaba3_3 true (fun x => x == "机关") = true := by decide
example : party_3c2745aeaba3_3 true (fun x => x == "事业单位") = true := by decide
example : party_3c2745aeaba3_3 true (fun _ => false) = false := by decide
example : party_3c2745aeaba3_3 false (fun _ => true) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十一条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_3c2745aeaba3_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_3c2745aeaba3_11 (qualified : Bool) (status : String → Bool) :
    party_3c2745aeaba3_11 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_3c2745aeaba3_11]
example : party_3c2745aeaba3_11 true (fun x => x == "企业") = true := by decide
example : party_3c2745aeaba3_11 true (fun x => x == "事业单位") = true := by decide
example : party_3c2745aeaba3_11 true (fun _ => false) = false := by decide
example : party_3c2745aeaba3_11 false (fun _ => true) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十七条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_3c2745aeaba3_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_3c2745aeaba3_17 (qualified : Bool) (status : String → Bool) :
    party_3c2745aeaba3_17 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_3c2745aeaba3_17]
example : party_3c2745aeaba3_17 true (fun x => x == "企业") = true := by decide
example : party_3c2745aeaba3_17 true (fun x => x == "事业单位") = true := by decide
example : party_3c2745aeaba3_17 true (fun _ => false) = false := by decide
example : party_3c2745aeaba3_17 false (fun _ => true) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第二十九条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_3c2745aeaba3_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_3c2745aeaba3_29 (qualified : Bool) (status : String → Bool) :
    party_3c2745aeaba3_29 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_3c2745aeaba3_29]
example : party_3c2745aeaba3_29 true (fun x => x == "企业") = true := by decide
example : party_3c2745aeaba3_29 true (fun x => x == "事业单位") = true := by decide
example : party_3c2745aeaba3_29 true (fun _ => false) = false := by decide
example : party_3c2745aeaba3_29 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
