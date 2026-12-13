import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第四条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_0edf19583ac1_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0edf19583ac1_4 (qualified : Bool) (status : String → Bool) :
    party_0edf19583ac1_4 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0edf19583ac1_4]
example : party_0edf19583ac1_4 true (fun x => x == "单位") = true := by decide
example : party_0edf19583ac1_4 true (fun x => x == "个人") = true := by decide
example : party_0edf19583ac1_4 true (fun _ => false) = false := by decide
example : party_0edf19583ac1_4 false (fun _ => true) = false := by decide

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第五条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_0edf19583ac1_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0edf19583ac1_5 (qualified : Bool) (status : String → Bool) :
    party_0edf19583ac1_5 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0edf19583ac1_5]
example : party_0edf19583ac1_5 true (fun x => x == "单位") = true := by decide
example : party_0edf19583ac1_5 true (fun x => x == "个人") = true := by decide
example : party_0edf19583ac1_5 true (fun _ => false) = false := by decide
example : party_0edf19583ac1_5 false (fun _ => true) = false := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第四十条（节选）　企事业单位
列举的两种以上主体身份
-/
def party_dad72953b103_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_dad72953b103_40 (qualified : Bool) (status : String → Bool) :
    party_dad72953b103_40 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_dad72953b103_40]
example : party_dad72953b103_40 true (fun x => x == "企业") = true := by decide
example : party_dad72953b103_40 true (fun x => x == "事业单位") = true := by decide
example : party_dad72953b103_40 true (fun _ => false) = false := by decide
example : party_dad72953b103_40 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
