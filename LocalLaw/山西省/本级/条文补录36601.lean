import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十七条（节选）　企业职工（代表）大会所需经费，在企业管理费中列支。
补偿期间、支出承担与调换方式
-/
def congressExpense_eae9ad3893a9_27 (employeeMeeting representativeMeeting : Bool) (account : String) : Bool :=
  (employeeMeeting || representativeMeeting) && account == "企业管理费"
theorem rule_eae9ad3893a9_27 (s : String) : congressExpense_eae9ad3893a9_27 true false s = true ↔ s = "企业管理费" := by simp [congressExpense_eae9ad3893a9_27]
example : congressExpense_eae9ad3893a9_27 false true "企业管理费" = true := by decide
example : congressExpense_eae9ad3893a9_27 true false "其他" = false := by decide
example : congressExpense_eae9ad3893a9_27 false false "企业管理费" = false := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十一条（节选）　女职工生育或者流产的医疗费用，按照生育保险规定的项目和标准从生育保险基金中支付；未参加生育保险或欠缴生育保险费的，由用人单位支付。
补偿期间、支出承担与调换方式
-/
-- 仅核第一款的支付人，项目和标准另核。
def benefitPayer_3dd6d638f74d_21 (covered insured inArrears : Bool) : Option String :=
  if !covered then none else if !insured || inArrears then some "用人单位" else some "生育保险基金"
theorem rule_3dd6d638f74d_21 (insured : Bool) : benefitPayer_3dd6d638f74d_21 true insured true = some "用人单位" := by
  cases insured <;> decide
example : benefitPayer_3dd6d638f74d_21 true true false = some "生育保险基金" := by decide
example : benefitPayer_3dd6d638f74d_21 true false false = some "用人单位" := by decide
example : benefitPayer_3dd6d638f74d_21 false true false = none := by decide

end LocalLaw.Supplement
