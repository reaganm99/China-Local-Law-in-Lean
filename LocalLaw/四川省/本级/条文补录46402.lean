import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第四十一条（节选）　电信、互联网、金融业务经营者、服务提供者未落实实名查验、身份信息存储管理等制度，经主管部门责令改正后仍拒不改正，造成涉嫌恐怖活动调查延误的，按照《中华人民共和国反恐怖主义法》第八十六条第一款规定的情节严重的情形予以处罚。
分项核对（拒不改正与调查延误）
-/
-- 限所列经营者或服务提供者，须未落实列明制度、经主管部门责令改正后仍拒不改正且导致所指调查延误，只判断转引情节严重分支。
def appliesTo_2734ba00ba2a_41 (coveredProvider systemOmitted correctionOrdered stillRefuses causedDelay : Bool) : Bool :=
  coveredProvider && (systemOmitted && (correctionOrdered && (stillRefuses && causedDelay)))
theorem rule_2734ba00ba2a_41 (coveredProvider systemOmitted correctionOrdered stillRefuses causedDelay : Bool) :
    appliesTo_2734ba00ba2a_41 coveredProvider systemOmitted correctionOrdered stillRefuses causedDelay = true ↔ coveredProvider = true ∧ (systemOmitted = true ∧ (correctionOrdered = true ∧ (stillRefuses = true ∧ causedDelay = true))) := by
  simp [appliesTo_2734ba00ba2a_41]
example : appliesTo_2734ba00ba2a_41 true true true true true = true := by decide
example : appliesTo_2734ba00ba2a_41 true true true true false = false := by decide
example : appliesTo_2734ba00ba2a_41 true true true false true = false := by decide
example : appliesTo_2734ba00ba2a_41 true true true false false = false := by decide
example : appliesTo_2734ba00ba2a_41 true true false true true = false := by decide
example : appliesTo_2734ba00ba2a_41 true true false true false = false := by decide

end LocalLaw.Supplement
