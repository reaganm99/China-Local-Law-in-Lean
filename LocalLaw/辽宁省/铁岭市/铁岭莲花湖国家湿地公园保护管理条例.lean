import Std

/- 《铁岭莲花湖国家湿地公园保护管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2019-04-04，施行日 2019-04-04
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭莲花湖国家湿地公园保护管理条例»

/- 原文
第十二条　在湿地公园从事下列建设活动，须经市林业行政主管部门审核后，方可依法办理有关手续：
（一）设置游船路线（含码头、景观等设施）。
（二）设置雕塑、塑像、大型标志物及构筑桥梁。
（三）设置大型广告牌等户外设施。
（四）设立商业服务网点。
（五）其他建设活动。
-/

/- 湿地公园内所列建设活动的审核程序。在公园内设置商业服务网点、大型广告牌等户外设施及条文规定的其他建设活动，须先经市林业行政主管部门审核，再依法办理有关手续 -/
def constructionMeetsReviewCondition (insidePark coveredConstruction municipalForestryReviewed : Bool) : Bool :=
  !(insidePark && coveredConstruction) || municipalForestryReviewed

theorem parkConstructionRequiresForestryReview :
    constructionMeetsReviewCondition true true false = false := by decide

example : constructionMeetsReviewCondition true true true = true := by decide
example : constructionMeetsReviewCondition false true false = true := by decide

/- 原文
第十五条　除国家另有规定外，湿地公园禁止下列行为：
（一）开（围）垦、填埋湿地，排放湿地水资源。
（二）挖沙、采矿。
（三）倾倒有毒有害物质、废弃物、垃圾。
（四）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合湿地公园主体功能定位的开发建设活动。
（五）捡拾鸟卵或者非法收售鸟卵。
（六）猎捕受保护的野生动物，破坏候鸟等野生动物繁殖、栖息地或者鱼类洄游通道。
（七）引进可能造成湿地公园生态环境破坏的外来物种。
（八）砍伐、移出、损毁树木，损坏绿地。
（九）擅自放牧、捕捞、挖塘、挖沟、筑坝、取土、取水、排污。
（十）擅自进行种植、养殖或者放生活动。
（十一）在景观物上涂写、刻划、张贴。
（十二）损坏游览设备等公共服务设施和其他设施。
（十三）野外用火，在禁烟场所吸烟。
（十四）擅自移动或者破坏湿地公园的界碑、界桩、标志牌。
（十五）其他破坏湿地公园的行为。
-/

/- 湿地公园景观物和公共服务设施保护。在湿地公园内，除国家另有规定外，禁止在景观物上涂写、刻划、张贴，以及损坏游览设备等公共服务设施和其他设施 -/
def visitorConductProhibited (insidePark nationalException altersLandscapeObject damagesFacility : Bool) : Bool :=
  insidePark && !nationalException && (altersLandscapeObject || damagesFacility)

theorem nationalExceptionToVisitorFacilityBan (insidePark altersLandscapeObject damagesFacility : Bool) :
    visitorConductProhibited insidePark true altersLandscapeObject damagesFacility = false := by
  simp [visitorConductProhibited]

example : visitorConductProhibited true false false true = true := by decide
example : visitorConductProhibited true false true false = true := by decide
example : visitorConductProhibited true false false false = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭莲花湖国家湿地公园保护管理条例»


/- 《铁岭莲花湖国家湿地公园保护管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2019-04-04，施行日 2019-04-04
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭莲花湖国家湿地公园保护管理条例».Extra1

/- 原文
第一条　为加强对铁岭莲花湖国家湿地公园(以下简称湿地公园）的保护和管理，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 第一条全文。以加强铁岭莲花湖国家湿地公园的保护和管理为制定目的，根据有关法律、法规并结合本市实际。 -/
def reflectsStatedEnactmentRationale
    (protectsLianhuaLake managesLianhuaLake basedOnRelevantLaw accountsForTieling : Bool) :
    Bool :=
  protectsLianhuaLake && managesLianhuaLake && basedOnRelevantLaw && accountsForTieling

theorem protectionAloneIsIncomplete (legalBasis localCircumstances : Bool) :
    reflectsStatedEnactmentRationale true false legalBasis localCircumstances = false := by
  cases legalBasis <;> cases localCircumstances <;> decide

example : reflectsStatedEnactmentRationale true true true true = true := by decide
example : reflectsStatedEnactmentRationale true false true true = false := by decide
example : reflectsStatedEnactmentRationale true true true false = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭莲花湖国家湿地公园保护管理条例».Extra1
