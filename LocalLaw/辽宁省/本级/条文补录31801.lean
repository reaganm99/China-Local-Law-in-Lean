import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十一条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_c68baed0e66b_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_c68baed0e66b_11 (qualified : Bool) (status : String → Bool) :
    party_c68baed0e66b_11 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_c68baed0e66b_11]
example : party_c68baed0e66b_11 true (fun x => x == "单位") = true := by decide
example : party_c68baed0e66b_11 true (fun x => x == "个人") = true := by decide
example : party_c68baed0e66b_11 true (fun _ => false) = false := by decide
example : party_c68baed0e66b_11 false (fun _ => true) = false := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_484b83c44705_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_484b83c44705_20 (qualified : Bool) (status : String → Bool) :
    party_484b83c44705_20 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_484b83c44705_20]
example : party_484b83c44705_20 true (fun x => x == "单位") = true := by decide
example : party_484b83c44705_20 true (fun x => x == "个人") = true := by decide
example : party_484b83c44705_20 true (fun _ => false) = false := by decide
example : party_484b83c44705_20 false (fun _ => true) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十八条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_5f807ff1a5ba_48 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_5f807ff1a5ba_48 (qualified : Bool) (status : String → Bool) :
    party_5f807ff1a5ba_48 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_5f807ff1a5ba_48]
example : party_5f807ff1a5ba_48 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_5f807ff1a5ba_48 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_5f807ff1a5ba_48 true (fun _ => false) = false := by decide
example : party_5f807ff1a5ba_48 false (fun _ => true) = false := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十九条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_d7cc887e46a1_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_d7cc887e46a1_29 (qualified : Bool) (status : String → Bool) :
    party_d7cc887e46a1_29 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_d7cc887e46a1_29]
example : party_d7cc887e46a1_29 true (fun x => x == "学校") = true := by decide
example : party_d7cc887e46a1_29 true (fun x => x == "工作单位") = true := by decide
example : party_d7cc887e46a1_29 true (fun _ => false) = false := by decide
example : party_d7cc887e46a1_29 false (fun _ => true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_a57b32c2d1d4_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_a57b32c2d1d4_20 (qualified : Bool) (status : String → Bool) :
    party_a57b32c2d1d4_20 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_a57b32c2d1d4_20]
example : party_a57b32c2d1d4_20 true (fun x => x == "单位") = true := by decide
example : party_a57b32c2d1d4_20 true (fun x => x == "个人") = true := by decide
example : party_a57b32c2d1d4_20 true (fun _ => false) = false := by decide
example : party_a57b32c2d1d4_20 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
