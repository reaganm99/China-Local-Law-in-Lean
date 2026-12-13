import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十二条（节选）　医疗机构及其工作人员
单位和所属人员的关联身份
-/
def party_861fa29a8974_32 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "医疗机构" = true ∨ (status "工作人员" = true ∧ affiliation "医疗机构" = true)))
theorem rule_861fa29a8974_32 (qualified : Bool) (status affiliation : String → Bool) :
    party_861fa29a8974_32 qualified status affiliation = true ↔ qualified = true ∧ (status "医疗机构" = true ∨ (status "工作人员" = true ∧ affiliation "医疗机构" = true)) := by simp [party_861fa29a8974_32]
example : party_861fa29a8974_32 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_861fa29a8974_32 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_861fa29a8974_32 true (fun x => x == "医疗机构") (fun _ => false) = true := by decide

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十七条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_8ea3a0226edc_37 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_8ea3a0226edc_37 (qualified : Bool) (status : String → Bool) :
    party_8ea3a0226edc_37 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_8ea3a0226edc_37]
example : party_8ea3a0226edc_37 true (fun x => x == "单位") = true := by decide
example : party_8ea3a0226edc_37 true (fun x => x == "个人") = true := by decide
example : party_8ea3a0226edc_37 true (fun _ => false) = false := by decide
example : party_8ea3a0226edc_37 false (fun _ => true) = false := by decide

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十条（节选）　职工与企业
列举的两种以上主体身份
-/
def party_78619d819541_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_78619d819541_20 (qualified : Bool) (status : String → Bool) :
    party_78619d819541_20 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_78619d819541_20]
example : party_78619d819541_20 true (fun x => x == "职工") = true := by decide
example : party_78619d819541_20 true (fun x => x == "企业") = true := by decide
example : party_78619d819541_20 true (fun _ => false) = false := by decide
example : party_78619d819541_20 false (fun _ => true) = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十一条（节选）　人民政府及其有关部门
单位和所属人员的关联身份
-/
def party_56fc0a052800_21 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)))
theorem rule_56fc0a052800_21 (qualified : Bool) (status affiliation : String → Bool) :
    party_56fc0a052800_21 qualified status affiliation = true ↔ qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)) := by simp [party_56fc0a052800_21]
example : party_56fc0a052800_21 true (fun x => x == "有关部门") (fun _ => true) = true := by decide
example : party_56fc0a052800_21 true (fun x => x == "有关部门") (fun _ => false) = false := by decide
example : party_56fc0a052800_21 true (fun x => x == "人民政府") (fun _ => false) = true := by decide

end LocalLaw.Supplement
