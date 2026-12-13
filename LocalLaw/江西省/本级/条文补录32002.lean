import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四条（节选）　个人和组织
列举的两种以上主体身份
-/
def party_a2d805f53855_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_a2d805f53855_4 (qualified : Bool) (status : String → Bool) :
    party_a2d805f53855_4 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_a2d805f53855_4]
example : party_a2d805f53855_4 true (fun x => x == "个人") = true := by decide
example : party_a2d805f53855_4 true (fun x => x == "组织") = true := by decide
example : party_a2d805f53855_4 true (fun _ => false) = false := by decide
example : party_a2d805f53855_4 false (fun _ => true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十八条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_313f0374b5f5_18 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_313f0374b5f5_18 (qualified : Bool) (status : String → Bool) :
    party_313f0374b5f5_18 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_313f0374b5f5_18]
example : party_313f0374b5f5_18 true (fun x => x == "单位") = true := by decide
example : party_313f0374b5f5_18 true (fun x => x == "个人") = true := by decide
example : party_313f0374b5f5_18 true (fun _ => false) = false := by decide
example : party_313f0374b5f5_18 false (fun _ => true) = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第二十条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_313f0374b5f5_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_313f0374b5f5_20 (qualified : Bool) (status : String → Bool) :
    party_313f0374b5f5_20 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_313f0374b5f5_20]
example : party_313f0374b5f5_20 true (fun x => x == "单位") = true := by decide
example : party_313f0374b5f5_20 true (fun x => x == "个人") = true := by decide
example : party_313f0374b5f5_20 true (fun _ => false) = false := by decide
example : party_313f0374b5f5_20 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
