import Std

/- 《上海市城市更新条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-08-25，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
-/

namespace LocalLaw.«上海市».«上海市城市更新条例»

/- 原文
第三十条　在城市更新过程中确需搬迁业主、公房承租人，更新项目建设单位与需搬迁的业主、公房承租人协商一致的，应当签订协议，明确房屋产权调换、货币补偿等方案。
-/

/- 城市更新中确需搬迁业主或公房承租人的情形。建设单位与需搬迁的业主或公房承租人协商一致时，应签订明确补偿等方案的协议。 -/
def relocationAgreementRequired (needsRelocation reachedAgreement : Bool) : Bool :=
  needsRelocation && reachedAgreement

theorem relocationAgreementRequiredWhenBothConditionsHold :
    relocationAgreementRequired true true = true := rfl

example : relocationAgreementRequired true true = true := rfl
example : relocationAgreementRequired true false = false := rfl
example : relocationAgreementRequired false true = false := rfl

/- 原文
第四十条　更新区域内项目的用地性质、容积率、建筑高度等指标，在保障公共利益、符合更新目标的前提下，可以按照规划予以优化。
对零星更新项目，在提供公共服务设施、市政基础设施、公共空间等公共要素的前提下，可以按照规定，采取转变用地性质、按比例增加经营性物业建筑量、提高建筑高度等鼓励措施。
旧住房更新可以按照规划增加建筑量；所增加的建筑量在满足原有住户安置需求后仍有增量空间的，可以用于保障性住房、租赁住房和配套设施用途。
-/

/- 旧住房更新增加建筑量的用途安排。按照规划增加的建筑量满足原有住户安置需求后，仍有增量空间的，可以用于保障性住房、租赁住房和配套设施。 -/
def surplusFloorAreaAvailable (planned : Bool) (additionalArea resettlementArea : Nat) : Bool :=
  planned && decide (resettlementArea < additionalArea)

theorem surplusFloorAreaAvailableWhenPlannedAndAboveResettlementNeeds
    (additionalArea resettlementArea : Nat) (surplus : resettlementArea < additionalArea) :
    surplusFloorAreaAvailable true additionalArea resettlementArea = true := by
  simp [surplusFloorAreaAvailable, surplus]

example : surplusFloorAreaAvailable true 101 100 = true := by decide
example : surplusFloorAreaAvailable true 100 100 = false := by decide
example : surplusFloorAreaAvailable false 101 100 = false := by decide

/- 原文
第四十五条　鼓励在符合规划和相关规定的前提下，整合可利用空地与闲置用房等空间资源，增加公共空间，完善市政基础设施与公共服务设施，优化提升城市功能。
鼓励既有建筑在符合相关规定的前提下进行更新改造，改善功能。
经规划确定保留的建筑，在规划用地性质兼容的前提下，功能优化后予以利用的，可以依法改变使用用途。
鼓励旧住房与周边闲置用房进行联动更新改造，改善功能。
-/

/- 经规划确定保留的建筑改变使用用途。经规划确定保留的建筑，在规划用地性质兼容且功能优化后予以利用的情况下，可以依法改变使用用途。 -/
def retainedBuildingUseChange (retainedByPlan compatibleLandUse optimizedAndReused : Bool) :
    Bool :=
  retainedByPlan && compatibleLandUse && optimizedAndReused

theorem retainedBuildingUseChangeConditionsMet :
    retainedBuildingUseChange true true true = true := rfl

example : retainedBuildingUseChange true true true = true := rfl
example : retainedBuildingUseChange true false true = false := rfl
example : retainedBuildingUseChange true true false = false := rfl

end LocalLaw.«上海市».«上海市城市更新条例»


/- 《上海市城市更新条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-08-25，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
-/

namespace LocalLaw.«上海市».«本级».«上海市城市更新条例».Extra3

/- 原文
第三条　本市城市更新，坚持"留改拆"并举、以保留保护为主，遵循规划引领、统筹推进，政府推动、市场运作，数字赋能、绿色低碳，民生优先、共建共享的原则。
-/

/- 全文。城市更新以保留保护为主，遵循规划统筹、政市协作、数字低碳及民生共享。 -/
def urbanRenewalPrinciples3 (urbanRenewal preservationPrimary coordinatedPlanning governmentAndMarket digitallyEnabledLowCarbon livelihoodSharing : Bool) : Bool := urbanRenewal && preservationPrimary && coordinatedPlanning && governmentAndMarket && digitallyEnabledLowCarbon && livelihoodSharing
theorem urbanRenewalPrinciples3Positive : urbanRenewalPrinciples3 true true true true true true = true := rfl
example : urbanRenewalPrinciples3 true true true true true true = true := rfl
example : urbanRenewalPrinciples3 true false true true true true = false := rfl

/- 原文
第六十三条　旧区改造、旧住房更新、"城中村"改造等城市更新活动，国家有相关规定的，从其规定。
对旧区改造、旧住房更新、"城中村"改造的计划、实施等方面，本条例未作具体规定的，适用本市其他相关规定。
-/

/- 全文。旧区、旧住房和城中村更新服从国家相关规定；条例对计划实施无具体规定时适用本市其他规定。 -/
inductive RenewalRule63 where
  | national | otherMunicipal | ordinance
def applicableRenewalRule63 (nationalRule ordinanceSpecific : Bool) : RenewalRule63 :=
  if nationalRule then .national
  else if ordinanceSpecific then .ordinance
  else .otherMunicipal
theorem urbanRenewalNationalPriority63 : applicableRenewalRule63 true true = .national := rfl
example : applicableRenewalRule63 false false = .otherMunicipal := rfl
example : applicableRenewalRule63 false true ≠ .otherMunicipal := by intro h; cases h

end LocalLaw.«上海市».«本级».«上海市城市更新条例».Extra3
