import Std

/- 《沈阳历史文化名城保护条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2009-08-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳历史文化名城保护条例»

/- 原文
第一条　根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。
-/

/- 条例制定依据。列举文物保护法、城乡规划法与历史文化名城名镇名村保护条例，并结合本市实际。 -/
def heritageBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : heritageBasisCovered true true false = false := rfl

example : heritageBasisCovered true true true = true := rfl
example : heritageBasisCovered true false true = false := rfl

/- 原文
第十三条　历史文化名城保护的主要内容包括：历史城区、历史文化街区、历史建筑、历史文化名镇名村和非物质文化遗产等。
-/

/- 主要保护内容中的具名类别。历史城区、历史文化街区、历史建筑、历史文化名镇名村与非物质文化遗产均属所列类别。 -/
inductive HeritageCategory where
  | historicCityArea | historicDistrict | historicBuilding | historicTownOrVillage
  | intangibleHeritage | other

def expresslyListed : HeritageCategory → Bool
  | .other => false
  | _ => true

theorem intangibleHeritageListed : expresslyListed .intangibleHeritage = true := rfl

example : expresslyListed .historicDistrict = true := rfl
example : expresslyListed .other = false := rfl

/- 原文
第十五条　历史文化街区包括方城、慈恩寺、沈阳站---中山路---中山广场、铁西工人村等。方城历史文化街区保护范围是西顺城街、北顺城路、东顺城街、南顺城路以内的区域。慈恩寺历史文化街区保护范围是南至富教巷和般若寺巷、北至龙凤寺巷、东至大佛寺巷和慈恩寺东巷、西至大南街。沈阳站---中山路---中山广场历史文化街区保护范围是西至长大铁路、东至和平大街、中山路沿线南北各一个街区以及沈阳站、中山广场周边地区。铁西工人村历史文化街区保护范围是东至肇工街、南至南十一西路、西至重工街、北至南十西路。
-/

/- 方城历史文化街区的保护范围。方城保护范围由西顺城街、北顺城路、东顺城街和南顺城路围合。 -/
def withinFangcheng (insideWest insideNorth insideEast insideSouth : Bool) : Bool :=
  insideWest && insideNorth && insideEast && insideSouth

theorem outsideNorthExcluded (west east south : Bool) :
    withinFangcheng west false east south = false := by
  cases west <;> rfl

example : withinFangcheng true true true true = true := rfl
example : withinFangcheng true true false true = false := rfl

/- 原文
第二十四条　历史建筑的所有权人应当按照保护规划和修缮标准的要求，负责历史建筑的维护和修缮。所有权人和管理人、使用人对维护、修缮义务另有约定的，从其约定。对于所有权人和管理人、使用人确不具备维护、修缮能力的历史建筑，市和区、县（市）人民政府应当采取措施进行保护。
-/

/- 历史建筑权利人缺乏维护修缮能力时的政府责任。所有权人和管理人、使用人均确不具备维护修缮能力时，市和区县政府应采取保护措施。 -/
def governmentProtectionRequired (ownerCan managerCan userCan : Bool) : Bool :=
  !(ownerCan || managerCan || userCan)

theorem managerCapacityPreventsFallback (owner user : Bool) :
    governmentProtectionRequired owner true user = false := by
  cases owner <;> rfl

example : governmentProtectionRequired false false false = true := rfl
example : governmentProtectionRequired false false true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳历史文化名城保护条例»
