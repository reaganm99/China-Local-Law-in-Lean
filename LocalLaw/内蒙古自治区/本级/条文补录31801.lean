import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第十一条（节选）　职工与企业
列举的两种以上主体身份
-/
def party_71cb23cbecdd_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_71cb23cbecdd_11 (qualified : Bool) (status : String → Bool) :
    party_71cb23cbecdd_11 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_71cb23cbecdd_11]
example : party_71cb23cbecdd_11 true (fun x => x == "职工") = true := by decide
example : party_71cb23cbecdd_11 true (fun x => x == "企业") = true := by decide
example : party_71cb23cbecdd_11 true (fun _ => false) = false := by decide
example : party_71cb23cbecdd_11 false (fun _ => true) = false := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十条（节选）　法定代表人、主要负责人
列举的两种以上主体身份
-/
def party_71cb23cbecdd_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_71cb23cbecdd_20 (qualified : Bool) (status : String → Bool) :
    party_71cb23cbecdd_20 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_71cb23cbecdd_20]
example : party_71cb23cbecdd_20 true (fun x => x == "法定代表人") = true := by decide
example : party_71cb23cbecdd_20 true (fun x => x == "主要负责人") = true := by decide
example : party_71cb23cbecdd_20 true (fun _ => false) = false := by decide
example : party_71cb23cbecdd_20 false (fun _ => true) = false := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四十六条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_fc13c1e6f29c_46 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_fc13c1e6f29c_46 (qualified : Bool) (status : String → Bool) :
    party_fc13c1e6f29c_46 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_fc13c1e6f29c_46]
example : party_fc13c1e6f29c_46 true (fun x => x == "单位") = true := by decide
example : party_fc13c1e6f29c_46 true (fun x => x == "个人") = true := by decide
example : party_fc13c1e6f29c_46 true (fun _ => false) = false := by decide
example : party_fc13c1e6f29c_46 false (fun _ => true) = false := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十一条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_ac0b4c0a419e_31 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_ac0b4c0a419e_31 (qualified : Bool) (status : String → Bool) :
    party_ac0b4c0a419e_31 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_ac0b4c0a419e_31]
example : party_ac0b4c0a419e_31 true (fun x => x == "学校") = true := by decide
example : party_ac0b4c0a419e_31 true (fun x => x == "工作单位") = true := by decide
example : party_ac0b4c0a419e_31 true (fun _ => false) = false := by decide
example : party_ac0b4c0a419e_31 false (fun _ => true) = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_d307f81e550e_27 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_d307f81e550e_27 (qualified : Bool) (status : String → Bool) :
    party_d307f81e550e_27 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_d307f81e550e_27]
example : party_d307f81e550e_27 true (fun x => x == "单位") = true := by decide
example : party_d307f81e550e_27 true (fun x => x == "个人") = true := by decide
example : party_d307f81e550e_27 true (fun _ => false) = false := by decide
example : party_d307f81e550e_27 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
