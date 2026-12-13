import Std

/- 《茂名市烟花爆竹安全管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，保护和改善环境，根据《中华人民共和国生态环境法典》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在加强管理，维护公共安全与人身、财产安全，并保护和改善环境。 -/
def safetyRegulationAims (manage publicSafety personalSafety propertySafety protect improve : Bool) : Bool :=
  manage && publicSafety && personalSafety && propertySafety && protect && improve

theorem environmental_improvement_part_of_aims (manage publicSafety personal property protect : Bool) :
    safetyRegulationAims manage publicSafety personal property protect false = false := by
  simp [safetyRegulationAims]

example : safetyRegulationAims true true true true true true = true := by decide
example : safetyRegulationAims true true false true true true = false := by decide

/- 原文
第五条　国家机关、社会团体、企事业单位和其他组织应当做好本单位烟花爆竹安全管理工作，对违反烟花爆竹安全管理的行为及时劝阻、制止。
居民委员会、村民委员会等单位，应当协助做好本区域内烟花爆竹安全管理工作，加强宣传和教育。
-/

/- 第二款。居民委员会、村民委员会等单位应协助本区域安全管理并加强宣传和教育。 -/
def committeeDuties (assists publicizes educates : Bool) : Bool :=
  assists && publicizes && educates

theorem publicity_requires_education_as_well (assists : Bool) :
    committeeDuties assists true false = false := by
  simp [committeeDuties]

example : committeeDuties true true true = true := by decide
example : committeeDuties false true true = false := by decide

/- 原文
第十九条　市、区（县级市）人民政府可以根据实际情况划定禁止燃放烟花爆竹的区域，并可以根据本行政区域的实际情况予以调整。划定和调整禁止燃放区域应当向社会公布。
-/

/- 第二句。划定和调整禁止燃放区域均应向社会公布。 -/
def publicationCompliance (designates adjusts published : Bool) : Bool :=
  !(designates || adjusts) || published

theorem adjustment_alone_requires_publication (published : Bool) :
    publicationCompliance false true published = published := by
  simp [publicationCompliance]

example : publicationCompliance true false true = true := by decide
example : publicationCompliance true false false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例»
