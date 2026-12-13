import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十四条（节选）　企业职工（代表）大会所需经费，在企业管理费中列支。
补偿期间、支出承担与调换方式
-/
def congressExpense_4217b32fbe9f_14 (employeeMeeting representativeMeeting : Bool) (account : String) : Bool :=
  (employeeMeeting || representativeMeeting) && account == "企业管理费"
theorem rule_4217b32fbe9f_14 (s : String) : congressExpense_4217b32fbe9f_14 true false s = true ↔ s = "企业管理费" := by simp [congressExpense_4217b32fbe9f_14]
example : congressExpense_4217b32fbe9f_14 false true "企业管理费" = true := by decide
example : congressExpense_4217b32fbe9f_14 true false "其他" = false := by decide
example : congressExpense_4217b32fbe9f_14 false false "企业管理费" = false := by decide

end LocalLaw.Supplement
