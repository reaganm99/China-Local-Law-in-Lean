import Std

/- 《锦州市海岸带保护与利用管理条例》
锦州市人民代表大会常务委员会 · 索引公布日 2025-10-17，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市海岸带保护与利用管理条例»

/- 原文
第十条　除港口管理区、海洋特别保护区等经依法批准封闭的区域外，任何单位和个人不得非法圈占、封闭海域、沙滩等区域，不得限制他人正常通行。
-/

/- 海域、沙滩等区域的通行。经依法批准封闭的区域适用本条所列例外 -/
def violatesPassageRule (coveredArea approvedClosure restrictsNormalPassage : Bool) : Bool :=
  coveredArea && !approvedClosure && restrictsNormalPassage

theorem unapprovedAreaWithRestrictedPassage (coveredArea restrictsNormalPassage : Bool) :
    violatesPassageRule coveredArea false restrictsNormalPassage = true ↔
      coveredArea = true ∧ restrictsNormalPassage = true := by
  cases coveredArea <;> cases restrictsNormalPassage <;> decide

example : violatesPassageRule true false true = true := by decide
example : violatesPassageRule true true true = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市海岸带保护与利用管理条例»
