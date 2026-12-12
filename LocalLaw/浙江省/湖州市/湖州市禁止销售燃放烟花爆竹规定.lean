import Std

/- 《湖州市禁止销售燃放烟花爆竹规定》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定»

/- 原文
第五条　市、县（区）人民政府应当在禁止销售、燃放烟花爆竹的区域和禁止燃放的地点，设置明显的标志或者予以公告。
任何单位和个人不得污损、破坏禁止销售、燃放烟花爆竹的标志。
-/

/- 第五条第一款。对禁售禁放区域或禁放地点，明显标志与公告均可满足政府公示要求。 -/
def noticeRequirementMet (banArea banSite clearSign announcement : Bool) : Bool :=
  !(banArea || banSite) || clearSign || announcement

theorem notice_missing_at_covered_place (banArea banSite : Bool)
    (covered : (banArea || banSite) = true) :
    noticeRequirementMet banArea banSite false false = false := by
  simp [noticeRequirementMet, covered]

example : noticeRequirementMet false true false true = true := by decide
example : noticeRequirementMet true false false false = false := by decide

/- 原文
第八条　本市国家机关、社会团体、企事业单位以及其他组织，应当开展禁止销售、燃放烟花爆竹的宣传教育活动。
电视、广播、报刊、网络等新闻媒体，应当开展禁止销售、燃放烟花爆竹和移风易俗的公益性宣传。
鼓励村、社区和住宅小区的自治公约规定禁止燃放烟花爆竹的内容。
-/

/- 第八条前两款。本市组织承担宣传教育义务，新闻媒体承担公益宣传义务，两项要求分别判断。 -/
def publicityRequirementsMet (localOrganization newsMedia education publicInterest : Bool) : Bool :=
  (!localOrganization || education) && (!newsMedia || publicInterest)

theorem publicity_alone_insufficient_for_dual_role :
    publicityRequirementsMet true true false true = false := by decide

example : publicityRequirementsMet true true true true = true := by decide
example : publicityRequirementsMet false true false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市禁止销售燃放烟花爆竹规定»
