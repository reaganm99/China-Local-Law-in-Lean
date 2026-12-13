import Std

/- 《巴彦淖尔市集中式饮用水水源保护条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市集中式饮用水水源保护条例»

/- 原文
第八条　饮用水水源的确定，应当避开污染或者可能污染水体的建设项目和工程设施，与水功能区划、水环境功能区划、饮用水水源保护区划定及管理相衔接，符合国家和自治区有关标准。
-/

/- 饮用水水源的确定。避开污染及可能污染水体的项目和设施，衔接各项区划与管理，符合国家和自治区标准 -/
def sourceSelection (avoidsPollution waterFunction environmentalFunction
    protectionDelineation protectionManagement national regional : Bool) : Bool :=
  avoidsPollution && waterFunction && environmentalFunction &&
    protectionDelineation && protectionManagement && national && regional

theorem bothStandardsRequired (avoid wf ef delineation management national regional : Bool)
    (h : sourceSelection avoid wf ef delineation management national regional = true) :
    national = true ∧ regional = true := by
  cases national <;> cases regional <;> simp_all [sourceSelection]

example : sourceSelection true true true true true true true = true := rfl
example : sourceSelection true true false true true true true = false := rfl

/- 原文
第十七条　饮用水水源保护区内禁止使用农药。
饮用水水源流域范围内的农业生产者应当采用测土配方施肥、病虫害绿色防控等新技术，严格控制并安全、合理使用化肥、农药，降低农业面源污染。
-/

/- 保护区用药与流域农业生产。保护区禁止使用农药，流域农业生产者须采用新技术并严格控制、安全合理使用化肥农药 -/
def agriculturalCompliance (inProtectionZone inWatershed usesPesticide
    newTech strictControl safeUse reasonableUse : Bool) : Bool :=
  !(inProtectionZone && usesPesticide) &&
    (!inWatershed || (newTech && strictControl && safeUse && reasonableUse))

theorem watershedPracticesDoNotLiftBan (inWatershed : Bool) :
    agriculturalCompliance true inWatershed true true true true true = false := rfl

example : agriculturalCompliance false true true true true true true = true := rfl
example : agriculturalCompliance false true true false true true true = false := rfl

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市集中式饮用水水源保护条例»
