import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十二条（节选）　发生在学生之间，一方蓄意或者恶意通过肢体、语言及网络等手段实施欺压、侮辱，造成另一方人身伤害、财产损失或者精神损害的行为可以认定为学生欺凌，具体包括：（一）殴打、脚踢、掌掴、抓咬、推撞、拉扯等侵犯他人身体或者恐吓威胁他人；
学生欺凌可以认定的构成
-/
-- 行为与结果须有因果关系，仅判断可以认定的条件，不自动认定个案。
def appliesTo_4bf38e4a815f_32 (students intentional malicious oppression insult bodilyHarm propertyLoss mentalHarm : Bool) : Bool :=
  students && (intentional || malicious) && (oppression || insult) && (bodilyHarm || propertyLoss || mentalHarm)
theorem rule_4bf38e4a815f_32 : appliesTo_4bf38e4a815f_32 true false true false true false false true = true ∧ appliesTo_4bf38e4a815f_32 false false true false true false false true = false := by decide
example : appliesTo_4bf38e4a815f_32 true false true false true false false true = true := by decide
example : appliesTo_4bf38e4a815f_32 true false true false true false true false = true := by decide
example : appliesTo_4bf38e4a815f_32 true false true false true true false false = true := by decide
example : appliesTo_4bf38e4a815f_32 true false true true false false false true = true := by decide
example : appliesTo_4bf38e4a815f_32 true false true true false false true false = true := by decide
example : appliesTo_4bf38e4a815f_32 true false true true false true false false = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false false true false false true = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false false true false true false = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false false true true false false = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false true false false false true = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false true false false true false = true := by decide
example : appliesTo_4bf38e4a815f_32 true true false true false true false false = true := by decide
example : appliesTo_4bf38e4a815f_32 false false true false true false false true = false := by decide
example : appliesTo_4bf38e4a815f_32 true false false false true false false true = false := by decide
example : appliesTo_4bf38e4a815f_32 true false true false false false false true = false := by decide
example : appliesTo_4bf38e4a815f_32 true false true false true false false false = false := by decide

end LocalLaw.Supplement
