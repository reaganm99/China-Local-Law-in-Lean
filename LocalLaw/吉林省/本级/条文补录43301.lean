import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十四条（节选）　违反检疫程序，出具虚假检疫证明的和弄虚作假取得官方兽医资格的，由原任命机关撤销对官方兽医的任命。
原任命机关撤销任命的两类事由
-/
-- 限官方兽医，违反检疫程序并出具虚假证明或以弄虚作假方式取得资格。
def appliesTo_788e56ce49a4_54 (procedureBreached falseCertificate fraudulentQualification : Bool) : Bool :=
  (procedureBreached && falseCertificate) || fraudulentQualification
theorem rule_788e56ce49a4_54 : appliesTo_788e56ce49a4_54 false false true = true ∧ appliesTo_788e56ce49a4_54 false true false = false := by decide
example : appliesTo_788e56ce49a4_54 false false true = true := by decide
example : appliesTo_788e56ce49a4_54 true true false = true := by decide
example : appliesTo_788e56ce49a4_54 false true false = false := by decide
example : appliesTo_788e56ce49a4_54 true false false = false := by decide
example : appliesTo_788e56ce49a4_54 false false false = false := by decide

end LocalLaw.Supplement
