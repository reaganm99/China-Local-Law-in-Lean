import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十五条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_1ec5836c191b_15 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_1ec5836c191b_15 (qualified : Bool) (status : String → Bool) :
    party_1ec5836c191b_15 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_1ec5836c191b_15]
example : party_1ec5836c191b_15 true (fun x => x == "单位") = true := by decide
example : party_1ec5836c191b_15 true (fun x => x == "个人") = true := by decide
example : party_1ec5836c191b_15 true (fun _ => false) = false := by decide
example : party_1ec5836c191b_15 false (fun _ => true) = false := by decide

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第八条（节选）　组织及其工作人员
单位和所属人员的关联身份
-/
def party_2b7db9dc2ddb_8 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "组织" = true ∨ (status "工作人员" = true ∧ affiliation "组织" = true)))
theorem rule_2b7db9dc2ddb_8 (qualified : Bool) (status affiliation : String → Bool) :
    party_2b7db9dc2ddb_8 qualified status affiliation = true ↔ qualified = true ∧ (status "组织" = true ∨ (status "工作人员" = true ∧ affiliation "组织" = true)) := by simp [party_2b7db9dc2ddb_8]
example : party_2b7db9dc2ddb_8 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_2b7db9dc2ddb_8 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_2b7db9dc2ddb_8 true (fun x => x == "组织") (fun _ => false) = true := by decide

end LocalLaw.Supplement
