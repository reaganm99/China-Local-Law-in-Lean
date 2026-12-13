import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_5717aae8232a_39 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_5717aae8232a_39 (qualified : Bool) (status : String → Bool) :
    party_5717aae8232a_39 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_5717aae8232a_39]
example : party_5717aae8232a_39 true (fun x => x == "单位") = true := by decide
example : party_5717aae8232a_39 true (fun x => x == "个人") = true := by decide
example : party_5717aae8232a_39 true (fun _ => false) = false := by decide
example : party_5717aae8232a_39 false (fun _ => true) = false := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_056e36bc6b07_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_056e36bc6b07_40 (qualified : Bool) (status : String → Bool) :
    party_056e36bc6b07_40 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_056e36bc6b07_40]
example : party_056e36bc6b07_40 true (fun x => x == "学校") = true := by decide
example : party_056e36bc6b07_40 true (fun x => x == "工作单位") = true := by decide
example : party_056e36bc6b07_40 true (fun _ => false) = false := by decide
example : party_056e36bc6b07_40 false (fun _ => true) = false := by decide

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十四条（节选）　职工与企业
列举的两种以上主体身份
-/
def party_b99f33e7e036_24 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_b99f33e7e036_24 (qualified : Bool) (status : String → Bool) :
    party_b99f33e7e036_24 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_b99f33e7e036_24]
example : party_b99f33e7e036_24 true (fun x => x == "职工") = true := by decide
example : party_b99f33e7e036_24 true (fun x => x == "企业") = true := by decide
example : party_b99f33e7e036_24 true (fun _ => false) = false := by decide
example : party_b99f33e7e036_24 false (fun _ => true) = false := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第三条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_4f44749c8740_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_4f44749c8740_3 (qualified : Bool) (status : String → Bool) :
    party_4f44749c8740_3 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_4f44749c8740_3]
example : party_4f44749c8740_3 true (fun x => x == "个人") = true := by decide
example : party_4f44749c8740_3 true (fun x => x == "组织") = true := by decide
example : party_4f44749c8740_3 true (fun _ => false) = false := by decide
example : party_4f44749c8740_3 false (fun _ => true) = false := by decide

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十一条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_227739402b9a_41 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_227739402b9a_41 (qualified : Bool) (status : String → Bool) :
    party_227739402b9a_41 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_227739402b9a_41]
example : party_227739402b9a_41 true (fun x => x == "单位") = true := by decide
example : party_227739402b9a_41 true (fun x => x == "个人") = true := by decide
example : party_227739402b9a_41 true (fun _ => false) = false := by decide
example : party_227739402b9a_41 false (fun _ => true) = false := by decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十二条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_14f0b1457cd0_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_14f0b1457cd0_32 (qualified : Bool) (status : String → Bool) :
    party_14f0b1457cd0_32 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_14f0b1457cd0_32]
example : party_14f0b1457cd0_32 true (fun x => x == "单位") = true := by decide
example : party_14f0b1457cd0_32 true (fun x => x == "个人") = true := by decide
example : party_14f0b1457cd0_32 true (fun _ => false) = false := by decide
example : party_14f0b1457cd0_32 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
