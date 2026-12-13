import Std

/- 《呼和浩特市气象条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-08-07
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市气象条例»

/- 原文
第十五条　广播、电视、报纸、网络等媒体和电信运营企业刊登、播发的气象预报和灾害性天气警报，必须是旗县级以上气象主管机构所属气象台站直接提供的适时气象信息，并标明发布时间和气象台站名称，且按照规定，及时、准确、无偿向用户发送或者刊登适时灾害性天气预报和气象灾害预警信号等信息。
-/

/- 气象信息刊播。媒体和电信运营企业刊播预警信息须核对来源、时效和署名，并按规定履行用户发布义务 -/
def weatherPublicationCompliant (qualifiedStation direct current timeMarked stationMarked
    alertsSentOnTime alertsAccurate alertsFree alertsPerRules : Bool) : Bool :=
  qualifiedStation && direct && current && timeMarked && stationMarked &&
    alertsSentOnTime && alertsAccurate && alertsFree && alertsPerRules

theorem indirectForecastFails (qualifiedStation current timeMarked stationMarked
    alertsSentOnTime alertsAccurate alertsFree alertsPerRules : Bool) :
    weatherPublicationCompliant qualifiedStation false current timeMarked stationMarked
      alertsSentOnTime alertsAccurate alertsFree alertsPerRules = false := by
  simp [weatherPublicationCompliant]

example : weatherPublicationCompliant true true true true true true true true true = true := rfl
example : weatherPublicationCompliant true true true true false true true true true = false := rfl

/- 原文
第十六条　机场、客运车站、地铁、旅游景区等公共场所和高速公路、城市主干道的运营单位或者管理单位，应当在收到气象主管机构所属气象台站提供的灾害性天气警报或者气象灾害预警信号后，及时向公众提示，并根据预报预警变化情况及时更新。
-/

/- 公共场所与道路预警提示。运营或管理单位收到所属气象台站提供的警报或预警信号后及时提示，预报预警变化时及时更新 -/
def publicAlertCompliant (coveredOperator stationWarning stationSignal changed timelyNotice timelyUpdate :
    Bool) : Bool :=
  !(coveredOperator && (stationWarning || stationSignal)) ||
    (timelyNotice && (!changed || timelyUpdate))

theorem changedAlertRequiresUpdate (warning signal : Bool)
    (received : (warning || signal) = true) :
    publicAlertCompliant true warning signal true true false = false := by
  simp [publicAlertCompliant, received]

example : publicAlertCompliant true false true true true true = true := rfl
example : publicAlertCompliant true true false true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市气象条例»
