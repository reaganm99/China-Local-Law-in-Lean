import Std

/- 《乌海市工业用地土壤污染防治条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市工业用地土壤污染防治条例»

/- 原文
第十五条　市人民政府生态环境主管部门及其派出机构和其他负有土壤污染防治监督管理职责的部门，有权对从事可能造成土壤污染活动的工业企业和其他生产经营者以及生态环境技术服务机构等进行现场检查。
-/

/- 现场检查对象。具有法定监管权限的部门可以检查可能造成土壤污染的工业企业、其他生产经营者或生态环境技术服务机构 -/
def inspectionAuthorized (competent industrial otherOperator risky service : Bool) : Bool :=
  competent && (((industrial || otherOperator) && risky) || service)

theorem serviceInspection (industrial otherOperator risky : Bool) :
    inspectionAuthorized true industrial otherOperator risky true = true := by
  simp [inspectionAuthorized]

example : inspectionAuthorized true false true true false = true := by decide
example : inspectionAuthorized true true false false false = false := by decide
example : inspectionAuthorized false false false false true = false := by decide

/- 原文
第二十二条　经土壤污染风险评估报告评审表明，不需实施风险管控或者修复且可以安全利用的，由市人民政府生态环境主管部门会同自然资源等有关部门按规定将其移出污染地块名录。
-/

/- 移出污染地块名录。评审表明无需管控或修复且可安全利用时触发移出 -/
def removalRequired (reviewed needsControl needsRemediation safeUse : Bool) : Bool :=
  reviewed && !needsControl && !needsRemediation && safeUse

theorem removalConditions (needsControl needsRemediation safeUse : Bool) :
    removalRequired true needsControl needsRemediation safeUse = true ↔
      needsControl = false ∧ needsRemediation = false ∧ safeUse = true := by
  cases needsControl <;> cases needsRemediation <;> cases safeUse <;> decide

example : removalRequired true false false true = true := by decide
example : removalRequired true false true true = false := by decide
example : removalRequired false false false true = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市工业用地土壤污染防治条例»
