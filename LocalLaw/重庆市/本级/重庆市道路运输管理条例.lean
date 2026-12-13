import Std

/- 《重庆市道路运输管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
-/

namespace LocalLaw.«重庆市».«本级».«重庆市道路运输管理条例»

/- 原文
第六十八条　交通运输综合行政执法机构可以通过监控设施设备、汽车行驶记录仪、卫星定位系统等，收集证据，固定有关违法事实，依法对违法行为予以处理、处罚。
-/

/- 交通执法的证据与处理程序。综合执法机构可以依法利用所列资料收集固定证据并依法处理处罚。 -/
def roadTransportEnforcementProcedure (competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty : Bool) : Bool :=
  competentTransportAuthority && evidenceLawfullyCollected && factsDocumented && lawfulHandlingOrPenalty

theorem roadTransportEnforcementProcedureIff (competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty : Bool) :
    roadTransportEnforcementProcedure competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty = true ↔ competentTransportAuthority = true ∧ evidenceLawfullyCollected = true ∧ factsDocumented = true ∧ lawfulHandlingOrPenalty = true := by
  simp [roadTransportEnforcementProcedure, Bool.and_eq_true, and_assoc]

example : roadTransportEnforcementProcedure true true true true = true := by decide
example : roadTransportEnforcementProcedure false true true true = false := by decide
example : roadTransportEnforcementProcedure true false true true = false := by decide
example : roadTransportEnforcementProcedure true true false true = false := by decide
example : roadTransportEnforcementProcedure true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市道路运输管理条例»
