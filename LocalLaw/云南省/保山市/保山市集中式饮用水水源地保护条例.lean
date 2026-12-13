import Std

/- 《保山市集中式饮用水水源地保护条例》
保山市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
-/

namespace LocalLaw.«云南省».«保山市».«保山市集中式饮用水水源地保护条例»

/- 原文
第二十条　在地下水集中式饮用水水源保护区内，人工回灌补给地下水不得恶化地下水质，农田灌溉的水质应当符合国家农田灌溉水质标准，从事地质钻探、隧道挖掘、地下施工、地下勘探等活动应当采取防护措施，防止破坏和污染地下水集中式饮用水水源。
-/

/- 地下水集中式饮用水水源保护区内的活动。人工回灌不得恶化水质，农田灌溉水质须达标，地质钻探等活动须采取防护措施。 -/
def protectedGroundwaterActivityComplies
    (insideZone recharges worsensQuality irrigates meetsStandard undergroundWork precautions : Bool) : Bool :=
  !insideZone || ((!recharges || !worsensQuality) &&
    (!irrigates || meetsStandard) && (!undergroundWork || precautions))

theorem protectedGroundwaterWorkRequiresPrecautions
    (recharges worsensQuality irrigates meetsStandard : Bool) :
    protectedGroundwaterActivityComplies
      true recharges worsensQuality irrigates meetsStandard true false = false := by
  simp [protectedGroundwaterActivityComplies]

example : protectedGroundwaterActivityComplies true true false true true true true = true := by decide
example : protectedGroundwaterActivityComplies true true true true true true true = false := by decide
example : protectedGroundwaterActivityComplies true false false true false false false = false := by decide

/- 原文
第二十六条　市、县（市、区）人民政府应当建立集中式饮用水水源地安全巡查制度，加强安全技术防范设施建设，对集中式饮用水水源地及相关设施进行巡查，发现影响集中式饮用水水源地安全的行为，应当及时采取措施、消除影响并依法处理。
-/

/- 市、县（市、区）人民政府发现影响水源地安全行为后的处置义务。发现后应及时采取措施、消除影响并依法处理。 -/
def waterSourceResponseComplies
    (detected timelyMeasures impactRemoved handledLawfully : Bool) : Bool :=
  !detected || (timelyMeasures && impactRemoved && handledLawfully)

theorem detectedSourceImpactRequiresResolution
    (timelyMeasures handledLawfully : Bool) :
    waterSourceResponseComplies true timelyMeasures false handledLawfully = false := by
  simp [waterSourceResponseComplies]

example : waterSourceResponseComplies true true true true = true := by decide
example : waterSourceResponseComplies true false true true = false := by decide
example : waterSourceResponseComplies false false false false = true := by decide

end LocalLaw.«云南省».«保山市».«保山市集中式饮用水水源地保护条例»
