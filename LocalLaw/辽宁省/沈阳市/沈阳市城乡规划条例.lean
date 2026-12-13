import Std

/- 《沈阳市城乡规划条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2011-06-10，施行日 2011-08-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城乡规划条例»

/- 原文
第一条　根据《中华人民共和国城乡规划法》和《辽宁省实施〈中华人民共和国城乡规划法〉办法》，结合本市实际，制定本条例。
-/

/- 条例制定依据。列举中华人民共和国城乡规划法与辽宁省实施〈中华人民共和国城乡规划法〉办法，并结合本市实际。 -/
def planningBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : planningBasisCovered true true false = false := rfl

example : planningBasisCovered true true true = true := rfl
example : planningBasisCovered true false true = false := rfl

/- 原文
第十六条　山体、湖泊、湿地、景观河道等周边，应当预留绿化带、公共通道，控制视线通廊、水源保护区；周边建设项目的建筑高度、建筑体量应当予以控制，其建筑风格、建筑色彩应当与周边环境相协调。
-/

/- 自然景观周边的建设项目控制。周边建设项目应控制建筑高度和体量，并使建筑风格及色彩协调。 -/
def surroundingsCompliant (heightControlled bulkControlled styleMatches colorMatches : Bool) :
    Bool :=
  heightControlled && bulkControlled && styleMatches && colorMatches

theorem colorCoordinationRequired (height bulk style : Bool) :
    surroundingsCompliant height bulk style false = false := by
  cases height <;> cases bulk <;> cases style <;> rfl

example : surroundingsCompliant true true true true = true := rfl
example : surroundingsCompliant true false true true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城乡规划条例»
