import Std

/- 《崇左市壮族天琴艺术传承发展条例》
崇左市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市壮族天琴艺术传承发展条例»

/- 原文
第三条　本条例所称壮族天琴艺术，是崇左地区壮族先民在长期生产生活中形成并流传至今的，与天琴相关的具有历史、文学、艺术价值的音乐、舞蹈等传统艺术表现形式。
-/

/- 壮族天琴艺术的定义。按形成地域与背景、延续性、天琴关联和价值识别传统艺术表现形式。 -/
def isTianqinArt (formedInLocalZhuangLife passedDown related hasValue traditional : Bool) : Bool :=
  formedInLocalZhuangLife && passedDown && related && hasValue && traditional

theorem unrelatedFormDoesNotQualify (origin inherited value traditional : Bool) :
    isTianqinArt origin inherited false value traditional = false := by
  simp [isTianqinArt]

example : isTianqinArt true true true true true = true := by decide
example : isTianqinArt true false true true true = false := by decide

/- 原文
第二十二条　市人民政府应当将壮族天琴艺术纳入全市统一的文化艺术资源数字化平台，运用数字信息技术展示和传播壮族天琴艺术，除依法应当保密的信息外，应当向社会开放。
-/

/- 统一数字化平台及信息公开。市政府须纳入全市统一平台、利用数字技术展示传播并向社会开放非依法保密信息。 -/
def meetsPlatformDuties (included digitallyShared legallyConfidential opened : Bool) : Bool :=
  included && digitallyShared && (legallyConfidential || opened)

theorem withholdingPublicMaterialFails (included digitallyShared : Bool) :
    meetsPlatformDuties included digitallyShared false false = false := by
  simp [meetsPlatformDuties]

example : meetsPlatformDuties true true false true = true := by decide
example : meetsPlatformDuties false true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市壮族天琴艺术传承发展条例»
