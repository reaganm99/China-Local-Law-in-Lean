import Std

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国森林法》办法»

/- 原文
第十四条　自治区严格保护公益林。依法划定的公益林，由旗县级以上人民政府林业和草原主管部门设立界桩和标牌，严格用途管制。
-/

/- 公益林界桩及标牌。依法划定后由旗县级以上政府林业和草原主管部门设立界桩及标牌 -/
def publicForestMarkerObligationMet (lawfullyDesignated boundaryPosts signs : Bool) : Bool :=
  !lawfullyDesignated || (boundaryPosts && signs)

theorem designatedForestNeedsBothMarkers (boundaryPosts signs : Bool) :
    publicForestMarkerObligationMet true boundaryPosts signs = true ↔
      boundaryPosts = true ∧ signs = true := by
  cases boundaryPosts <;> cases signs <;> decide

example : publicForestMarkerObligationMet true true true = true := by decide
example : publicForestMarkerObligationMet true true false = false := by decide

/- 原文
第四十一条　采伐林地上的林木应当申请采伐许可证；农村牧区居民采伐自留地和房前屋后个人所有的零星林木，不需要申请采伐许可证。
采伐林地上的森林、林木，以采伐小班为单位核发采伐许可证。
-/

/- 采伐许可证申请及例外。采伐林地林木须申请许可证，农村牧区居民采伐自留地或房前屋后个人所有的零星林木除外 -/
def forestCuttingApplicationRequired
    (cutsForestLandTrees ruralPastoralResident privateScatteredTrees
      householdPlot aroundResidence : Bool) : Bool :=
  cutsForestLandTrees &&
    !(ruralPastoralResident && privateScatteredTrees && (householdPlot || aroundResidence))

theorem landOutsideListedSitesStillNeedsApplication :
    forestCuttingApplicationRequired true true true false false = true := by decide

example : forestCuttingApplicationRequired true true true true false = false := by decide
example : forestCuttingApplicationRequired true true false true false = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国森林法》办法»
