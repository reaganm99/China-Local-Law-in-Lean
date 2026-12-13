import Std

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例»

/- 原文
第二十二条　在泉域保护范围内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）人民政府水行政主管部门备案。勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位和个人不得擅自将勘探孔变更为水源井。
水行政主管部门协助自然资源主管部门对泉域内地质勘探进行监督。
-/

/- 泉域保护范围内水文地质勘探的许可、备案及勘探后封孔。须持自然资源主管部门颁发的勘查许可证并向当地县级水行政主管部门备案；勘探结束后，对无需保留的钻孔须限期封闭 -/
def explorationFormalities (holdsLicense filedWithLocalWaterAuthority : Bool) : Bool :=
  holdsLicense && filedWithLocalWaterAuthority

def closureRequired (explorationEnded retainedForMonitoringOrExperiments : Bool) : Bool :=
  explorationEnded && !retainedForMonitoringOrExperiments

theorem completedExplorationRequiresClosure
    (holdsLicense filedWithLocalWaterAuthority : Bool)
    (h : explorationFormalities holdsLicense filedWithLocalWaterAuthority = true) :
    holdsLicense = true ∧ filedWithLocalWaterAuthority = true ∧
      closureRequired true false = true := by
  cases holdsLicense <;> cases filedWithLocalWaterAuthority <;>
    simp_all [explorationFormalities, closureRequired]

example : explorationFormalities true true = true ∧ closureRequired true false = true := by decide
example : explorationFormalities true false = false ∧ closureRequired true true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例»


/- 《晋城市延河泉域和三姑泉域水资源保护条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例».Extra11

/- 原文
第十一条　延河泉域重点保护区范围：
延河泉水出露处保护区：以泉口为中心，周围一平方公里范围的河谷及山地。
下河泉保护区：沿沁河河谷，北起润城、刘善村北，向南沿沁河河谷经河头、下河、东庄北至阳城水轮泵站西边河谷；沿芦苇河河谷向上游经八甲口、上孔至美泉南的河谷中。
-/

/- 延河泉域重点保护区。使用条文地貌与河谷边界作为输入，单独处理以延河泉口为中心的一平方公里范围。 -/
structure YanheLocation where
  inOneSquareKilometerAroundOutlet : Bool
  valleyAtOutlet : Bool
  mountainAtOutlet : Bool
  qinValleyRunchengLiushanNorthToWestOfYangchengPumpStation : Bool
  luweiValleyUpstreamViaBajiakouAndShangkongToSouthOfMeiquan : Bool

def yanheKeyZone (p : YanheLocation) : Bool :=
  (p.inOneSquareKilometerAroundOutlet && (p.valleyAtOutlet || p.mountainAtOutlet)) ||
    p.qinValleyRunchengLiushanNorthToWestOfYangchengPumpStation ||
    p.luweiValleyUpstreamViaBajiakouAndShangkongToSouthOfMeiquan

theorem outletMountainsAreProtected (p : YanheLocation)
    (inside : p.inOneSquareKilometerAroundOutlet = true)
    (mountain : p.mountainAtOutlet = true) : yanheKeyZone p = true := by
  simp [yanheKeyZone, inside, mountain]

example : yanheKeyZone ⟨false, false, false, true, false⟩ = true := by decide
example : yanheKeyZone ⟨true, false, false, false, false⟩ = false := by decide

/- 原文
第十二条　三姑泉域重点保护区范围：
郭壁泉重点保护区：沿丹河北起河东村，南至苇滩，包括两岸五百米及五七一六厂。
三姑泉重点保护区：北起南背村南五百米，西至双窑村东及怀峪村一带，南至省界。
高平丹河渗漏段重点保护区：北起南王庄，南至韩庄，西至太焦铁路以西三百米，东至丹河现代河道东五百米。
白水河灰岩渗漏段重点保护区：北起晋城市区以南二零八国道，自北而南沿白水河至甘寺，包括东、西两岸各五百米。
-/

/- 三姑泉域重点保护区。按四处保护区分别表示文中地理边界，以米计量河岸距离。 -/
structure SanguLocation where
  danRiverHedongToWeitan : Bool
  danRiverBankDistance : Nat
  inFactory5716 : Bool
  insideSanguVillageAndProvincialBounds : Bool
  betweenNanwangzhuangAndHanzhuang : Bool
  insideTaijiaoWest300AndModernDanEast500 : Bool
  baishuiFromNationalHighway208ToGansi : Bool
  baishuiBankDistance : Nat

def sanguKeyZone (p : SanguLocation) : Bool :=
  (p.danRiverHedongToWeitan && decide (p.danRiverBankDistance ≤ 500)) ||
    p.inFactory5716 || p.insideSanguVillageAndProvincialBounds ||
    (p.betweenNanwangzhuangAndHanzhuang && p.insideTaijiaoWest300AndModernDanEast500) ||
    (p.baishuiFromNationalHighway208ToGansi && decide (p.baishuiBankDistance ≤ 500))

theorem baishuiIncludesFiveHundredMeters (p : SanguLocation)
    (reach : p.baishuiFromNationalHighway208ToGansi = true)
    (distance : p.baishuiBankDistance = 500) : sanguKeyZone p = true := by
  simp [sanguKeyZone, reach, distance]

example : sanguKeyZone ⟨false, 900, true, false, false, false, false, 900⟩ = true := by decide
example : sanguKeyZone ⟨false, 900, false, false, false, false, true, 501⟩ = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例».Extra11
