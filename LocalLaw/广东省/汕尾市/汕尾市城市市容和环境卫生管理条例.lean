import Std

/- 《汕尾市城市市容和环境卫生管理条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作实行统一领导、属地管理、分区负责、专业服务、公众参与、社会监督的原则。
-/

/- 公众参与和社会监督原则。市容和环境卫生管理实行公众参与、社会监督等原则。 -/
def coversPublicGovernancePrinciples (participation oversight : Bool) : Bool :=
  participation && oversight
theorem publicParticipationAloneIsIncomplete : coversPublicGovernancePrinciples true false = false := by
  rfl
example : coversPublicGovernancePrinciples true true = true := by decide
example : coversPublicGovernancePrinciples true false = false := by decide

/- 原文
第十六条　市容和环境卫生责任区的责任人履行下列义务：
（一）保持市容整洁，无乱摆卖、乱张贴、乱涂画、乱吊挂、乱堆放、乱开挖、乱搭建、乱设置广告设施等现象；
（二）保持环境卫生整洁，无暴露垃圾、污水、污迹、余泥渣土，无鼠、蚊、蝇、蟑螂、蚤类等病媒生物孳生地，无违法饲养禽畜；
（三）按规定设置环境卫生设施，并保持完好、整洁。
-/

/- 责任区环境卫生设施义务。责任人按规定设置环境卫生设施，并保持完好、整洁。 -/
def satisfiesSanitationFacilityDuty (properSetup intact clean : Bool) : Bool :=
  properSetup && intact && clean
theorem facilityMaintenanceDoesNotFulfillSetup (intact clean : Bool) : satisfiesSanitationFacilityDuty false intact clean = false := by
  rfl
example : satisfiesSanitationFacilityDuty true true true = true := by decide
example : satisfiesSanitationFacilityDuty false true true = false := by decide

/- 原文
第十七条　市容和环境卫生责任区的责任人对责任区内违反市容和环境卫生管理规定的行为，有权予以制止，并向市容和环境卫生行政主管部门报告。
-/

/- 责任区违法行为的报告权。责任区责任人可以将区内违反市容和环境卫生管理规定的行为向主管部门报告。 -/
def mayReportAreaViolation (responsible inside violatesRules : Bool) : Bool :=
  responsible && inside && violatesRules
theorem outsideDoesNotTriggerAreaReporting (responsible violatesRules : Bool) : mayReportAreaViolation responsible false violatesRules = false := by
  cases responsible <;> rfl
example : mayReportAreaViolation true true true = true := by decide
example : mayReportAreaViolation true false true = false := by decide

/- 原文
第四十九条　侮辱、殴打市容和环境卫生管理执法人员，或者以暴力、胁迫等方法阻挠其执行职务的，或者侮辱、殴打市容和环境卫生作业人员的，由公安机关依法予以治安处罚；涉嫌犯罪的，依法移送司法机关追究刑事责任。
-/

/- 涉嫌犯罪案件的移送程序。在本条所涉案件中，涉嫌犯罪的依法移送司法机关。 -/
def mustReferCoveredCase (coveredCase suspectedCrime : Bool) : Bool :=
  coveredCase && suspectedCrime
theorem suspectedCoveredCaseTriggersReferral : mustReferCoveredCase true true = true := by
  rfl
example : mustReferCoveredCase true true = true := by decide
example : mustReferCoveredCase true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市城市市容和环境卫生管理条例»
