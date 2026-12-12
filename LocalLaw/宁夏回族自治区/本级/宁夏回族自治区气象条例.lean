import Std

/- 《宁夏回族自治区气象条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2020-11-25
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区气象条例»

/- 原文
第十二条　广播、电视、报刊等新闻单位以及声讯服务系统、计算机网络、无线寻呼系统、电子屏幕等媒介，公开向社会播发、刊登和传播气象预报和灾害性天气警报，必须使用当地气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布气象台站的名称和发布时间。通过传播气象信息获得的收益，应当提取一部分支持气象事业的发展。
-/

/- 社会公开传播气象信息。使用当地气象主管机构所属台站直接提供的适时信息，并标明台站名称和发布时间。 -/
def weatherPublicationCompliant
    (localStationDirect timely stationNamed releaseTimeShown : Bool) : Bool :=
  localStationDirect && timely && stationNamed && releaseTimeShown

theorem weatherPublicationRequiresAttribution (direct timely name time : Bool)
    (h : weatherPublicationCompliant direct timely name time = true) :
    name = true ∧ time = true := by
  cases direct <;> cases timely <;> cases name <;> cases time <;>
    simp_all [weatherPublicationCompliant]

example : weatherPublicationCompliant true true true true = true := by decide
example : weatherPublicationCompliant true true true false = false := by decide

/- 原文
第十六条　各级气象台站在确保公益性气象无偿服务的前提下，根据用户需要，可以依法开展以下气象科技有偿服务：
（一）专为用户需要加工制作的专业、专项气象预报、警报，气象情报；
（二)为诉讼、保险索赔以及为非气象机构气象探测数据提供气象鉴证；
（三）专为工程项目设计、建设提供气候论证和为大气环境影响评价提供的统计、加工、分析的气象资料；
（四）气象专用计量器具、设备的检定和维修；
（五）气象科技培训、咨询，气象科研成果转让。
-/

/- 气象台站有偿服务。依法开展列举的有偿服务须保障公益性气象无偿服务，并根据用户需要开展。 -/
def paidWeatherServiceEligible
    (freeServiceProtected userNeedsService listedService lawful : Bool) : Bool :=
  freeServiceProtected && userNeedsService && listedService && lawful

theorem paidWeatherServicePreservesFreeService (freeService demand listed lawful : Bool)
    (h : paidWeatherServiceEligible freeService demand listed lawful = true) :
    freeService = true := by
  cases freeService <;> simp_all [paidWeatherServiceEligible]

example : paidWeatherServiceEligible true true true true = true := by decide
example : paidWeatherServiceEligible false true true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区气象条例»
