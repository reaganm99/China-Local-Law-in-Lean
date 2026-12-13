import Std

/- 《海口市湿地保护若干规定》
海口市人民代表大会常务委员会 · 索引公布日 2018-10-10，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
-/

namespace LocalLaw.«海南省».«海口市».«海口市湿地保护若干规定»

/- 原文
第一条　为了加强湿地保护，维护和改善湿地生态功能和生物多样性，促进湿地资源的可持续利用，推进生态文明建设，根据《中华人民共和国环境保护法》《海南省湿地保护条例》等有关法律、法规，结合本市实际，制定本规定。
-/

/- 所列行政规则。结合地方情况并依据有关法规制定规定，以保护湿地、维护和改善生态功能及生物多样性、促进可持续利用和生态文明建设 -/
def wetlandProtectionBasisAndPurposes (legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization : Bool) : Bool := legalBasis && localCircumstances && protection && ecologicalFunction && biodiversity && sustainability && ecologicalCivilization

theorem wetlandProtectionBasisAndPurposesDecision (legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization : Bool) :
    wetlandProtectionBasisAndPurposes legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization = (legalBasis && localCircumstances && protection && ecologicalFunction && biodiversity && sustainability && ecologicalCivilization) := rfl

example : wetlandProtectionBasisAndPurposes true true true true true true true = true := by decide
example : wetlandProtectionBasisAndPurposes true true true true true false true = false := by decide

/- 原文
第十二条　自然景观优美、生物种群丰富、人文景观集中，具有科普宣传教育意义的一般湿地，可以建立市级湿地公园。
禁止单位和个人擅自命名、挂牌市级湿地公园。
-/

/- 所列行政规则。一般湿地满足自然景观、生物种群、人文景观及科普意义条件时可建立市级湿地公园 -/
def eligibleMunicipalWetlandPark (generalWetland scenic richSpecies concentratedCulturalLandscapes educational : Bool) : Bool := generalWetland && scenic && richSpecies && concentratedCulturalLandscapes && educational

theorem eligibleMunicipalWetlandParkDecision (generalWetland scenic richSpecies concentratedCulturalLandscapes educational : Bool) :
    eligibleMunicipalWetlandPark generalWetland scenic richSpecies concentratedCulturalLandscapes educational = (generalWetland && scenic && richSpecies && concentratedCulturalLandscapes && educational) := rfl

example : eligibleMunicipalWetlandPark true true true true true = true := by decide
example : eligibleMunicipalWetlandPark true true true false true = false := by decide

end LocalLaw.«海南省».«海口市».«海口市湿地保护若干规定»
