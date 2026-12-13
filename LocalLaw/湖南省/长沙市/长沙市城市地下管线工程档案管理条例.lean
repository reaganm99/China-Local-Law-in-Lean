import Std

/- 《长沙市城市地下管线工程档案管理条例》
长沙市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612821b28b6380
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市地下管线工程档案管理条例»

/- 原文
第二十七条　军事、人防地下管线工程档案按照国家有关法律法规管理。
-/

/- 军事人防档案的规范适用。军事或人防地下管线工程档案依国家有关法律法规管理 -/
def nationalUndergroundArchiveRules (undergroundPipelineProjectArchive militaryProject civilDefenseProject : Bool) : Bool :=
  undergroundPipelineProjectArchive && (militaryProject || civilDefenseProject)

theorem nationalUndergroundArchiveRulesBoundary :
    nationalUndergroundArchiveRules true true true = true ∧ nationalUndergroundArchiveRules false true true = false := by decide

example : nationalUndergroundArchiveRules true true true = true := by decide
example : nationalUndergroundArchiveRules false true true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市地下管线工程档案管理条例»
