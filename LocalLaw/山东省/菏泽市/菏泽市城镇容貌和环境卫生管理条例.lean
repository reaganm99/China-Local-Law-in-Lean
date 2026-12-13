import Std

/- 《菏泽市城镇容貌和环境卫生管理条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市城镇容貌和环境卫生管理条例»

/- 原文
第三条　城镇容貌和环境卫生管理坚持以人为本、服务优先、统一领导、分级负责、公众参与、社会监督的原则。
-/

/- 管理原则中的公众参与和社会监督。公众参与和社会监督均是管理原则。 -/
def a3Rule (participation oversight : Bool) : Bool := participation && oversight

theorem includesParticipationAndOversight : a3Rule true true = true := by decide
example : a3Rule true true = true := by decide
example : a3Rule true false = false := by decide

/- 原文
第十二条　城镇容貌和环境卫生责任人的责任如下：
（一）保持责任区内容貌整洁，无占道经营、店外经营、乱堆乱放、乱停车辆、乱贴乱画等现象；
（二）保持责任区内环境卫生，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）按照规定设置环境卫生公共设施，保持整洁、完好；
（四）法律、法规规定的其他城镇容貌和环境卫生工作。
-/

/- 环境卫生公共设施管护。责任人按规定设置环境卫生公共设施，并使其保持整洁、完好。 -/
def a12Rule (provided clean intact : Bool) : Bool := provided && clean && intact

theorem sanitationFacilitiesMustBeIntact : a12Rule true true false = false := by decide
example : a12Rule true true false = false := by decide
example : a12Rule true true true = true := by decide

/- 原文
第二十条　再生资源回收企业和个体经营者，应当采取设置围墙、硬质围挡或者遮盖等措施，保持收储场所整洁，不得在收储场所之外堆放废旧物品，不得焚烧废旧物品。
-/

/- 再生资源收储场所的措施与维护。再生资源回收经营者应采取围墙、硬质围挡或遮盖等措施，保持场所整洁，且不得在场外堆放废旧物品或焚烧废旧物品。 -/
def a20Rule (protectiveMeasure clean externalStorage burning : Bool) : Bool := protectiveMeasure && clean && !externalStorage && !burning

theorem burningPreventsCompliance : a20Rule true true false true = false := by decide
example : a20Rule true true false true = false := by decide
example : a20Rule true true false false = true := by decide

/- 原文
第二十九条　下列情形不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产或者居民生活的；
（四）在建筑物顶部；
（五）在国家机关、文物保护单位、风景名胜区等建筑控制地带；
（六）在所在地人民政府禁止的其他区域。
-/

/- 建筑物顶部或妨碍生产生活的广告设置。建筑物顶部以及妨碍生产或居民生活时禁止设置户外广告。 -/
def a29Rule (rooftop interferes : Bool) : Bool := rooftop || interferes

theorem rooftopAdvertisementProhibited : a29Rule true false = true := by decide
example : a29Rule true false = true := by decide
example : a29Rule false false = false := by decide

/- 原文
第四十二条　对工业垃圾、医疗垃圾、电子垃圾等，应当按照国家有关规定单独收集、运输，严禁混入生活垃圾。
-/

/- 工业和电子垃圾的收集运输。工业和电子垃圾按国家有关规定单独收集、运输，严禁混入生活垃圾。 -/
def a42Rule (separateCollection separateTransport mixed : Bool) : Bool := separateCollection && separateTransport && !mixed

theorem separateCollectionAndTransportRequired : a42Rule true false false = false := by decide
example : a42Rule true false false = false := by decide
example : a42Rule true true false = true := by decide

/- 原文
第五十一条　本条例自2016年12月1日起施行。
-/

/- 施行日。以条文原文2016年12月1日为起点，对有效日历日期的年月日整数编码作比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def a51ReachedStatedDate (dateCode : Nat) : Bool :=
  decide (20161201 ≤ dateCode)

theorem includesStatedEffectiveDate : a51ReachedStatedDate 20161201 = true := by decide
example : a51ReachedStatedDate 20161202 = true := by decide
example : a51ReachedStatedDate 20161130 = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市城镇容貌和环境卫生管理条例»
