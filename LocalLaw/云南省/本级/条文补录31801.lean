import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十八条（节选）　职工与企业
列举的两种以上主体身份
-/
def party_7f8c9d6542a0_18 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_7f8c9d6542a0_18 (qualified : Bool) (status : String → Bool) :
    party_7f8c9d6542a0_18 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_7f8c9d6542a0_18]
example : party_7f8c9d6542a0_18 true (fun x => x == "职工") = true := by decide
example : party_7f8c9d6542a0_18 true (fun x => x == "企业") = true := by decide
example : party_7f8c9d6542a0_18 true (fun _ => false) = false := by decide
example : party_7f8c9d6542a0_18 false (fun _ => true) = false := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三条（节选）　企业与职工
列举的两种以上主体身份
-/
def party_0cffaca70271_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "职工" = true ∨ status "企业" = true))
theorem rule_0cffaca70271_3 (qualified : Bool) (status : String → Bool) :
    party_0cffaca70271_3 qualified status = true ↔ qualified = true ∧ (status "职工" = true ∨ status "企业" = true) := by simp [party_0cffaca70271_3]
example : party_0cffaca70271_3 true (fun x => x == "职工") = true := by decide
example : party_0cffaca70271_3 true (fun x => x == "企业") = true := by decide
example : party_0cffaca70271_3 true (fun _ => false) = false := by decide
example : party_0cffaca70271_3 false (fun _ => true) = false := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十六条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_d0a85bb772f3_36 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_d0a85bb772f3_36 (qualified : Bool) (status : String → Bool) :
    party_d0a85bb772f3_36 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_d0a85bb772f3_36]
example : party_d0a85bb772f3_36 true (fun x => x == "父母") = true := by decide
example : party_d0a85bb772f3_36 true (fun x => x == "其他监护人") = true := by decide
example : party_d0a85bb772f3_36 true (fun _ => false) = false := by decide
example : party_d0a85bb772f3_36 false (fun _ => true) = false := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第七条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_729dd2e81900_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_729dd2e81900_7 (qualified : Bool) (status : String → Bool) :
    party_729dd2e81900_7 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_729dd2e81900_7]
example : party_729dd2e81900_7 true (fun x => x == "企业") = true := by decide
example : party_729dd2e81900_7 true (fun x => x == "事业单位") = true := by decide
example : party_729dd2e81900_7 true (fun _ => false) = false := by decide
example : party_729dd2e81900_7 false (fun _ => true) = false := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第五条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_9e3bf129cc3b_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_9e3bf129cc3b_5 (qualified : Bool) (status : String → Bool) :
    party_9e3bf129cc3b_5 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_9e3bf129cc3b_5]
example : party_9e3bf129cc3b_5 true (fun x => x == "国家机关") = true := by decide
example : party_9e3bf129cc3b_5 true (fun x => x == "事业单位") = true := by decide
example : party_9e3bf129cc3b_5 true (fun _ => false) = false := by decide
example : party_9e3bf129cc3b_5 false (fun _ => true) = false := by decide

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第六条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_1b19e59470e3_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_1b19e59470e3_6 (qualified : Bool) (status : String → Bool) :
    party_1b19e59470e3_6 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_1b19e59470e3_6]
example : party_1b19e59470e3_6 true (fun x => x == "企业") = true := by decide
example : party_1b19e59470e3_6 true (fun x => x == "事业单位") = true := by decide
example : party_1b19e59470e3_6 true (fun _ => false) = false := by decide
example : party_1b19e59470e3_6 false (fun _ => true) = false := by decide

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第四十条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_73c3d006b287_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_73c3d006b287_40 (qualified : Bool) (status : String → Bool) :
    party_73c3d006b287_40 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_73c3d006b287_40]
example : party_73c3d006b287_40 true (fun x => x == "个人") = true := by decide
example : party_73c3d006b287_40 true (fun x => x == "组织") = true := by decide
example : party_73c3d006b287_40 true (fun _ => false) = false := by decide
example : party_73c3d006b287_40 false (fun _ => true) = false := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十三条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_ad2cf94bfbcd_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_ad2cf94bfbcd_23 (qualified : Bool) (status : String → Bool) :
    party_ad2cf94bfbcd_23 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_ad2cf94bfbcd_23]
example : party_ad2cf94bfbcd_23 true (fun x => x == "父母") = true := by decide
example : party_ad2cf94bfbcd_23 true (fun x => x == "其他监护人") = true := by decide
example : party_ad2cf94bfbcd_23 true (fun _ => false) = false := by decide
example : party_ad2cf94bfbcd_23 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
