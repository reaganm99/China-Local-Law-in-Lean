import Std

/- 《枣庄市网格化服务管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2022-12-25，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市网格化服务管理条例»

/- 原文
第三条　本条例所称网格，是指在城乡社区、行政村以及其他特定空间区划之内划分的基层综合服务管理单元。
本条例所称网格化服务管理，是指以网格为基本服务管理单元，以网格化信息平台为支撑，整合基层服务管理资源，组织实施的基础信息采集、社情民意收集、法律政策宣传、民生事项服务、矛盾纠纷排查化解、安全隐患排查、社会治安防控等活动。
-/

/- 网格化服务管理的单元和平台。网格化服务管理以网格为基本单元，以网格化信息平台为支撑。 -/
def hasGridAndPlatform (gridAsUnit platformSupport : Bool) : Bool := gridAsUnit && platformSupport

theorem platformSupportRequired  : hasGridAndPlatform true false = false := by rfl

example : hasGridAndPlatform true true = true := by decide
example : hasGridAndPlatform false true = false := by decide

/- 原文
第十五条　网格化服务管理工作主要包括下列内容：
（一）基础信息采集。依法采集、登记、核实网格内的实有人口、房屋、单位和标准地址等基础数据、动态信息；
（二）社情民意收集。收集村民、居民的意见、建议和要求，及时上报影响社会稳定的事件信息；
（三）法律政策宣传。宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭等方面的法律、法规和国家方针政策；
（四）民生事项服务。协助办理公共事务、开展公益活动，为老弱病残、留守儿童等弱势群体以及特殊人群提供服务；
（五）矛盾纠纷排查化解。排查上报网格内各类矛盾纠纷隐患，协助有关部门、单位做好化解处置工作；
（六）安全隐患排查。走访巡查网格内居民和重点单位、重点场所，及时报告公共安全、卫生健康、城市管理和环境保护等领域的问题隐患；
（七）社会治安防控。协助做好网格内流动人口和出租房屋服务管理等工作，指导群众落实治安防范措施；
（八）其他事项。
-/

/- 社情民意收集。收集居民和村民的意见、建议和要求属于网格化服务管理事项。 -/
def collectsPublicViews (villager resident opinion suggestion request : Bool) : Bool := (villager || resident) && (opinion || suggestion || request)

theorem villagerSuggestionIncluded  : collectsPublicViews true false false true false = true := by rfl

example : collectsPublicViews false true false false true = true := by decide
example : collectsPublicViews true false false false false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市网格化服务管理条例»
