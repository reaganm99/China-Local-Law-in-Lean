import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第四条（节选）　任何单位或者个人
列举的两种以上主体身份
-/
def party_a0f76a8a81c4_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_a0f76a8a81c4_4 (qualified : Bool) (status : String → Bool) :
    party_a0f76a8a81c4_4 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_a0f76a8a81c4_4]
example : party_a0f76a8a81c4_4 true (fun x => x == "单位") = true := by decide
example : party_a0f76a8a81c4_4 true (fun x => x == "个人") = true := by decide
example : party_a0f76a8a81c4_4 true (fun _ => false) = false := by decide
example : party_a0f76a8a81c4_4 false (fun _ => true) = false := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第六条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_028a31227bda_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_028a31227bda_6 (qualified : Bool) (status : String → Bool) :
    party_028a31227bda_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_028a31227bda_6]
example : party_028a31227bda_6 true (fun x => x == "单位") = true := by decide
example : party_028a31227bda_6 true (fun x => x == "个人") = true := by decide
example : party_028a31227bda_6 true (fun _ => false) = false := by decide
example : party_028a31227bda_6 false (fun _ => true) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第九条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_7b8bcce6671f_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_7b8bcce6671f_9 (qualified : Bool) (status : String → Bool) :
    party_7b8bcce6671f_9 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_7b8bcce6671f_9]
example : party_7b8bcce6671f_9 true (fun x => x == "企业") = true := by decide
example : party_7b8bcce6671f_9 true (fun x => x == "事业单位") = true := by decide
example : party_7b8bcce6671f_9 true (fun _ => false) = false := by decide
example : party_7b8bcce6671f_9 false (fun _ => true) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三十五条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_7b8bcce6671f_35 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_7b8bcce6671f_35 (qualified : Bool) (status : String → Bool) :
    party_7b8bcce6671f_35 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_7b8bcce6671f_35]
example : party_7b8bcce6671f_35 true (fun x => x == "企业") = true := by decide
example : party_7b8bcce6671f_35 true (fun x => x == "事业单位") = true := by decide
example : party_7b8bcce6671f_35 true (fun _ => false) = false := by decide
example : party_7b8bcce6671f_35 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
