import Std

/- 《广西壮族自治区无线电管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区无线电管理条例»

/- 原文
第九条　使用无线电频率应当符合法律、行政法规规定的条件，依法取得无线电频率使用许可，但是国家规定不需要取得无线电频率使用许可的除外。使用无线电频率按照国家有关规定缴纳无线电频率占用费。
-/

/- 频率使用许可。使用频率须符合法律、行政法规规定的条件，且取得许可或属于国家规定免领许可的情形；占用费另依国家规定。 -/
def frequencyUseMeetsLicensingRule (statutoryConditions licensed exempt : Bool) : Bool :=
  statutoryConditions && (licensed || exempt)

theorem frequencyExemptionKeepsStatutoryConditions (statutoryConditions : Bool) :
    frequencyUseMeetsLicensingRule statutoryConditions false true = statutoryConditions := by
  cases statutoryConditions <;> rfl

example : frequencyUseMeetsLicensingRule true false true = true := rfl
example : frequencyUseMeetsLicensingRule false false true = false := rfl
example : frequencyUseMeetsLicensingRule true false false = false := rfl

/- 原文
第十一条　设置、使用无线电台（站）应当符合法律、行政法规规定的条件，并取得无线电台执照，但是法律、行政法规规定不需要取得无线电台执照的除外。需要使用无线电台识别码的，应当同时取得无线电台识别码。
-/

/- 无线电台设置、使用的行政凭证。设置或使用无线电台须符合法定条件，取得执照或依法免领；需要使用识别码时还须取得识别码。 -/
def stationMeetsAuthorizationRule
    (statutoryConditions licensed exempt needsIdentification hasIdentification : Bool) : Bool :=
  statutoryConditions && (licensed || exempt) && (!needsIdentification || hasIdentification)

theorem stationLicenceExemptionKeepsRequiredIdentification
    (statutoryConditions hasIdentification : Bool) :
    stationMeetsAuthorizationRule statutoryConditions false true true hasIdentification =
      (statutoryConditions && hasIdentification) := by
  cases statutoryConditions <;> cases hasIdentification <;> rfl

example : stationMeetsAuthorizationRule true false true true true = true := rfl
example : stationMeetsAuthorizationRule true false true true false = false := rfl
example : stationMeetsAuthorizationRule true true false false false = true := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区无线电管理条例»
