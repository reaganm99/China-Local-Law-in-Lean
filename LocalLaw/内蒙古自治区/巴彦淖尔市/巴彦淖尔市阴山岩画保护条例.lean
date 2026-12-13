import Std

/- 《巴彦淖尔市阴山岩画保护条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市阴山岩画保护条例»

/- 原文
第十一条　在阴山岩画的保护范围和建设控制地带内，不得进行下列活动：
（一）存放爆炸性、易燃性、放射性、毒害性、腐蚀性等危害阴山岩画安全的物品；
（二）从事爆破、射击、开山、掘土、移土、采砂、采石、挖塘、烧砖等活动；
（三）占用或者破坏划定保留的绿地、河流水系、道路；
（四）擅自摆摊设点；
（五）排放污染物，随意倾倒废弃物；
（六）修建墓地；
（七）种植危害阴山岩画的植物；
（八）法律法规禁止的其他活动。
因特殊情况，需要在阴山岩画的保护范围和建设控制地带内，从事前款第二项所列活动的，应当按照有关法律法规的规定办理。
-/

/- 第一款第三、四项。在保护范围或建设控制地带内，不得占用或破坏划定保留的绿地、河流水系或道路，也不得擅自摆摊设点 -/
def prohibitedRockArtSiteUse
    (inProtectionArea inConstructionControlZone occupiesReserved damagesReserved
      stall authorized : Prop) : Prop :=
  (inProtectionArea ∨ inConstructionControlZone) ∧
    (occupiesReserved ∨ damagesReserved ∨ (stall ∧ ¬ authorized))

theorem eitherZoneCoversUnauthorizedStalls :
    prohibitedRockArtSiteUse True False False False True False ∧
    prohibitedRockArtSiteUse False True False False True False := by
  simp [prohibitedRockArtSiteUse]

example : prohibitedRockArtSiteUse False True True False True True := by
  simp [prohibitedRockArtSiteUse]
example : ¬ prohibitedRockArtSiteUse True False False False True True := by
  simp [prohibitedRockArtSiteUse]

/- 原文
第十六条　违反本条例第十二条的规定，擅自在阴山岩画保护范围和建设控制地带内拍摄电影、电视节目或者广告的，由市、旗县区人民政府文物主管部门责令停止；对阴山岩画造成损失的，予以赔偿。
-/

/- 违反第十二条擅自拍摄情形。保护范围或建设控制地带内擅自拍摄电影、电视节目或广告时，主管部门责令停止；造成岩画损失时还须赔偿 -/
def stopRockArtFilming
    (inProtectedZone film television advertisement authorized : Prop) : Prop :=
  inProtectedZone ∧ (film ∨ television ∨ advertisement) ∧ ¬ authorized

def compensateRockArtFilmingDamage
    (inProtectedZone film television advertisement authorized damageToRockArt : Prop) : Prop :=
  stopRockArtFilming inProtectedZone film television advertisement authorized ∧ damageToRockArt

theorem damageAddsCompensationToStopOrder :
    stopRockArtFilming True False True False False ∧
    ¬ compensateRockArtFilmingDamage True False True False False False ∧
    compensateRockArtFilmingDamage True False True False False True := by
  simp [compensateRockArtFilmingDamage, stopRockArtFilming]

example : compensateRockArtFilmingDamage True False False True False True := by
  simp [compensateRockArtFilmingDamage, stopRockArtFilming]
example : ¬ stopRockArtFilming True True False False True := by
  simp [stopRockArtFilming]

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市阴山岩画保护条例»
