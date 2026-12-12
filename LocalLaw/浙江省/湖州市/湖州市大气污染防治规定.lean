import Std

/- 《湖州市大气污染防治规定》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市大气污染防治规定»

/- 原文
第十五条　市、区县人民政府应当采取划定限制或者禁止通行区域、经济补偿等措施，加快淘汰高排放机动车船、非道路移动机械。
市、区县人民政府应当推广应用节能环保型和新能源机动车船、非道路移动机械。
-/

/- 市、区县政府对机动车船及非道路移动机械的措施。分别核对高排放设备淘汰措施和节能环保型、新能源设备推广。 -/
def MobileMeasures (phaseout efficientPromotion newEnergyPromotion : Bool) : Bool :=
  phaseout && efficientPromotion && newEnergyPromotion

theorem phaseout_and_promotion (efficientPromotion : Bool) :
    MobileMeasures true efficientPromotion true = efficientPromotion := by
  cases efficientPromotion <;> rfl

example : MobileMeasures true true true = true := by decide
example : MobileMeasures false true true = false := by decide
example : MobileMeasures true true false = false := by decide

/- 原文
第二十三条　市、区县人民政府应当完善大气环境质量自动监测、遥感监测网络建设，实时监控空气质量变化情况，加强监测数据应用，为科学精准治污提供支撑。
鼓励和支持大气污染防治科学技术研究，开展对大气污染来源及其变化趋势的分析，推广和应用先进的防治技术。
-/

/- 市、区县政府大气环境质量监测。核对自动监测、遥感监测、实时监控和监测数据应用四项。 -/
def AirMonitoring (automatic remote realtime dataUse : Bool) : Bool :=
  automatic && remote && realtime && dataUse

theorem remote_monitoring_required (automatic realtime dataUse : Bool) :
    AirMonitoring automatic false realtime dataUse = false := by
  cases automatic <;> rfl

example : AirMonitoring true true true true = true := by decide
example : AirMonitoring true false true true = false := by decide
example : AirMonitoring true true true false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市大气污染防治规定»
