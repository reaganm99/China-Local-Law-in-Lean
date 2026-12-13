import Std

/- 《徐州市淮海战役红色资源保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例»

/- 原文
第三十一条　具备开放条件的淮海战役不可移动红色物质资源，应当按照有关规定，免费或者优惠向社会公众开放，提供陈列展览、展示体验等服务，并运用互联网、大数据等信息技术，推动展览展示方式融合创新。
-/

/- 不可移动红色物质资源的开放服务。具备开放条件的资源应依法向公众免费或者优惠开放，提供陈列展览、展示体验等服务，并运用信息技术推动展览展示方式融合创新。 -/
def accessDuty (ready publicAccess freeAccess discounted services digitalInnovation : Bool) : Bool :=
  !ready || (publicAccess && (freeAccess || discounted) && services && digitalInnovation)

theorem public_access_requires_services (freeAccess discounted : Bool) :
    accessDuty true true freeAccess discounted false true = false := by
  cases freeAccess <;> cases discounted <;> decide

example : accessDuty true true false true true true = true := by decide
example : accessDuty true true true false true false = false := by decide
example : accessDuty false false false false false false = true := by decide

/- 原文
第三十三条　淮海战役红色资源展览展示应当以史实为基础，坚持政治性、思想性、艺术性相统一。展览展示内容和解说词应当确保准确、完整、权威，并按照有关规定履行报批或者备案手续。
-/

/- 红色资源的展览展示。展览展示应以史实为基础，坚持政治性、思想性、艺术性相统一。内容和解说词应准确、完整、权威，并按适用规定履行报批或备案手续。 -/
inductive ExhibitionProcedure where
  | approval
  | filing

def exhibitionCompliant (historicalBasis unified accurate complete authoritative : Bool)
    (required : ExhibitionProcedure) (approved filed : Bool) : Bool :=
  historicalBasis && unified && accurate && complete && authoritative &&
    (match required with
    | .approval => approved
    | .filing => filed)

theorem exhibition_requires_applicable_procedure (required : ExhibitionProcedure) :
    exhibitionCompliant true true true true true required false false = false := by
  cases required <;> decide

example : exhibitionCompliant true true true true true .filing false true = true := by decide
example : exhibitionCompliant true true true true true .approval false true = false := by decide
example : exhibitionCompliant true true false true true .approval true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例»


/- 《徐州市淮海战役红色资源保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例».Extra2

/- 原文
第二条　淮海战役是解放战争进入重大转折阶段，人民解放军华东野战军、中原野战军以及部分地方武装，在中共中央和中央军委的领导统率下，于一九四八年十一月六日至一九四九年一月十日，在以徐州为中心，东起海州、西止商丘、北至临城、南达淮河的地区与国民党军队进行的一场战略决战，基本解放了长江以北广大地区，为中国人民解放军打过长江去、解放全中国奠定了胜利的基础。
本市宣传和弘扬淮海战役革命精神，将淮海战役革命精神作为社会主义精神文明建设的重要内容，树立崇尚英雄、缅怀先烈的良好风尚，发挥淮海战役红色资源固本培元、凝心聚力、铸魂育人、推动发展的社会功能。
-/

/- 革命精神宣传弘扬及红色资源的社会功能。本市宣传弘扬革命精神并纳入精神文明建设，培育崇尚英雄和缅怀先烈的风尚，发挥红色资源的社会功能 -/
structure CivicPromotion where
  promotesSpirit : Bool
  includesInCivicDevelopment : Bool
  honorsHeroes : Bool
  commemoratesMartyrs : Bool
  developsSocialFunctions : Bool

def civicPromotionComplete (action : CivicPromotion) : Bool :=
  action.promotesSpirit && action.includesInCivicDevelopment &&
    action.honorsHeroes && action.commemoratesMartyrs && action.developsSocialFunctions

theorem civilizationInclusionRequired
    (promotes honors commemorates functions : Bool) :
    civicPromotionComplete ⟨promotes, false, honors, commemorates, functions⟩ = false := by
  cases promotes <;> rfl

example : civicPromotionComplete ⟨true, true, true, true, true⟩ = true := by decide
example : civicPromotionComplete ⟨true, true, true, false, true⟩ = false := by decide

/- 原文
第二十九条　本市将淮海战役红色资源传承弘扬融入旅游节、书香徐州等文化活动，利用机场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地。
-/

/- 文化活动及公共空间中的传承弘扬。本市将红色资源传承弘扬融入文化活动并利用公共空间拓展宣传阵地 -/
def outreachMeasuresImplemented (integratedIntoCulturalEvents publicSpacesUsedToExpandOutreach : Bool) :
    Bool :=
  integratedIntoCulturalEvents && publicSpacesUsedToExpandOutreach

theorem publicSpaceMeasuresRequired (integrated : Bool) :
    outreachMeasuresImplemented integrated false = false := by
  cases integrated <;> rfl

example : outreachMeasuresImplemented true true = true := by decide
example : outreachMeasuresImplemented false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市淮海战役红色资源保护条例».Extra2
