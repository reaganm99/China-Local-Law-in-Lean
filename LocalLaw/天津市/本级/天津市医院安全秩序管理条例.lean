import Std

/- 《天津市医院安全秩序管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-01-09，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
-/

namespace LocalLaw.«天津市».«天津市医院安全秩序管理条例»

/- 原文
第十七条　医院应当在显要位置设置就医流程指导图和导诊标识，提供导诊服务，方便患者就诊。当候诊患者过多、等候时间过长时，医院应当采取措施及时疏导。
-/

/- 末句所列候诊疏导义务。医院在候诊患者过多且等候时间过长时，应当采取措施及时疏导。两个条件的事实判断均作为输入。 -/
def waitingAreaGuidanceRequired (tooManyWaiting waitTooLong : Bool) : Bool :=
  tooManyWaiting && waitTooLong

theorem waitingTimeConditionIsNecessary (tooManyWaiting : Bool) :
    waitingAreaGuidanceRequired tooManyWaiting false = false := by
  cases tooManyWaiting <;> decide

example : waitingAreaGuidanceRequired true true = true := by decide
example : waitingAreaGuidanceRequired false true = false := by decide
example : waitingAreaGuidanceRequired true false = false := by decide

end LocalLaw.«天津市».«天津市医院安全秩序管理条例»


/- 《天津市医院安全秩序管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-01-09，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
-/

namespace LocalLaw.«天津市».«本级».«天津市医院安全秩序管理条例».Extra11

/- 原文
第十一条　医院应当按照有关规定和标准配备必要的安全防护设备及监控报警设施，保证其正常运转，医院内各主要出入口、主要通道、重点区域、重点部门监控视频全覆盖。
医院应当设置安全监控中心。三级医院和有条件的二级医院的安全监控中心应当设置应急报警装置并与公安机关联网。
-/

/- 医院安全管理义务。医院依规定配备必要安全设施并设置安全监控制度，保障相关管理有效 -/
def hospitalSafetyGovernanceCompliance (hospital safetyProvisionCompliant safetyAdministrationEstablished operationalCompliance : Bool) : Bool :=
  hospital && safetyProvisionCompliant && safetyAdministrationEstablished && operationalCompliance

theorem hospitalSafetyGovernanceComplianceBoundary :
    hospitalSafetyGovernanceCompliance true true true true = true ∧ hospitalSafetyGovernanceCompliance true true true false = false := by decide

example : hospitalSafetyGovernanceCompliance true true true true = true := by decide
example : hospitalSafetyGovernanceCompliance true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市医院安全秩序管理条例».Extra11
