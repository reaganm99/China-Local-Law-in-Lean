import Std

/- 《安康市汉阴凤堰梯田保护与利用条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
-/

namespace LocalLaw.«陕西省».«安康市».«安康市汉阴凤堰梯田保护与利用条例»

/- 原文
第十八条　汉阴县人民政府农业农村、生态环境、住房和城乡建设、文化和旅游广电、凤堰梯田管理机构和所在地的镇人民政府应当按照各自职责，加强凤堰梯田保护区域内的农业面源污染防治、病虫害防控、灌溉水质监测，防止有毒有害物质、农作物病虫害对凤堰梯田的生态环境造成破坏，对垃圾和污水应当实施无害化处理或者资源化利用。
-/

/- 梯田保护区域职责及污染治理。按各主体职责落实面源污染防治、病虫害防控、灌溉水质监测和生态损害防止义务。垃圾和污水分别实行无害化处理或资源化利用。 -/
def terraceProtection (runoffControl pestControl waterMonitoring damagePrevention
    wasteSafe wasteReused sewageSafe sewageReused : Bool) : Bool :=
  runoffControl && pestControl && waterMonitoring && damagePrevention &&
    (wasteSafe || wasteReused) && (sewageSafe || sewageReused)

theorem differentTreatmentMethodsAllowed :
    terraceProtection true true true true true false false true = true := by decide

example : terraceProtection true true true true false true true false = true := by decide
example : terraceProtection true true true true true false false false = false := by decide

/- 原文
第二十五条　禁止在凤堰梯田保护区域内实施下列行为：
（一）擅自在保护范围内进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
（二）工程设计方案未经文物行政部门同意，擅自在建设控制地带内进行建设工程；
（三）擅自迁移、拆除不可移动文物；
（四）擅自修缮不可移动文物，明显改变文物原状；
（五）未制定原址保护措施，或者原址保护措施未经文物行政部门批准，擅自开工建设；
（六）进行大型基本建设工程，或者在保护范围、建设控制地带内进行建设工程，未依法进行考古调查、勘探；
（七）擅自在原址重建已经全部毁坏的不可移动文物；
（八）擅自从事文物修缮、迁移、重建；
（九）侵占、毁坏水工程及堤防、护岸等有关设施，毁坏防汛、水文监测、水文地质监测设施的；
（十）在水工程保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动的；
（十一）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件的，或者因开发土地造成土地荒漠化、盐渍化的；
（十二）随意倾倒、抛撒、堆放或者焚烧生活垃圾的；
（十三）法律法规规定的其他禁止行为。
-/

/- 保护区域内的禁止行为。依十三项分别归类已经满足各项法定构成条件的行为，任一项成立即禁止。 -/
def prohibitedTerraceConduct (inside : Bool)
    (unauthorizedProtectionZoneWork unauthorizedControlZoneConstruction
      unauthorizedRemoval evidentChangeByUnauthorizedRepair unauthorizedGroundbreaking
      constructionWithoutArchaeology unauthorizedOnSiteReconstruction
      unauthorizedHeritageWork waterFacilityInterference hazardousWaterZoneWork
      cultivationLandDamage improperDomesticWaste otherProhibitedByLaw : Bool) : Bool :=
  inside && (unauthorizedProtectionZoneWork || unauthorizedControlZoneConstruction ||
    unauthorizedRemoval || evidentChangeByUnauthorizedRepair || unauthorizedGroundbreaking ||
    constructionWithoutArchaeology || unauthorizedOnSiteReconstruction ||
    unauthorizedHeritageWork || waterFacilityInterference || hazardousWaterZoneWork ||
    cultivationLandDamage || improperDomesticWaste || otherProhibitedByLaw)

theorem otherStatutoryProhibition :
    prohibitedTerraceConduct true false false false false false false false false false false false false true = true := by decide

example : prohibitedTerraceConduct true false false false false false false false false false false false true false = true := by decide
example : prohibitedTerraceConduct false false false false false false false false false false false false true false = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市汉阴凤堰梯田保护与利用条例»
