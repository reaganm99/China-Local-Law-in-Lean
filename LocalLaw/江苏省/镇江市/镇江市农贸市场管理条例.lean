import Std

/- 《镇江市农贸市场管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例»

/- 原文
第二十四条　农贸市场开办者应当按照农贸市场建设规范，在市场内设置农民自产自销交易区，用于农民销售自产的食用农产品并免收场地使用费。
入场销售自产食用农产品的农民，可以不与农贸市场开办者订立合同，但应当服从管理，保证农产品质量安全，遵守市场经营秩序。
农贸市场开办者应当对入场销售自产食用农产品的农民的身份信息、产品信息、产地信息进行登记，加强对自产自销交易区摊位使用的日常管理，防止摊位被非法占用。
-/

/- 自产自销农民的入场要求。对入场销售自产食用农产品的农民不要求订立合同，但保留管理、质量安全和经营秩序要求 -/
def selfProducedSaleRequirementsMet (obeysManagement ensuresQualitySafety obeysOrder : Bool) : Bool :=
  obeysManagement && ensuresQualitySafety && obeysOrder

theorem selfProducedSaleRequiresMarketDuties (management safety order : Bool)
    (h : selfProducedSaleRequirementsMet management safety order = true) :
    management = true ∧ safety = true ∧ order = true := by
  simpa [selfProducedSaleRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : selfProducedSaleRequirementsMet true true true = true := by decide
example : selfProducedSaleRequirementsMet true false true = false := by decide

/- 原文
第二十七条　场内经营者、消费者以及其他人员进入农贸市场，应当遵守农贸市场管理规定，在指定的区域内停放车辆。
进入农贸市场装卸货物的车辆，应当按照农贸市场有关规定在指定的时间和区域进行装卸。除装卸货物外的其他车辆不得驶入农贸市场经营区域。
-/

/- 进入农贸市场经营区域的装卸车辆。装卸货物须在指定的时间和区域进行，其他车辆不得驶入经营区域 -/
def marketLoadingRequirementsMet (loading designatedTime designatedArea : Bool) : Bool :=
  loading && designatedTime && designatedArea

theorem loadingRequiresDesignatedTimeAndArea (loading time area : Bool)
    (h : marketLoadingRequirementsMet loading time area = true) :
    loading = true ∧ time = true ∧ area = true := by
  simpa [marketLoadingRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : marketLoadingRequirementsMet true true true = true := by decide
example : marketLoadingRequirementsMet false true true = false := by decide
example : marketLoadingRequirementsMet true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例»
