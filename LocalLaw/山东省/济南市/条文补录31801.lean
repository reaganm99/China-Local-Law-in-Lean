import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十七条（节选）　人民政府及其有关部门
单位和所属人员的关联身份
-/
def party_3f81740941e3_67 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)))
theorem rule_3f81740941e3_67 (qualified : Bool) (status affiliation : String → Bool) :
    party_3f81740941e3_67 qualified status affiliation = true ↔ qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)) := by simp [party_3f81740941e3_67]
example : party_3f81740941e3_67 true (fun x => x == "有关部门") (fun _ => true) = true := by decide
example : party_3f81740941e3_67 true (fun x => x == "有关部门") (fun _ => false) = false := by decide
example : party_3f81740941e3_67 true (fun x => x == "人民政府") (fun _ => false) = true := by decide

end LocalLaw.Supplement
