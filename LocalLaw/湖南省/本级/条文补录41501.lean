import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十二条（节选）　学生之间，一方蓄意或者恶意通过肢体、语言以及网络等手段实施欺压、侮辱，有下列行为并造成另一方人身伤害、财产损失或者精神损害的，应当认定为欺凌行为：（一）殴打、脚踢、掌掴、抓咬、推撞、拉扯等侵犯他人身体或者恐吓威胁他人；
学生欺凌认定的条件
-/
-- 列举行为类别由外部核实，损害须因该行为发生，仅核对总条件。
def appliesTo_b35fcc6b4aaa_12 (betweenStudents deliberate malicious bullyingOrInsult listedAction personalInjury propertyLoss mentalHarm : Bool) : Bool :=
  betweenStudents && (deliberate || malicious) && bullyingOrInsult && listedAction && (personalInjury || propertyLoss || mentalHarm)
theorem rule_b35fcc6b4aaa_12 : appliesTo_b35fcc6b4aaa_12 true false true true true false false true = true ∧ appliesTo_b35fcc6b4aaa_12 false false true true true false false true = false := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true true true false false true = true := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true true true false true false = true := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true true true true false false = true := by decide
example : appliesTo_b35fcc6b4aaa_12 true true false true true false false true = true := by decide
example : appliesTo_b35fcc6b4aaa_12 true true false true true false true false = true := by decide
example : appliesTo_b35fcc6b4aaa_12 true true false true true true false false = true := by decide
example : appliesTo_b35fcc6b4aaa_12 false false true true true false false true = false := by decide
example : appliesTo_b35fcc6b4aaa_12 true false false true true false false true = false := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true false true false false true = false := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true true false false false true = false := by decide
example : appliesTo_b35fcc6b4aaa_12 true false true true true false false false = false := by decide

end LocalLaw.Supplement
