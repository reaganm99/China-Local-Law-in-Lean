import Std

/- 《连云港市文明行为促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2022-08-05，施行日 2022-08-05
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市文明行为促进条例»

/- 原文
第九条　公民应当遵守公共环境文明行为规范：
（一）在图书馆、博物馆、影剧院、机场等公共场所保持衣着整洁，礼貌用语，轻声接打电话，不大声喧哗；
（二）不随地吐痰、便溺，不在公共场所乱扔烟蒂、纸屑、包装袋等杂物，不从建筑物、车辆内向外抛掷废弃物，不损坏公共设施；
（三）不在禁止吸烟的场所和区域内吸烟。
-/

/- 公共环境文明行为中的公共场所礼仪及禁烟。在公共场所保持衣着整洁、礼貌用语、轻声接打电话且不大声喧哗，在禁烟场所或区域不吸烟。 -/
def publicEnvironmentEtiquette
    (publicPlace neat polite quietCalls loudNoise smokingProhibited smoking : Bool) : Bool :=
  !(smokingProhibited && smoking) && (!publicPlace || (neat && polite && quietCalls && !loudNoise))

theorem smokingInProhibitedAreaFails (publicPlace neat polite quietCalls loudNoise : Bool) :
    publicEnvironmentEtiquette publicPlace neat polite quietCalls loudNoise true true = false := rfl

example : publicEnvironmentEtiquette true true true true false true false = true := rfl
example : publicEnvironmentEtiquette true true true true true false false = false := rfl

/- 原文
第十条　公民应当遵守公共秩序文明行为规范：
（一）等候服务时自觉排队，使用电梯时先下后上，上下楼梯时靠右侧行走；
（二）进行营销宣传、装修作业、婚丧祝寿、广场舞、健身操、露天表演等活动时产生的噪音不得影响他人的生活、学习和工作；
（三）文明上网，不编造、发布、转发含有虚假、低级媚俗内容的信息；
（四）文明祭扫，绿色殡葬，不在城市建成区、林区、景区焚烧或者抛撒丧葬祭奠物品。
-/

/- 公共秩序文明行为中的噪声及祭扫。相关活动产生的噪声不得影响他人的生活、学习或工作，城市建成区、林区和景区不得焚烧或抛撒丧葬祭奠物品。 -/
def publicOrderNoiseAndMemorial
    (coveredActivity affectsLife affectsStudy affectsWork restrictedArea burning scattering : Bool) : Bool :=
  !(restrictedArea && (burning || scattering)) &&
    !(coveredActivity && (affectsLife || affectsStudy || affectsWork))

theorem burningFuneralItemsInRestrictedAreaFails
    (coveredActivity affectsLife affectsStudy affectsWork scattering : Bool) :
    publicOrderNoiseAndMemorial coveredActivity affectsLife affectsStudy affectsWork true true scattering = false := rfl

example : publicOrderNoiseAndMemorial true false false false true false false = true := rfl
example : publicOrderNoiseAndMemorial true false true false false false false = false := rfl

end LocalLaw.«江苏省».«连云港市».«连云港市文明行为促进条例»


/- 《连云港市文明行为促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2022-08-05，施行日 2022-08-05
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市文明行为促进条例».Extra13

/- 原文
第十三条　公民应当遵守乡村文明行为规范：
（一）自觉保护古村落、古民居和乡村自然风貌，不破坏乡村道路和河网水系；
自觉保持湖泊、水库、河道、涧沟等水体干净整洁，不违规洗涤、游泳、养殖和捕捞，不违规占用海堤、河岸、道路以及其他公共空间种植养殖、打谷晒粮、储存货物、堆放杂物、乱搭乱建；
（三）自觉参加乡村环境整治义务劳动，保持房前屋后卫生、整洁，及时清理畜禽粪便，在规定地点投放垃圾；
（四）倡导文明乡风，不参加非法宗教和赌博活动，举办婚礼、生日宴会和建造房屋等不盲目攀比、大操大办；
（五）文明节俭举办葬礼，不违反规定占用耕地、林地建造坟墓。
-/

/- 乡村文明行为规范。以各类合规事实表示村落风貌保护、水域及公共空间使用、环境卫生、文明乡风和文明节俭办丧。 -/
structure RuralConduct where
  protectsRuralHeritageAndLandscape : Bool
  preservesRoadsAndWaterNetworks : Bool
  keepsWaterBodiesClean : Bool
  lawfulWaterAndPublicSpaceUse : Bool
  participatesInCleanUp : Bool
  maintainsHomeSurroundings : Bool
  promptlyClearsAnimalWaste : Bool
  usesDesignatedWasteSites : Bool
  avoidsIllegalActivities : Bool
  avoidsExtravagantEventsAndConstruction : Bool
  modestFuneral : Bool
  lawfulGraveOccupancy : Bool

def ruralConductCompliant (conduct : RuralConduct) : Bool :=
  conduct.protectsRuralHeritageAndLandscape && conduct.preservesRoadsAndWaterNetworks &&
    conduct.keepsWaterBodiesClean && conduct.lawfulWaterAndPublicSpaceUse &&
    conduct.participatesInCleanUp && conduct.maintainsHomeSurroundings &&
    conduct.promptlyClearsAnimalWaste && conduct.usesDesignatedWasteSites &&
    conduct.avoidsIllegalActivities && conduct.avoidsExtravagantEventsAndConstruction &&
    conduct.modestFuneral && conduct.lawfulGraveOccupancy

theorem unlawfulGraveOccupancyDefeatsCompliance {conduct : RuralConduct}
    (h : conduct.lawfulGraveOccupancy = false) : ruralConductCompliant conduct = false := by
  simp [ruralConductCompliant, h]
example : ruralConductCompliant ⟨true,true,true,true,true,true,true,true,true,true,true,true⟩ = true := by decide
example : ruralConductCompliant ⟨true,true,true,true,true,true,true,true,true,true,true,false⟩ = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市文明行为促进条例».Extra13
