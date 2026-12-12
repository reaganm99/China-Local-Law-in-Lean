import Std

/- 《江苏省气象灾害防御条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省气象灾害防御条例»

/- 原文
第二十条　气象主管机构应当会同有关部门和单位建立气象信息共享平台，监测网络成员单位应当向气象信息共享平台提供与气象有关的大气、水文、海洋、环境、生态等数据信息。
气象主管机构对气象灾害网络成员单位的气象灾害监测工作实行统一监督、指导。
-/

/- 监测网络成员单位提供数据的义务。监测网络成员单位应向气象信息共享平台提供与气象有关的数据。 -/
def platformDataDuty (networkMember weatherRelated : Bool) : Bool :=
  networkMember && weatherRelated

theorem nonMemberNoPlatformDataDuty (weatherRelated : Bool) :
    platformDataDuty false weatherRelated = false := by
  rfl

example : platformDataDuty true true = true := by decide
example : platformDataDuty true false = false := by decide

/- 原文
第二十四条　广播、电视、报纸、电信和互联网等各类新闻媒体和信息服务单位应当根据法律、法规的规定以及与当地气象主管机构所属的气象台站的协议，准确、及时传播当地气象主管机构所属的气象台站直接提供的适时气象信息或者气象预报节目。
前款规定的新闻媒体和信息服务单位通过传播气象信息获得收益的，应当提取一部分支持地方气象事业的发展。
-/

/- 传播气象信息收益的提取义务。本条第一款所列媒体和信息服务单位通过传播气象信息获得收益时，应提取部分收益支持地方气象事业。 -/
def weatherRevenueContributionDue
    (coveredPublisher disseminatesWeatherInfo earnsFromDissemination : Bool) : Bool :=
  coveredPublisher && disseminatesWeatherInfo && earnsFromDissemination

theorem coveredPublisherWithRevenueTriggersDuty
    (disseminatesWeatherInfo earnsFromDissemination : Bool) :
    weatherRevenueContributionDue true disseminatesWeatherInfo earnsFromDissemination =
      (disseminatesWeatherInfo && earnsFromDissemination) := by
  rfl

example : weatherRevenueContributionDue true true true = true := by decide
example : weatherRevenueContributionDue true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省气象灾害防御条例»
