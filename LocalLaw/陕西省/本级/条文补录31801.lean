import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十三条（节选）　职工与企业
列举的两种以上主体身份
-/
def party_1e5dcf0eaa52_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_1e5dcf0eaa52_23 (qualified : Bool) (status : String → Bool) :
    party_1e5dcf0eaa52_23 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_1e5dcf0eaa52_23]
example : party_1e5dcf0eaa52_23 true (fun x => x == "职工") = true := by decide
example : party_1e5dcf0eaa52_23 true (fun x => x == "企业") = true := by decide
example : party_1e5dcf0eaa52_23 true (fun _ => false) = false := by decide
example : party_1e5dcf0eaa52_23 false (fun _ => true) = false := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_7e62a9b07b49_37 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_7e62a9b07b49_37 (qualified : Bool) (status : String → Bool) :
    party_7e62a9b07b49_37 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_7e62a9b07b49_37]
example : party_7e62a9b07b49_37 true (fun x => x == "单位") = true := by decide
example : party_7e62a9b07b49_37 true (fun x => x == "个人") = true := by decide
example : party_7e62a9b07b49_37 true (fun _ => false) = false := by decide
example : party_7e62a9b07b49_37 false (fun _ => true) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十五条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_c71534bd0c83_25 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_c71534bd0c83_25 (qualified : Bool) (status : String → Bool) :
    party_c71534bd0c83_25 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_c71534bd0c83_25]
example : party_c71534bd0c83_25 true (fun x => x == "单位") = true := by decide
example : party_c71534bd0c83_25 true (fun x => x == "个人") = true := by decide
example : party_c71534bd0c83_25 true (fun _ => false) = false := by decide
example : party_c71534bd0c83_25 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
