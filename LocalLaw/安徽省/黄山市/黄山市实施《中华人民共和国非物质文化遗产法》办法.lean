import Std

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
黄山市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市实施《中华人民共和国非物质文化遗产法》办法»

/- 原文
第一条　根据《中华人民共和国非物质文化遗产法》，结合本市实际，制定本办法。
-/

/- 制定依据。实施办法依据非物质文化遗产法，结合本市实际。 -/
def heritageBasesCheck (heritageLaw localConditions : Bool) : Bool := heritageLaw && localConditions

theorem heritageBases : heritageBasesCheck true true = true := rfl

example : heritageBasesCheck true true = true := rfl
example : heritageBasesCheck true false = false := rfl

/- 原文
第二条　非物质文化遗产保护应当以社会主义核心价值观为引领，坚持党委领导、政府负责、部门协同、社会参与的工作格局，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针。
-/

/- 保护工作格局。以社会主义核心价值观为引领，工作格局包含党委领导、政府负责、部门协同、社会参与。 -/
def heritageGovernanceCheck (values party government departments publicParticipation : Bool) : Bool := values && party && government && departments && publicParticipation

theorem heritageGovernance : heritageGovernanceCheck true true true true true = true := rfl

example : heritageGovernanceCheck true true true true true = true := rfl
example : heritageGovernanceCheck true true true false true = false := rfl

end LocalLaw.«安徽省».«黄山市».«黄山市实施《中华人民共和国非物质文化遗产法》办法»
