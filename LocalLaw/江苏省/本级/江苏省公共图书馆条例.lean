import Std

/- 《江苏省公共图书馆条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公共图书馆条例»

/- 原文
第十一条　政府设立的公共图书馆应当位于人口相对集中、环境相对安静、交通便利的区域。馆舍选址、设计方案应当经过科学论证，并征集社会公众意见。
-/

/- 政府设立的公共图书馆的馆舍选址和设计方案。选址须兼具人口相对集中、环境相对安静、交通便利三项条件，馆舍选址及设计方案均须经过科学论证并征集公众意见。 -/
def SiteAndDesignComply
    (populationConcentrated quiet transportConvenient siteReviewed
     siteConsulted designReviewed designConsulted : Bool) : Prop :=
  populationConcentrated = true ∧ quiet = true ∧ transportConvenient = true ∧
    siteReviewed = true ∧ siteConsulted = true ∧ designReviewed = true ∧
    designConsulted = true

theorem siteReviewRequiresDesignConsultation
    {populationConcentrated quiet transportConvenient siteReviewed
     siteConsulted designReviewed designConsulted : Bool}
    (h : SiteAndDesignComply populationConcentrated quiet transportConvenient siteReviewed
      siteConsulted designReviewed designConsulted) : designConsulted = true :=
  h.2.2.2.2.2.2

example : SiteAndDesignComply true true true true true true true := by
  unfold SiteAndDesignComply
  decide
example : ¬ SiteAndDesignComply true true true true true true false := by
  unfold SiteAndDesignComply
  decide

/- 原文
第四十六条　读者应当遵守公共图书馆下列规定：
（一）遵守文明行为规范，不得扰乱公共图书馆秩序、影响其他读者；
（二）爱护公共图书馆的文献信息和设施设备，合法利用文献信息；
（三）妥善保管借阅的文献信息并按照规定期限归还；
（四）遵守相关法律、法规和公共图书馆的相关规定。
对破坏公共图书馆文献信息、设施设备，或者扰乱公共图书馆秩序的，公共图书馆工作人员有权予以劝阻、制止；经劝阻、制止无效的，公共图书馆可以停止为其提供服务。
-/

/- 公共图书馆因损坏资源设施或扰乱秩序停止向该读者提供服务的条件。对破坏文献信息、设施设备或者扰乱秩序的读者，经劝阻、制止无效，公共图书馆可以停止提供服务。 -/
def MaySuspendLibraryService
    (damagesResources damagesFacilities disruptsOrder interventionFailed : Bool) : Prop :=
  (damagesResources = true ∨ damagesFacilities = true ∨ disruptsOrder = true) ∧
    interventionFailed = true

theorem suspensionRequiresFailedIntervention
    {damagesResources damagesFacilities disruptsOrder interventionFailed : Bool}
    (h : MaySuspendLibraryService damagesResources damagesFacilities disruptsOrder
      interventionFailed) : interventionFailed = true :=
  h.2

example : MaySuspendLibraryService false false true true := by
  unfold MaySuspendLibraryService
  decide
example : ¬ MaySuspendLibraryService true false false false := by
  unfold MaySuspendLibraryService
  decide

end LocalLaw.«江苏省».«本级».«江苏省公共图书馆条例»
