import Std

/- 《马鞍山市生活垃圾分类管理条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市生活垃圾分类管理条例»

/- 原文
第二十五条　从事生活垃圾经营性收集、运输和处理的企业，应当依法取得生活垃圾经营性收集、运输和处置服务许可证，签订收集、运输、处理经营协议，并遵守国家和省市有关规定。从事有害垃圾贮存、处理的单位还应当取得危险废物经营许可证。
-/

/- 从事生活垃圾经营性收集、运输和处理的企业。企业须取得生活垃圾经营性收集、运输和处置服务许可证，签订经营协议并遵守相关规定。从事有害垃圾贮存、处理的，还须取得危险废物经营许可证。 -/
def Art25EnterpriseCompliant (serviceLicense agreement followsRules hazardousWaste hazardousLicense : Bool) : Bool :=
  serviceLicense && agreement && followsRules && (!hazardousWaste || hazardousLicense)

theorem hazardousWasteRequiresAdditionalLicense (hazardousLicense : Bool) :
    Art25EnterpriseCompliant true true true true hazardousLicense = hazardousLicense := by
  simp [Art25EnterpriseCompliant]

example : Art25EnterpriseCompliant true true true true true = true := by decide
example : Art25EnterpriseCompliant true true true true false = false := by decide
example : Art25EnterpriseCompliant true true true false false = true := by decide

/- 原文
第二十九条　生活垃圾处理单位应当遵守下列规定：
（一）按照规定配置生活垃圾处理设施设备以及管理人员和操作人员，保持设施设备正常运行。
（二）建立处理台帐，记录每日生活垃圾的运输单位、种类、数量，并按照规定报送数据、报表等。
（三）制定生活垃圾分类处理应急方案，并报市、县城市管理行政主管部门备案。
（四）配套建设相应的参观、宣传设施，接待社会公众参观、访问。
（五）不得擅自停业、歇业。
（六）法律、法规的其他规定。
-/

/- 生活垃圾处理单位的台账与报送义务。模型涵盖第二项。单位应建立处理台账，记录每日生活垃圾的运输单位、种类和数量，并按规定报送数据和报表等。 -/
def Art29LedgerCompliant (ledger transporters categories quantities reports : Bool) : Bool :=
  ledger && transporters && categories && quantities && reports

theorem processingLedgerRequiresAllDailyFields (transporters categories quantities : Bool) :
    Art29LedgerCompliant true transporters categories quantities true =
      (transporters && categories && quantities) := by
  simp [Art29LedgerCompliant]

example : Art29LedgerCompliant true true true true true = true := by decide
example : Art29LedgerCompliant true true true false true = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市生活垃圾分类管理条例»
