import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第四十六条（节选）　金融机构和特定非金融机构对国家反恐怖主义工作领导机构的办事机构公告的恐怖活动组织和人员的资金或者其他资产，未立即冻结，造成有关资金或者其他资产转移等严重后果，或者一年内两次以上未依法立即冻结恐怖活动组织和人员的资金或者其他资产的，按照反恐怖主义法第八十三条规定的情节严重的情形予以处罚。
分项核对（金融机构资产冻结处罚转引）
-/
-- 限公告所涉资产。两个法定分支分别为未立即冻结且后果严重，或一年内至少两次未依法立即冻结。只译转引第八十三条情节严重的条件。
def appliesTo_e6d1aa177d08_46 (financialInstitution designatedNonfinancial publicListAssets missedImmediateFreeze graveConsequence repeatedWithinYear : Bool) : Bool :=
  (financialInstitution || designatedNonfinancial) && (publicListAssets && ((missedImmediateFreeze && graveConsequence) || repeatedWithinYear))
theorem rule_e6d1aa177d08_46 (financialInstitution designatedNonfinancial publicListAssets missedImmediateFreeze graveConsequence repeatedWithinYear : Bool) :
    appliesTo_e6d1aa177d08_46 financialInstitution designatedNonfinancial publicListAssets missedImmediateFreeze graveConsequence repeatedWithinYear = true ↔ (financialInstitution = true ∨ designatedNonfinancial = true) ∧ (publicListAssets = true ∧ ((missedImmediateFreeze = true ∧ graveConsequence = true) ∨ repeatedWithinYear = true)) := by
  simp [appliesTo_e6d1aa177d08_46]
example : appliesTo_e6d1aa177d08_46 true true true true true true = true := by decide
example : appliesTo_e6d1aa177d08_46 true true true true true false = true := by decide
example : appliesTo_e6d1aa177d08_46 true true true true false true = true := by decide
example : appliesTo_e6d1aa177d08_46 true true true false true true = true := by decide
example : appliesTo_e6d1aa177d08_46 true true true false false true = true := by decide
example : appliesTo_e6d1aa177d08_46 true true true true false false = false := by decide
example : appliesTo_e6d1aa177d08_46 true true true false true false = false := by decide
example : appliesTo_e6d1aa177d08_46 true true true false false false = false := by decide
example : appliesTo_e6d1aa177d08_46 true true false true true true = false := by decide
example : appliesTo_e6d1aa177d08_46 true true false true true false = false := by decide

end LocalLaw.Supplement
