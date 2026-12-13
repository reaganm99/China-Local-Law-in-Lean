import Std

/- 《湛江市生活垃圾分类管理条例》
湛江市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市生活垃圾分类管理条例»

/- 原文
第十六条　从事生活垃圾分类收集、分类运输的单位应当执行相关技术规范和操作规程，并遵守下列规定：
（一）按照相关主管部门规定的时间、地点以及相关要求，实施分类收集、分类运输作业，完成作业后及时将垃圾收集容器复位并清理作业场地；
（二）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得丢弃、遗撒垃圾以及滴漏污水；
（三）生活垃圾运输线路应当避开饮用水水源一级保护区；
（四）需经转运站转运的生活垃圾密闭存放；
（五）不得混合收集、运输已分类的生活垃圾，不得将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾；
（六）不得擅自跨省、跨地级以上市转移生活垃圾；
（七）建立管理台账，设置运输车辆定位系统，如实记录生活垃圾来源、类别、数量、去向等，并定期向城市管理和综合执法部门报告。
-/

/- 分类收运管理台账与报告。分类收运单位应建立台账、如实记录来源类别数量去向并定期向主管部门报告。 -/
def article16Applies (ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically : Bool) : Bool :=
  ledger && sourceAccurate && categoryAccurate && quantityAccurate && destinationAccurate && reportsPeriodically

theorem a16_collectionRecords (ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically : Bool) (h_ledger : ledger = true) (h_sourceAccurate : sourceAccurate = true) (h_categoryAccurate : categoryAccurate = true) (h_quantityAccurate : quantityAccurate = true) (h_destinationAccurate : destinationAccurate = true) (h_reportsPeriodically : reportsPeriodically = true) :
    article16Applies ledger sourceAccurate categoryAccurate quantityAccurate destinationAccurate reportsPeriodically = true := by
  simp [article16Applies, h_ledger, h_sourceAccurate, h_categoryAccurate, h_quantityAccurate, h_destinationAccurate, h_reportsPeriodically]

example : article16Applies true true true true true true = true := by decide
example : article16Applies true true true true false true = false := by decide

/- 原文
第十七条　生活垃圾应当按照下列规定分类处理：
（一）可回收物交由资源化利用企业进行回收利用；
（二）有害垃圾中属于危险废物的交由具有相应处理资质的单位按照国家危险废物管理等有关规定进行无害化处理；
（三）厨余垃圾交由厨余垃圾处理单位集中或者就地就近采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理；
（四）其他垃圾交由符合规定的生活垃圾终端处理单位采用焚烧发电、卫生填埋等方式进行无害化处理。
体积较大的废弃物品应当先拆分，再按照前款要求处理。
-/

/- 可回收物交接与大件拆分。可回收物交资源化利用企业回收利用。体积较大的废弃物须先拆分。 -/
def a17RecyclableHandoff (large splitBefore deliveredToRecycler : Bool) : Bool :=
  deliveredToRecycler && (!large || splitBefore)

theorem a17_largeRecyclable (splitBefore deliveredToRecycler : Bool)
    (hsplit : splitBefore = true) (hdelivery : deliveredToRecycler = true) :
    a17RecyclableHandoff true splitBefore deliveredToRecycler = true := by
  simp [a17RecyclableHandoff, hsplit, hdelivery]

example : a17RecyclableHandoff false false true = true := by decide
example : a17RecyclableHandoff true false true = false := by decide

/- 原文
第十八条　生活垃圾处理单位作业应当严格按照工程技术规范、操作规程、污染控制标准进行，并遵守下列规定：
（一）按照规定配置处理设施以及管理、操作人员；
（二）保持生活垃圾处理设施、设备正常运行，对接收的生活垃圾及时进行处理，防止或者减少对周边环境造成污染；
（三）按照技术标准分类接收、处理生活垃圾，不得将已分类的生活垃圾混合处理；
（四）对生活垃圾处理过程中产生的废水、废气、废渣、噪声、土壤采取污染防治措施，造成周边环境污染的，按照规定进行修复；
（五）建立管理台账，定期向市、县（市、区）城市管理和综合执法部门报送接收、处理生活垃圾的来源、数量、类别等信息；
（六）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（七）国家和省有关生活垃圾处理的其他规定。
鼓励生活垃圾处理单位投保环境污染责任保险。
-/

/- 处理台账与定期报送。处理单位建立台账，并定期报送生活垃圾来源、数量及类别。 -/
def article18Applies (ledger reportedSource reportedQuantity reportedCategory periodic : Bool) : Bool :=
  ledger && reportedSource && reportedQuantity && reportedCategory && periodic

theorem a18_processingReports (ledger reportedSource reportedQuantity reportedCategory periodic : Bool) (h_ledger : ledger = true) (h_reportedSource : reportedSource = true) (h_reportedQuantity : reportedQuantity = true) (h_reportedCategory : reportedCategory = true) (h_periodic : periodic = true) :
    article18Applies ledger reportedSource reportedQuantity reportedCategory periodic = true := by
  simp [article18Applies, h_ledger, h_reportedSource, h_reportedQuantity, h_reportedCategory, h_periodic]

example : article18Applies true true true true true = true := by decide
example : article18Applies true true false true true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市生活垃圾分类管理条例»
