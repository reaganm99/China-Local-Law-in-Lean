import Std

/- 《吐鲁番市大风灾害防御条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市大风灾害防御条例»

/- 原文
第三条　大风灾害防御工作实行党委领导、政府主导、部门联动、社会参与的原则，坚持以防为主，防抗救相结合，及时预警，及时响应，及时处置。
-/

/- 组织原则中的部门与社会参与。大风灾害防御实行部门联动和社会参与 -/
def windParticipation (departmentCoordination socialParticipation : Bool) : Bool :=
  departmentCoordination && socialParticipation

theorem windParticipationSatisfied : windParticipation true true = true := rfl

example : windParticipation true true = true := by decide
example : windParticipation true false = false := by decide

/- 原文
第十条　市、区（县）人民政府、有关部门应当根据大风天气预报和预警信号，做出启动相应级别应急响应的决定，依法采取应急处置措施。
-/

/- 响应启动决定的依据。相关政府和部门依据大风天气预报和预警信号作出相应级别响应启动决定 -/
def windDecisionInputs (usesForecast usesWarningSignal : Bool) : Bool :=
  usesForecast && usesWarningSignal

theorem windDecisionInputsSatisfied : windDecisionInputs true true = true := rfl

example : windDecisionInputs true true = true := by decide
example : windDecisionInputs true false = false := by decide

/- 原文
第十一条　大风灾害应急响应启动后，重点区域应当采取下列措施，防止发生火灾事故：
（一）禁止室外使用明火、室内使用柴火灶；
（二）村庄、农舍、设施农业大棚储备消防用水；
（三）住宅小区和楼栋、设施农业大棚的消防通道保持畅通；
（四）乡（镇）、村（社区）消防队做好灭火救援准备；
（五）全方位、全天候开展巡查，禁止焚烧秸秆、杂草、垃圾、枯枝落叶等；
（六）法律、法规、规章规定的其他应急处置措施。
-/

/- 消防通道保持畅通的适用条件。大风灾害应急响应启动且属于重点区域时，住宅小区和楼栋、设施农业大棚的消防通道须保持畅通 -/
def emergencyAccessDuty (responseStarted keyArea : Bool) : Bool :=
  responseStarted && keyArea

theorem noResponseNoEmergencyAccessDuty (keyArea : Bool) : emergencyAccessDuty false keyArea = false := rfl

example : emergencyAccessDuty true true = true := by decide
example : emergencyAccessDuty false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市大风灾害防御条例»
