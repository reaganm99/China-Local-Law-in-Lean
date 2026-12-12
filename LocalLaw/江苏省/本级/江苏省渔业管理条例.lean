import Std

/- 《江苏省渔业管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省渔业管理条例»

/- 原文
第六条　本省沿海“机动渔船底拖网禁渔区线”内侧海域、长江水域和太湖、滆湖、骆马湖、高邮湖、邵伯湖、宝应湖、洪泽湖等湖泊的渔业，由省人民政府渔业渔政主管部门及其所属的渔政渔港监督管理机构监督管理。
其他跨行政区域或者行政区域不明确的水域、滩涂渔业，可以由有关县级以上地方人民政府协商制定管理办法，明确监督管理机构，或者由共同上一级人民政府的渔业渔政主管部门及其所属的渔政渔港监督管理机构监督管理。
-/

/- 第六条第二款。其他跨行政区域或者行政区域不明确的水域、滩涂渔业适用该款的监督管理安排。 -/
def fallsUnderSecondParagraph (listed crosses unclear : Bool) : Bool :=
  !listed && (crosses || unclear)

theorem secondParagraphExcluded (listed crosses unclear : Bool) :
    fallsUnderSecondParagraph listed crosses unclear = false ↔
      listed = true ∨ (crosses = false ∧ unclear = false) := by
  cases listed <;> cases crosses <;> cases unclear <;> decide

example : fallsUnderSecondParagraph false false true = true := by decide
example : fallsUnderSecondParagraph true true false = false := by decide

/- 原文
第二十七条　从事渔业活动的受益单位和个人，均应当依法缴纳渔业资源增殖保护费。其征收和使用办法按照国家有关规定执行。
因水工建设、疏航、勘探、兴建锚地、爆破、排污、倾废等行为对渔业资源造成损失的，应当予以赔偿；对渔业水域生态环境造成损害的，应当采取补救措施，并依法予以补偿，对依法从事渔业生产的单位或者个人造成损失的，应当承担赔偿责任。
-/

/- 第二十七条第二款。对渔业水域生态环境造成损害的，应当采取补救措施并依法予以补偿。对依法从事渔业生产的单位或者个人造成损失的，应当承担赔偿责任。 -/
def ecologicalResponse (ecologicalDamage : Bool) : Bool × Bool :=
  (ecologicalDamage, ecologicalDamage)

def producerCompensation (lawfulProduction producerLoss : Bool) : Bool :=
  lawfulProduction && producerLoss

theorem ecologicalAndProducerObligations (damage lawful loss : Bool) :
    (ecologicalResponse damage = (true, true) ∧ producerCompensation lawful loss = true) ↔
      (damage = true ∧ lawful = true ∧ loss = true) := by
  cases damage <;> cases lawful <;> cases loss <;> decide

example : ecologicalResponse true = (true, true) ∧
    producerCompensation true true = true := by decide
example : producerCompensation false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省渔业管理条例»
