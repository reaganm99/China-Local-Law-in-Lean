import Std

/- 《青岛市价格监测条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市价格监测条例»

/- 原文
第二条　本条例所称价格监测是指价格主管部门依法对重要商品和服务的价格信息进行跟踪、采集、分析、预测、报告、公布和对价格异常波动进行预警的相关活动。
-/

/- 价格监测的定义。价格主管部门依法开展重要商品和服务价格信息工作以及对异常波动预警。 -/
def statutoryPriceMonitoring (competentPriceAuthority legallyPerformed
    importantGoodsOrServices listedInformationWork abnormalPriceWarning : Bool) : Bool :=
  competentPriceAuthority && legallyPerformed &&
    ((importantGoodsOrServices && listedInformationWork) || abnormalPriceWarning)

theorem otherBodyExcluded (lawful important information warning : Bool) :
    statutoryPriceMonitoring false lawful important information warning = false := rfl

example : statutoryPriceMonitoring true true true true false = true := by decide
example : statutoryPriceMonitoring true false true true false = false := by decide

/- 原文
第十三条　价格监测定点单位应当指定专人负责本单位价格信息的采集、整理、报送工作，报送的价格信息应当经本单位负责人审核签字。
-/

/- 定点单位报送。定点单位应指定专人负责采集、整理、报送。报送信息由单位负责人审核签字。 -/
def designatedUnitReporting (staffAssigned headReviewed headSigned : Bool) : Bool :=
  staffAssigned && headReviewed && headSigned

theorem missingSignatureFails : designatedUnitReporting true true false = false := by decide

example : designatedUnitReporting true true true = true := by decide
example : designatedUnitReporting false true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市价格监测条例»
