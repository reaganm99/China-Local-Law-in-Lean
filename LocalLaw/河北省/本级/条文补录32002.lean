import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二十三条（节选）　主管部门及其工作人员
单位和所属人员的关联身份
-/
def party_a0f76a8a81c4_23 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)))
theorem rule_a0f76a8a81c4_23 (qualified : Bool) (status affiliation : String → Bool) :
    party_a0f76a8a81c4_23 qualified status affiliation = true ↔ qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)) := by simp [party_a0f76a8a81c4_23]
example : party_a0f76a8a81c4_23 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_a0f76a8a81c4_23 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_a0f76a8a81c4_23 true (fun x => x == "主管部门") (fun _ => false) = true := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第二十九条（节选）　有关部门及其工作人员
单位和所属人员的关联身份
-/
def party_028a31227bda_29 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)))
theorem rule_028a31227bda_29 (qualified : Bool) (status affiliation : String → Bool) :
    party_028a31227bda_29 qualified status affiliation = true ↔ qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)) := by simp [party_028a31227bda_29]
example : party_028a31227bda_29 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_028a31227bda_29 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_028a31227bda_29 true (fun x => x == "有关部门") (fun _ => false) = true := by decide

end LocalLaw.Supplement
