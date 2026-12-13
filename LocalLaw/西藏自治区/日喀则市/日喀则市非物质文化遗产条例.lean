import Std

/- 《日喀则市非物质文化遗产条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2020-11-30，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市非物质文化遗产条例»

/- 原文
第四条　本市非物质文化遗产保护、保存和管理工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、分级负责、规范认定、社会参与的原则。
-/

/- 非物质文化遗产保护、保存和管理的工作原则。按本条判断工作安排是否兼顾政府主导、分级负责、规范认定和社会参与。 -/
def satisfiesHeritageWorkPrinciples
    (governmentLed tieredResponsibility standardizedRecognition publicParticipation : Prop) :
    Prop :=
  governmentLed ∧ tieredResponsibility ∧ standardizedRecognition ∧ publicParticipation

theorem work_principles_require_public_participation (g t r p : Prop)
    (compliant : satisfiesHeritageWorkPrinciples g t r p) : p :=
  compliant.2.2.2

example : satisfiesHeritageWorkPrinciples True True True True := by
  unfold satisfiesHeritageWorkPrinciples
  decide

example : ¬ satisfiesHeritageWorkPrinciples True True True False := by
  unfold satisfiesHeritageWorkPrinciples
  decide

/- 原文
第三十七条　本条例用语含义：
本条例所称非物质文化遗产的传统工艺，是指具有历史传承和民族或地域特色、与日常生活联系紧密、主要使用手工劳动的制作工艺及相关产品，是创造性的手工劳动和因材施艺的个性化制作，具有工业化生产不能替代的特性，包括传统技艺、传统美术、医药炮制及民俗类中包含的传统服饰制作技艺等项目。
-/

/- 非物质文化遗产传统工艺的共同特征。归纳传统工艺认定中的历史传承、民族或地域特色、日常生活联系、手工劳动和工业生产不可替代性。 -/
def hasTraditionalCraftCharacteristics
    (historicallyTransmitted ethnic regional dailyLife mainlyHandmade
      creativeAndMaterialSpecific irreplaceableByIndustry : Prop) : Prop :=
  historicallyTransmitted ∧ (ethnic ∨ regional) ∧ dailyLife ∧ mainlyHandmade ∧
    creativeAndMaterialSpecific ∧ irreplaceableByIndustry

theorem regional_character_satisfies_character_requirement (h e r d m c i : Prop)
    (history : h) (region : r) (daily : d) (manual : m) (creative : c)
    (irreplaceable : i) : hasTraditionalCraftCharacteristics h e r d m c i :=
  ⟨history, Or.inr region, daily, manual, creative, irreplaceable⟩

example : hasTraditionalCraftCharacteristics True False True True True True True := by
  unfold hasTraditionalCraftCharacteristics
  decide

example : ¬ hasTraditionalCraftCharacteristics True False False True True True True := by
  unfold hasTraditionalCraftCharacteristics
  decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市非物质文化遗产条例»
