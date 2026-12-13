import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第七条（节选）　人民政府及其有关部门
单位和所属人员的关联身份
-/
def party_1a48c0d79d73_7 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)))
theorem rule_1a48c0d79d73_7 (qualified : Bool) (status affiliation : String → Bool) :
    party_1a48c0d79d73_7 qualified status affiliation = true ↔ qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)) := by simp [party_1a48c0d79d73_7]
example : party_1a48c0d79d73_7 true (fun x => x == "有关部门") (fun _ => true) = true := by decide
example : party_1a48c0d79d73_7 true (fun x => x == "有关部门") (fun _ => false) = false := by decide
example : party_1a48c0d79d73_7 true (fun x => x == "人民政府") (fun _ => false) = true := by decide

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第九条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_60835743f05b_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_60835743f05b_9 (qualified : Bool) (status : String → Bool) :
    party_60835743f05b_9 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_60835743f05b_9]
example : party_60835743f05b_9 true (fun x => x == "企业") = true := by decide
example : party_60835743f05b_9 true (fun x => x == "事业单位") = true := by decide
example : party_60835743f05b_9 true (fun _ => false) = false := by decide
example : party_60835743f05b_9 false (fun _ => true) = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十一条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_cdf282c000bd_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_cdf282c000bd_21 (qualified : Bool) (status : String → Bool) :
    party_cdf282c000bd_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_cdf282c000bd_21]
example : party_cdf282c000bd_21 true (fun x => x == "单位") = true := by decide
example : party_cdf282c000bd_21 true (fun x => x == "个人") = true := by decide
example : party_cdf282c000bd_21 true (fun _ => false) = false := by decide
example : party_cdf282c000bd_21 false (fun _ => true) = false := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_ef8e53219b83_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ef8e53219b83_5 (qualified : Bool) (status : String → Bool) :
    party_ef8e53219b83_5 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ef8e53219b83_5]
example : party_ef8e53219b83_5 true (fun x => x == "单位") = true := by decide
example : party_ef8e53219b83_5 true (fun x => x == "个人") = true := by decide
example : party_ef8e53219b83_5 true (fun _ => false) = false := by decide
example : party_ef8e53219b83_5 false (fun _ => true) = false := by decide

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十七条（节选）　主管部门及其工作人员
单位和所属人员的关联身份
-/
def party_87af5dab2e76_27 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)))
theorem rule_87af5dab2e76_27 (qualified : Bool) (status affiliation : String → Bool) :
    party_87af5dab2e76_27 qualified status affiliation = true ↔ qualified = true ∧ (status "主管部门" = true ∨ (status "工作人员" = true ∧ affiliation "主管部门" = true)) := by simp [party_87af5dab2e76_27]
example : party_87af5dab2e76_27 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_87af5dab2e76_27 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_87af5dab2e76_27 true (fun x => x == "主管部门") (fun _ => false) = true := by decide

end LocalLaw.Supplement
