import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第四十九条（节选）　主管部门及其工作人员
单位和所属人员的关联身份
-/
def party_594d0714b7a3_49 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)))
theorem rule_594d0714b7a3_49 (qualified : Bool) (status affiliation : String → Bool) :
    party_594d0714b7a3_49 qualified status affiliation = true ↔ qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)) := by simp [party_594d0714b7a3_49]
example : party_594d0714b7a3_49 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_594d0714b7a3_49 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_594d0714b7a3_49 true (fun x => x == "主管部门") (fun _ => false) = true := by decide

end LocalLaw.Supplement
