import Std

/- 《固原市城市环境卫生管理条例》
固原市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市城市环境卫生管理条例»

/- 原文
第六条　环境卫生管理实行责任区和责任人制度。责任区由城市管理部门划定。责任人在划定责任区域内负责做好环境卫生工作。
（一）城市主次干道路、隧道、人行天桥等区域的环境卫生，由城市管理部门或者相关部门负责；
（二）国家机关、团体、部队、企事业单位的管理区域，由本单位负责；
（三）居民住宅区由物业服务企业负责；未实行物业管理的居民住宅区由所在地乡（镇）人民政府、街道办事处负责；
（四）湖泊、流经城市的渠、沟、河等水域及沿岸的管理范围，由管理单位负责；
（五）未纳入城市清扫保洁的街巷按照属地管理原则，由所在地乡（镇）人民政府、街道办事处负责；
（六）商品交易市场、会展场所、便民摊点，由开办单位或者经营管理单位负责；
（七）临街门店按照门前三包范围由物业管理者或者经营者负责；
（八）机场、车站、停车场、公园、广场、景区、文化体育娱乐场所、公共绿地、绿化带等公共场所，由管理单位或者经营者负责；
（九）建筑工地由施工单位负责；
（十）公共厕所、垃圾中转站及其他环境卫生设施，由环境卫生专业管理单位或者产权人负责。
责任人或者管理人应当定期对易生蚊蝇、鼠害、病媒生物孳生的场所及设施进行消毒防疫。
除第一款规定区域外，其他建（构）筑物或者设施、场所的使用人为环境卫生责任区的责任人，但所有权人、管理人或者使用人之间约定管理责任的，由约定的责任人负责。
-/

/- 居民住宅区责任归属。实行物业管理的住宅区由物业服务企业负责，未实行的由所在地乡镇人民政府或街道办事处负责。 -/
def localResidentialDuty (residential managedByPropertyService : Bool) : Bool :=
  residential && !managedByPropertyService

theorem localResidentialDutyCase  : localResidentialDuty true false = true := by
  simp [localResidentialDuty]

example : localResidentialDuty true false = true := by decide
example : localResidentialDuty true true = false := by decide

/- 原文
第九条　城市公共区域内的环境卫生实行机械化保洁作业。
-/

/- 城市公共区域保洁。城市公共区域实行机械化保洁作业。 -/
def cleaningModeCompliant (publicUrbanArea mechanized : Bool) : Bool :=
  !publicUrbanArea || mechanized

theorem cleaningModeCompliantCase  : cleaningModeCompliant true true = true := by
  simp [cleaningModeCompliant]

example : cleaningModeCompliant true true = true := by decide
example : cleaningModeCompliant true false = false := by decide

/- 原文
第十五条　单位和个人应当按照规定的时间、地点、方式，分类倾倒、投放废弃物，不得随意倾倒、抛撒、堆放。
生活垃圾由产生垃圾的单位或者个人按照城市管理部门指定的地点分类投放。
处置建筑垃圾的单位，应当向城市管理部门提出申请，获得城市建筑垃圾处置核准后方可处置；单位和个人应当将装饰装修房屋产生的建筑垃圾单独运送、投放到指定场所，不得随意倾倒、抛撒、堆放或者混入生活垃圾。
住宿、餐饮以及机关、院校等单位产生的餐厨垃圾，应当单独收集和处置，或者委托有关单位收集和处置，不得直接将餐厨垃圾倒入排水管网；餐饮业经营者应当配备使用地面防护及油烟净化设施，避免对地面和空气造成污染。
医疗单位、生物制品生产单位、屠宰场等产生的带有病毒、病菌和其他有毒有害物质等特种垃圾，应当按照有关规定单独收集、运输，并集中进行无害化处理，不得混入生活垃圾。
清运垃圾采用分类、封闭方式，并按照规定的时间进行清运。做到日产日清、车走地净、容器整洁。
-/

/- 第三款建筑垃圾处置核准。处置建筑垃圾的单位须向城市管理部门申请并取得核准后方可处置。 -/
def constructionWasteEligible (appliedToCityManagement approved : Bool) : Bool :=
  appliedToCityManagement && approved

theorem constructionWasteEligibleCase  : constructionWasteEligible true false = false := by
  simp [constructionWasteEligible]

example : constructionWasteEligible true true = true := by decide
example : constructionWasteEligible true false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市城市环境卫生管理条例»
