import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第七条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_233cc09763ac_7 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_7 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_233cc09763ac_7]
example : party_233cc09763ac_7 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_7 true (fun x => x == "组织") = true := by decide
example : party_233cc09763ac_7 true (fun _ => false) = false := by decide
example : party_233cc09763ac_7 false (fun _ => true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_19 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_233cc09763ac_19 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_19 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_233cc09763ac_19]
example : party_233cc09763ac_19 true (fun x => x == "单位") = true := by decide
example : party_233cc09763ac_19 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_19 true (fun _ => false) = false := by decide
example : party_233cc09763ac_19 false (fun _ => true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_233cc09763ac_20 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_20 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_233cc09763ac_20]
example : party_233cc09763ac_20 true (fun x => x == "单位") = true := by decide
example : party_233cc09763ac_20 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_20 true (fun _ => false) = false := by decide
example : party_233cc09763ac_20 false (fun _ => true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第二十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_22 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_233cc09763ac_22 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_22 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_233cc09763ac_22]
example : party_233cc09763ac_22 true (fun x => x == "单位") = true := by decide
example : party_233cc09763ac_22 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_22 true (fun _ => false) = false := by decide
example : party_233cc09763ac_22 false (fun _ => true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十三条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_33 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_233cc09763ac_33 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_33 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_233cc09763ac_33]
example : party_233cc09763ac_33 true (fun x => x == "单位") = true := by decide
example : party_233cc09763ac_33 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_33 true (fun _ => false) = false := by decide
example : party_233cc09763ac_33 false (fun _ => true) = false := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十五条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_233cc09763ac_35 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_233cc09763ac_35 (qualified : Bool) (status : String → Bool) :
    party_233cc09763ac_35 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_233cc09763ac_35]
example : party_233cc09763ac_35 true (fun x => x == "个人") = true := by decide
example : party_233cc09763ac_35 true (fun x => x == "组织") = true := by decide
example : party_233cc09763ac_35 true (fun _ => false) = false := by decide
example : party_233cc09763ac_35 false (fun _ => true) = false := by decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第十一条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_c5e5fcb31220_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_c5e5fcb31220_11 (qualified : Bool) (status : String → Bool) :
    party_c5e5fcb31220_11 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_c5e5fcb31220_11]
example : party_c5e5fcb31220_11 true (fun x => x == "企业") = true := by decide
example : party_c5e5fcb31220_11 true (fun x => x == "事业单位") = true := by decide
example : party_c5e5fcb31220_11 true (fun _ => false) = false := by decide
example : party_c5e5fcb31220_11 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
