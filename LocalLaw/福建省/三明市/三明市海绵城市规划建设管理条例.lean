import Std

/- 《三明市海绵城市规划建设管理条例》
三明市人民代表大会常务委员会 · 索引公布日 2024-05-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
-/

namespace LocalLaw.«福建省».«三明市».«三明市海绵城市规划建设管理条例»

/- 原文
第二十五条　建设、勘察、设计、施工、监理、施工图文件设计审查等单位违反本条例规定的行为，依照有关规定记入建筑市场信用监管系统。
-/

/- 建筑市场信用监管。建设、勘察、设计、施工、监理、施工图文件设计审查等单位违反本条例的，依有关规定记入建筑市场信用监管系统。 -/
inductive MarketEntity where
  | developer | surveyor | designer | contractor | supervisor | drawingReviewer
  | otherCovered | outsideScope
  deriving DecidableEq

def creditRecordRequired (entity : MarketEntity)
    (violatesOrdinance meetsRecordingRules : Bool) : Bool :=
  decide (entity ≠ .outsideScope) && violatesOrdinance && meetsRecordingRules

theorem violationMeetingCreditRulesRecorded (entity : MarketEntity)
    (covered : entity ≠ .outsideScope) :
    creditRecordRequired entity true true = true := by
  simp [creditRecordRequired, covered]

example : creditRecordRequired .drawingReviewer true true = true := by decide
example : creditRecordRequired .supervisor false true = false := by decide
example : creditRecordRequired .surveyor true false = false := by decide
example : creditRecordRequired .outsideScope true true = false := by decide

end LocalLaw.«福建省».«三明市».«三明市海绵城市规划建设管理条例»
