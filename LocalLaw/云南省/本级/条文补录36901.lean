import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二十三条（节选）　用人单位不得与职工订立免除或者减轻其对职工因工伤亡依法应当承担责任的任何协议。用人单位违反以上规定与职工订立的协议无效。
职工工伤免责协议的效力
-/
-- 限同一用人单位与职工所订协议，判断本条无效事由。法定因工伤亡责任另核。
def voidWorkAgreement_64f566872831_23 (employerEmployeeAgreement statutoryWorkLiability waiver reduction : Bool) : Bool :=
  employerEmployeeAgreement && statutoryWorkLiability && (waiver || reduction)
theorem rule_64f566872831_23 : voidWorkAgreement_64f566872831_23 true true true false = true ∧ voidWorkAgreement_64f566872831_23 true true false false = false := by decide
example : voidWorkAgreement_64f566872831_23 true true true false = true := by decide
example : voidWorkAgreement_64f566872831_23 true true false false = false := by decide
example : voidWorkAgreement_64f566872831_23 false true false true = false := by decide
example : voidWorkAgreement_64f566872831_23 true false true false = false := by decide

end LocalLaw.Supplement
