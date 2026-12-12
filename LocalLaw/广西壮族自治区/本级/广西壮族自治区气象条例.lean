import Std

/- 《广西壮族自治区气象条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区气象条例»

/- 原文
第十五条　广播、电视、报纸、电信、信息网络等公众媒体和信息服务单位向社会传播气象预报和灾害性天气警报等气象信息，必须使用气象主管机构所属的气象台站提供的适时气象信息，不得更改其内容，并标明气象台站名称和发布时间。
公众媒体和信息服务单位通过传播、转播气象信息获得的收益，应当按照国家或者自治区的规定提取，用于发展气象事业。
-/

/- 公众媒体和信息服务单位向社会传播气象信息。采用气象主管机构所属气象台站提供的适时信息、保持原文内容，并标明台站名称及发布时间。 -/
def publicWeatherDisseminationComplies
    (timelyFromAffiliatedStation unchanged stationNamed releaseTimeShown : Bool) : Bool :=
  timelyFromAffiliatedStation && unchanged && stationNamed && releaseTimeShown

theorem missingReleaseTimePreventsCompliantDissemination
    (source unchanged named : Bool) :
    publicWeatherDisseminationComplies source unchanged named false = false := by
  simp [publicWeatherDisseminationComplies]

example : publicWeatherDisseminationComplies true true true true = true := by decide
example : publicWeatherDisseminationComplies true false true true = false := by decide

/- 原文
第十六条　新闻报道、商业宣传等需要引用气象信息的，必须使用气象主管机构所属气象台站提供或者经气象主管机构审定的资料。不得虚拟气象信息制造商业效应或者新闻效应。
-/

/- 新闻报道、商业宣传等对气象信息的引用。资料可以由气象主管机构所属气象台站提供，也可以由气象主管机构审定。不得虚拟气象信息制造商业效应或者新闻效应。 -/
def weatherCitationComplies
    (fromAffiliatedStation approvedByAuthority fabricatedForEffect : Bool) : Bool :=
  (fromAffiliatedStation || approvedByAuthority) && !fabricatedForEffect

theorem noAcceptedSourcePreventsCompliantCitation (fabricated : Bool) :
    weatherCitationComplies false false fabricated = false := by
  simp [weatherCitationComplies]

example : weatherCitationComplies false true false = true := by decide
example : weatherCitationComplies true false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区气象条例»
