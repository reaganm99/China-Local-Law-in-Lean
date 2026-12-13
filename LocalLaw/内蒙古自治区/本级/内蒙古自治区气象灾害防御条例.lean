import Std

/- 《内蒙古自治区气象灾害防御条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区气象灾害防御条例»

/- 原文
第十八条　各级气象主管机构及其所属气象台站和与气象灾害监测、预报有关的部门应当提高气象灾害预报、警报的准确性、及时性和服务水平。
在少数民族聚居地区，向社会发布气象灾害预报、警报，应当使用国家通用语言文字，根据需要，可以同时使用当地通用的少数民族语言文字。
-/

/- 少数民族聚居地区面向社会发布气象灾害预报和警报的语言文字。发布应使用国家通用语言文字，同时使用当地通用的少数民族语言文字时需有相应需要。 -/
def meetsPublicationLanguageClause
    (inMinorityConcentratedArea publiclyIssued usesNational usesLocal needed : Bool) : Bool :=
  !(inMinorityConcentratedArea && publiclyIssued) || (usesNational && (!usesLocal || needed))

theorem localLanguageDoesNotReplaceNationalLanguage (needed : Bool) :
    meetsPublicationLanguageClause true true false true needed = false := by
  cases needed <;> decide

example : meetsPublicationLanguageClause true true true true true = true := by decide
example : meetsPublicationLanguageClause true true true true false = false := by decide
example : meetsPublicationLanguageClause true true true false false = true := by decide

/- 原文
第十九条　广播、电视、报纸、网络等媒体和电信运营企业，应当及时、准确、无偿地向公众播发或者刊登当地气象主管机构所属气象台站提供的适时灾害性天气预报和气象灾害预警信号。
-/

/- 媒体和电信运营企业公开传播当地气象台站提供的指定预报和信号。由当地气象主管机构所属气象台站提供适时灾害性天气预报或气象灾害预警信号时，适用主体应当向公众及时、准确、无偿播发或者刊登。 -/
inductive ForecastMaterial where
  | timelyDisastrousWeatherForecast
  | meteorologicalDisasterWarningSignal
  | other

def meetsPublicationDuty (mediaOrTelecom localAffiliatedStation : Bool)
    (material : ForecastMaterial) (publiclyBroadcastOrPublished timely accurate freeOfCharge : Bool)
    : Bool :=
  let covered := match material with
    | .timelyDisastrousWeatherForecast | .meteorologicalDisasterWarningSignal => true
    | .other => false
  !(mediaOrTelecom && localAffiliatedStation && covered) ||
    (publiclyBroadcastOrPublished && timely && accurate && freeOfCharge)

theorem chargingViolatesApplicablePublicationDuty :
    meetsPublicationDuty true true .meteorologicalDisasterWarningSignal true true true false =
      false := by decide

example : meetsPublicationDuty true true .timelyDisastrousWeatherForecast true true true true =
    true := by decide
example : meetsPublicationDuty true true .timelyDisastrousWeatherForecast true false true true =
    false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区气象灾害防御条例»
