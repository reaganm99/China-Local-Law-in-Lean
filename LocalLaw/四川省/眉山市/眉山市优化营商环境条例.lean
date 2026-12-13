import Std

/- 《眉山市优化营商环境条例》
眉山市人民代表大会常务委员会
国家库索引 2024-07-31 公布，2024-10-01 施行
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例»

/- 原文 · 第十六条（第一款节选）
第十六条　市、县（区）人民政府及其有关部门，应当严格执行涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。清单之外的前述收费和保证金一律不得收取，市场主体有权拒绝缴纳。
-/

/- 适用于第一款所列收费或保证金。清单状态由当时适用的目录确定。返回两项
规则是否触发。清单内的项目仍须符合其他收费要求。 -/
def collectionProhibited (listed : Bool) : Bool := !listed

def mayRefuseUnderArticle16 (listed : Bool) : Bool := !listed

theorem unlisted_collection (listed : Bool) :
    (collectionProhibited listed = true ∧ mayRefuseUnderArticle16 listed = true) ↔
      listed = false := by
  cases listed <;> decide

example : collectionProhibited false = true ∧ mayRefuseUnderArticle16 false = true := by decide
example : collectionProhibited true = false ∧ mayRefuseUnderArticle16 true = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例»


/- 《眉山市优化营商环境条例》
眉山市人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例».Extra47

/- 原文
第四十七条　依托“互联网+监管”系统，推进各部门监管业务协同开展，推行远程监管、移动监管、预警防控等非现场监管，加强监管信息的归集、共享和应用，为开展“双随机、一公开”监管、重点监管、信用监管、协同监管等提供支撑，实现事前、事中、事后监管相结合，防范化解苗头性和跨行业、跨区域风险。
-/

/- 综合监管。依托互联网监管系统协调部门业务，实施非现场监管，归集共享应用信息，支撑各种监管形式，衔接前中后监管，应对苗头及跨行业跨区域风险。 -/
def integratedMarketOversight (usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks : Bool) : Bool :=
  usesInternetOversightSystem && coordinatesDepartments && remoteMobileAndEarlyWarningOversight && collectsInformation && sharesInformation && usesInformation && supportsRandomPublicKeyCreditAndJointOversight && coordinatesBeforeDuringAndAfter && addressesEmergingAndCrossIndustryAndRegionalRisks

theorem integratedMarketOversightIff (usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks : Bool) :
    integratedMarketOversight usesInternetOversightSystem coordinatesDepartments remoteMobileAndEarlyWarningOversight collectsInformation sharesInformation usesInformation supportsRandomPublicKeyCreditAndJointOversight coordinatesBeforeDuringAndAfter addressesEmergingAndCrossIndustryAndRegionalRisks = true ↔ usesInternetOversightSystem = true ∧ coordinatesDepartments = true ∧ remoteMobileAndEarlyWarningOversight = true ∧ collectsInformation = true ∧ sharesInformation = true ∧ usesInformation = true ∧ supportsRandomPublicKeyCreditAndJointOversight = true ∧ coordinatesBeforeDuringAndAfter = true ∧ addressesEmergingAndCrossIndustryAndRegionalRisks = true := by
  simp [integratedMarketOversight, Bool.and_eq_true, and_assoc]

example : integratedMarketOversight true true true true true true true true true = true := by decide
example : integratedMarketOversight false true true true true true true true true = false := by decide
example : integratedMarketOversight true false true true true true true true true = false := by decide
example : integratedMarketOversight true true false true true true true true true = false := by decide
example : integratedMarketOversight true true true false true true true true true = false := by decide
example : integratedMarketOversight true true true true false true true true true = false := by decide
example : integratedMarketOversight true true true true true false true true true = false := by decide
example : integratedMarketOversight true true true true true true false true true = false := by decide
example : integratedMarketOversight true true true true true true true false true = false := by decide
example : integratedMarketOversight true true true true true true true true false = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例».Extra47
