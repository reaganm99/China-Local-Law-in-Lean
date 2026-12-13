import Std

/- 《邵阳市乡村公路管理养护规定》
邵阳市人民代表大会常务委员会 · 索引公布日 2023-08-31，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市乡村公路管理养护规定»

/- 原文
第七条　乡（镇）人民政府、街道办事处，村（居）委会应当就其管理养护的乡村公路制定相应的管理养护制度，并将公路名称、编号、起止位置、公路用地或者公路保护用地、建筑控制区范围以及禁止行为等重要事项在公路两侧予以公示。
-/

/- 乡村公路的管理养护单位。负责管理养护的乡镇政府、街道办事处和村居委会须制定制度，并在公路两侧公示条文列举的重要事项。 -/
def roadDisclosureComplete
    (bothSides namePosted numberPosted endpointsPosted landOrProtectionLandPosted
      buildingControlPosted prohibitedActsPosted otherImportantItemsPosted : Bool) : Bool :=
  bothSides && namePosted && numberPosted && endpointsPosted &&
    landOrProtectionLandPosted && buildingControlPosted && prohibitedActsPosted &&
    otherImportantItemsPosted

def roadManagementComplies (systemEstablished disclosureComplete : Bool) : Bool :=
  systemEstablished && disclosureComplete

theorem maintenanceSystemRequired (disclosureComplete : Bool) :
    roadManagementComplies false disclosureComplete = false := by
  rfl

example :
    roadManagementComplies true
      (roadDisclosureComplete true true true true true true true true) = true := by rfl
example :
    roadManagementComplies true
      (roadDisclosureComplete false true true true true true true true) = false := by rfl

end LocalLaw.«湖南省».«邵阳市».«邵阳市乡村公路管理养护规定»
