import Std

/- 《哈尔滨市城市居民居住环境保护条例》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287aa22b3731
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市居民居住环境保护条例»

/- 原文
第一条　为保护和改善城市居民居住环境，防治污染，保障人体健康，根据《中华人民共和国环境保护法》和《黑龙江省环境保护条例》等法律、法规规定，结合我市情况，制定本条例。
-/

/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def residentialStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem residentialStatedPurposePositive : residentialStatedPurpose 2 = true := by decide

example : residentialStatedPurpose 2 = true := by decide
example : residentialStatedPurpose 3 = false := by decide

/- 原文
第十五条　居民居住区内的锅炉及其除尘设施应当及时维修，除尘器应当配备密闭收灰装置，及时除灰，保证正常有效运行。
锅炉司炉人员应当经过环保知识培训，遵守操作规程，不得违章操作。
-/

/- 司炉人员环保培训。居民居住区内的锅炉司炉人员应经过环保知识培训。 -/
def operatorTrainingRequired (isBoilerOperator inResidentialArea : Bool) : Bool :=
  isBoilerOperator && inResidentialArea

theorem operatorTrainingRequiredPositive : operatorTrainingRequired true true = true := by decide

example : operatorTrainingRequired true true = true := by decide
example : operatorTrainingRequired true false = false := by decide

/- 原文
第二十一条　在居民居住区内二十二时至次日六时，下列活动应当停止使用音响或者产生噪声的设备：
(一)文化娱乐、饮食服务业的经营活动；
(二)在已竣工交付使用的房屋进行装修或者其他室内娱乐活动；
(三)露天娱乐等活动；
(四)工程施工、工程拆除，但抢险、抢修作业和因生产工艺上的特殊要求必须连续作业的除外。
-/

/- 居民居住区夜间设备限用。使用当日分钟数。二十二时起至次日六时前，列举的活动须停止使用产生噪声的设备，施工或拆除满足法定例外的除外。 -/
def nightNoiseEquipmentMustStop (minute : Nat) (inResidentialArea listedActivity constructionWithException : Bool) : Bool :=
  inResidentialArea && listedActivity && !constructionWithException && decide (minute < 1440 ∧ (1320 ≤ minute ∨ minute < 360))

theorem nightNoiseEquipmentMustStopPositive : nightNoiseEquipmentMustStop 1320 true true false = true := by decide

example : nightNoiseEquipmentMustStop 1320 true true false = true := by decide
example : nightNoiseEquipmentMustStop 360 true true false = false := by decide

/- 原文
第二十四条　建设单位在销售住宅楼、商住综合楼和居民居住区内的其他房屋时，应当在商品房买卖合同中告知购房者本条例禁止开办的项目。
工商、住房保障和房产管理部门应当将本条例禁止开办的项目纳入商品房买卖合同示范文本。
-/

/- 销售时合同告知。建设单位销售规定的房屋时，应当在商品房买卖合同中告知购房者本条例禁止开办的项目。 -/
def buyerDisclosureCompliant (coveredSale disclosedInContract : Bool) : Bool :=
  !coveredSale || disclosedInContract

theorem buyerDisclosureCompliantPositive : buyerDisclosureCompliant true true = true := by decide

example : buyerDisclosureCompliant true true = true := by decide
example : buyerDisclosureCompliant true false = false := by decide

/- 原文
第三十八条　违反本条例第十九条第一款规定，开办禁止开办的项目的,环保部门可以依法查封财物、场所、设施或者扣押财物；违反本条例第十九条第二款规定，逾期未采取防治措施或者采取防治措施后仍造成环境污染的，由市、区、县（市）人民政府责令停业、搬迁；环保部门可以处以五千元以上五万元以下罚款
-/

/- 第二款违规的环保罚款幅度。对第十九条第二款所列逾期不防治或防治后仍污染的情形，环保部门可罚五千元至五万元。 -/
def pollutionFineWithinRange (overdueWithoutMeasures stillPollutingAfterMeasures : Bool) (amount : Nat) : Bool :=
  (overdueWithoutMeasures || stillPollutingAfterMeasures) && decide (5000 ≤ amount ∧ amount ≤ 50000)

theorem pollutionFineWithinRangePositive : pollutionFineWithinRange false true 50000 = true := by decide

example : pollutionFineWithinRange false true 50000 = true := by decide
example : pollutionFineWithinRange true false 50001 = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市居民居住环境保护条例»
