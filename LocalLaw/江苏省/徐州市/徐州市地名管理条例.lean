import Std

/- 《徐州市地名管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市地名管理条例»

/- 原文
第二十条　市、县（市、区）民政部门应当对地名标志的设置、维护、更新进行检查监督，发现下列情形之一的，应当通知设置单位在三十日内完成设置、维护、更新：
（一）未按照国家规定标准执行的；
（二）使用非标准地名或者用字不规范的；
（三）地名已更名，地名标志未改名称的；
（四）锈蚀、破损、字迹模糊或者残缺不全的；
（五）设置位置不当的。
-/

/- 地名标志检查发现的问题。民政部门检查发现至少一项列明问题时，应通知设置单位在三十日内完成相关事项 -/
def nameSignNoticeDays (failsNationalStandard nonstandardNameOrText
    stillUsesOldName deterioratedOrIncomplete misplaced : Bool) : Option Nat :=
  if failsNationalStandard || nonstandardNameOrText || stillUsesOldName ||
      deterioratedOrIncomplete || misplaced then some 30 else none

theorem oldNameTriggersThirtyDayNotice (failsNationalStandard nonstandardNameOrText
    deterioratedOrIncomplete misplaced : Bool) :
    nameSignNoticeDays failsNationalStandard nonstandardNameOrText true
      deterioratedOrIncomplete misplaced = some 30 := by
  cases failsNationalStandard <;> cases nonstandardNameOrText <;> rfl

example : nameSignNoticeDays false false false true false = some 30 := rfl
example : nameSignNoticeDays false false false false false = none := rfl

/- 原文
第二十四条　下列范围内应当使用标准地名：
（一）地名标志、交通标志、广告牌匾等标识；
（二）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；
（三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；
（四）辞书等工具类以及教材教辅等学习类公开出版物；
（五）向社会公开的地图；
（六）法律、行政法规规定应当使用标准地名的其他情形。
鼓励、引导在前款规定范围外规范使用标准地名。
-/

/- 标准地名的强制使用范围。区分不同使用场景，并判断其是否被列举或者由法律、行政法规规定 -/
inductive PlaceNameUse where
  | signage | publicPlatformInformation | officialDocumentOrCertificate
  | publicReferenceOrLearningPublication | map | other

def mustUseStandardPlaceName (use : PlaceNameUse)
    (mapPubliclyAvailable otherwiseRequiredByLawOrRegulation : Bool) : Bool :=
  otherwiseRequiredByLawOrRegulation || (match use with
    | .signage | .publicPlatformInformation | .officialDocumentOrCertificate
    | .publicReferenceOrLearningPublication => true
    | .map => mapPubliclyAvailable
    | .other => false)

theorem publicMapRequiresStandardName (otherwiseRequired : Bool) :
    mustUseStandardPlaceName .map true otherwiseRequired = true := by
  cases otherwiseRequired <;> rfl

example : mustUseStandardPlaceName .other false true = true := rfl
example : mustUseStandardPlaceName .map false false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市地名管理条例»


/- 《徐州市地名管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市地名管理条例».Extra23

/- 原文
第二十三条　经依法批准的地名为标准地名。
-/

/- 全文。经依法批准的地名认定为标准地名。 -/
def standardPlaceName23 (placeName approved competentLegalProcess : Bool) : Bool := placeName && approved && competentLegalProcess
theorem standardPlaceName23Positive : standardPlaceName23 true true true = true := rfl
example : standardPlaceName23 true true true = true := rfl
example : standardPlaceName23 true true false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市地名管理条例».Extra23
