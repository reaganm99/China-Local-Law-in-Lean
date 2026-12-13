import Std

/- 《钦州市绩效管理条例》
钦州市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市绩效管理条例»

/- 原文
第三条　绩效管理坚持党的领导，遵循聚焦发展、科学规范，多方参与、公开公正，注重实绩、奖惩并举，持续改进、提能增效的原则。
-/

/- 绩效管理的参与与公开公正原则。以多方参与、公开、公正作为该组原则的检查项。 -/
def participationStandards (multiParty transparent fair : Bool) : Bool :=
  multiParty && transparent && fair

theorem participationTransparencyFairness (fair : Bool) :
    participationStandards true true fair = fair := by rfl

example : participationStandards true true true = true := by decide
example : participationStandards true true false = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市绩效管理条例»
