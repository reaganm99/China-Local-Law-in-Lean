import Std

/- 《枣庄市石榴产业发展促进条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市石榴产业发展促进条例»

/- 原文
第九条　鼓励按照鲜食、加工、观赏等方向开展多样化特色化育种，满足不同产业配套需求。
鼓励应用新技术培育早熟、抗寒、软籽、耐储、抗病虫害、裂果率低的优质品种，提升石榴产量和品质。
-/

/- 首款列举的育种方向。鲜食、加工、观赏均属明确鼓励的方向。 -/
def isNamedBreedingPurpose (freshMarket processing ornamental : Bool) : Bool :=
  freshMarket || processing || ornamental

theorem isNamedBreedingPurposeInSpecifiedCase : isNamedBreedingPurpose false false true = true := by decide

example : isNamedBreedingPurpose false false true = true := by decide
example : isNamedBreedingPurpose false false false = false := by decide

/- 原文
第十一条　升级石榴种植管理模式，推行标准化种植，推动石榴精品种植示范园建设，提升绿色生产能力，促进石榴种植规模化、标准化、精品化。
-/

/- 种植管理提升举措。标准化种植与精品种植示范园建设是明确推进的举措。 -/
def isNamedCultivationInitiative (standardizedCultivation premiumDemonstrationGarden : Bool) : Bool :=
  standardizedCultivation || premiumDemonstrationGarden

theorem isNamedCultivationInitiativeInSpecifiedCase : isNamedCultivationInitiative false true = true := by decide

example : isNamedCultivationInitiative false true = true := by decide
example : isNamedCultivationInitiative false false = false := by decide

/- 原文
第二十六条　石榴生产经营主体在生产经营过程中应当科学合理使用农药、肥料等农业投入品，不得使用国家禁止使用的农业投入品以及其他有毒有害物质，不得超范围、超剂量使用农业投入品危及石榴质量安全。
支持推广测土配方施肥、增施有机肥、病虫害绿色防控等技术，防止影响石榴品质和污染环境。
-/

/- 农业投入品禁用规定。生产经营中禁用国家禁用农业投入品及其他有毒有害物质。 -/
def triggersInputProhibition (prohibitedInput otherToxicMaterial : Bool) : Bool :=
  prohibitedInput || otherToxicMaterial

theorem triggersInputProhibitionInSpecifiedCase : triggersInputProhibition true false = true := by decide

example : triggersInputProhibition true false = true := by decide
example : triggersInputProhibition false false = false := by decide

/- 原文
第三十八条　挖掘“峄城石榴种植系统”作为中国重要农业文化遗产的经济、社会、文化、生态、科技价值，加强系统性保护和活态传承，促进农文旅融合发展。
-/

/- 峄城石榴种植系统的遗产保护。本条将系统性保护与活态传承并列为加强事项。 -/
def coversHeritageSafeguards (systematicProtection livingTransmission : Bool) : Bool :=
  systematicProtection && livingTransmission

theorem coversHeritageSafeguardsInSpecifiedCase : coversHeritageSafeguards true true = true := by decide

example : coversHeritageSafeguards true true = true := by decide
example : coversHeritageSafeguards true false = false := by decide

/- 原文
第五十七条　违反本条例规定，石榴生产经营主体在生产经营过程中使用国家禁止使用的农业投入品以及其他有毒有害物质的，依照《中华人民共和国农产品质量安全法》的有关规定处罚。
-/

/- 违法用料处罚转介。石榴生产经营主体在生产经营中使用禁用投入品或其他有毒有害物质，依照农产品质量安全法有关规定处罚。 -/
def refersToAgriculturalQualitySafetyLaw (operator inProductionOrOperation prohibitedInput otherToxicMaterial : Bool) : Bool :=
  operator && inProductionOrOperation && (prohibitedInput || otherToxicMaterial)

theorem refersToAgriculturalQualitySafetyLawInSpecifiedCase : refersToAgriculturalQualitySafetyLaw true true true false = true := by decide

example : refersToAgriculturalQualitySafetyLaw true true true false = true := by decide
example : refersToAgriculturalQualitySafetyLaw true false true false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市石榴产业发展促进条例»
