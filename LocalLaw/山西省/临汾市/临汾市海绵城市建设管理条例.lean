import Std

/- 《临汾市海绵城市建设管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市海绵城市建设管理条例»

/- 原文
第十六条　建设单位在建设工程项目竣工后，应当组织勘察、设计、施工、工程监理等有关单位进行竣工验收，竣工验收报告中应当写明海绵城市建设项目实施状况，依法报备。
海绵城市建设项目未经验收或者验收不合格的，不得交付使用。
验收不合格的，建设单位应当组织返修或者重建。
-/

/- 海绵城市建设项目交付使用的验收限制。未经验收和验收不合格均禁止交付使用 -/
inductive CompletionAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def deliveryBar : CompletionAcceptance → Bool
  | .pending | .failed => true
  | .passed => false

theorem deliveryBar_applies_without_pass (status : CompletionAcceptance) :
    deliveryBar status = true ↔ status ≠ .passed := by
  cases status <;> decide

example : deliveryBar .pending = true := by decide
example : deliveryBar .failed = true := by decide
example : deliveryBar .passed = false := by decide

/- 原文
第十七条　建设工程竣工验收合格后，建设单位应当将海绵城市设施以及相关资料移交给城市管理部门确定的运营维护责任主体；未完成移交的，建设单位为运营维护责任主体。
-/

/- 竣工验收合格的海绵城市设施运营维护责任。设施和相关资料尚有一项未完成移交时，建设单位仍为责任主体 -/
def builderRetainsMaintenanceDuty (facilitiesHandedOver recordsHandedOver : Bool) : Bool :=
  !(facilitiesHandedOver && recordsHandedOver)

theorem builder_retains_duty_until_complete_handover (facilities records : Bool) :
    builderRetainsMaintenanceDuty facilities records = true ↔
      facilities = false ∨ records = false := by
  cases facilities <;> cases records <;> decide

example : builderRetainsMaintenanceDuty true false = true := by decide
example : builderRetainsMaintenanceDuty false true = true := by decide
example : builderRetainsMaintenanceDuty true true = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市海绵城市建设管理条例»
