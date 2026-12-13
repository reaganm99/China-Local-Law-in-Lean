import Std

/- 《淄博市生活饮用水卫生监督管理办法》
淄博市人民代表大会常务委员会 · 索引公布日 2020-01-16，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市生活饮用水卫生监督管理办法»

/- 原文
第一条　为了加强生活饮用水卫生监督管理，保证生活饮用水卫生安全，保障城乡居民身体健康，根据《中华人民共和国传染病防治法》等法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的。监督管理兼顾饮用水卫生安全和城乡居民身体健康。 -/
def waterOversightPurpose (oversight waterSafety residentHealth : Bool) : Bool :=
  oversight && waterSafety && residentHealth

theorem waterOversightPurposeCondition (oversight waterSafety residentHealth : Bool) (h : waterOversightPurpose oversight waterSafety residentHealth = true) : waterSafety = true := by
  cases oversight <;> cases waterSafety <;> cases residentHealth <;> simp_all [waterOversightPurpose]

example : waterOversightPurpose true true true = true := by decide
example : waterOversightPurpose true false true = false := by decide

/- 原文
第十八条　直接从事生活饮用水供、管水人员和直接从事水质处理器（材料）生产的人员，取得健康合格证明后方可上岗工作，且每年至少进行一次健康检查。
患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎、活动性肺结核、化脓性或者渗出性皮肤病以及其他影响生活饮用水卫生安全疾病的人员和病原携带者，不得直接从事生活饮用水供、管水或者水质处理器（材料）生产的工作。
-/

/- 直接从业人员上岗与年度检查。直接从业须先取得健康合格证明，每年至少检查一次。 -/
def directWorkCredentials (hasCertificate annualCheck : Bool) : Bool :=
  hasCertificate && annualCheck

theorem directWorkCredentialsCondition (certificate check : Bool) (h : directWorkCredentials certificate check = true) : certificate = true := by
  cases certificate <;> cases check <;> simp_all [directWorkCredentials]

example : directWorkCredentials true true = true := by decide
example : directWorkCredentials false true = false := by decide

/- 原文
第二十三条　被责令停止供水的集中式供水单位、二次供水单位、现制现售饮用水经营者，恢复供水前应当及时查明原因，消除卫生安全隐患，水质检测合格后方可供水。
-/

/- 责令停止供水后的恢复条件。恢复供水前查明原因，消除隐患并通过水质检测。 -/
def waterRestart (causeFound hazardRemoved testPassed : Bool) : Bool :=
  causeFound && hazardRemoved && testPassed

theorem waterRestartCondition (cause hazard : Bool) : waterRestart cause hazard false = false := by
  cases cause <;> cases hazard <;> decide

example : waterRestart true true true = true := by decide
example : waterRestart true true false = false := by decide

/- 原文
第二十五条　新建、改建、扩建集中式供水建设项目、二次供水设施工程项目，应当符合卫生要求，水质净化处理设施、消毒设施和其他卫生设施应当与主体工程同时设计、同时施工、同时交付使用。
-/

/- 供水建设项目卫生设施配套。卫生设施须与主体工程同时设计、施工和交付使用。 -/
def sanitaryFacilitiesConcurrent (sameDesign sameConstruction sameDelivery : Bool) : Bool :=
  sameDesign && sameConstruction && sameDelivery

theorem sanitaryFacilitiesConcurrentCondition (design construction : Bool) : sanitaryFacilitiesConcurrent design construction false = false := by
  cases design <;> cases construction <;> decide

example : sanitaryFacilitiesConcurrent true true true = true := by decide
example : sanitaryFacilitiesConcurrent true true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市生活饮用水卫生监督管理办法»
