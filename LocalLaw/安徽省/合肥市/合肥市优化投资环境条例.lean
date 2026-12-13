import Std

/- 《合肥市优化投资环境条例》
合肥市人民代表大会常务委员会 · 施行日 2013-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市优化投资环境条例»

/- 原文
第三条　本条例所称优化投资环境，是指市、县（市）区人民政府通过制定和实施有关政策、措施，引导、鼓励和支持投资者投资创业；行政机关依法行政，提高效能，为投资者和企业提供公开透明、公正廉洁、便捷高效的服务，维护统一开放、公平竞争、诚实守信的投资环境。
-/

/- 优化投资环境的构成。市县区政府制定实施政策措施并引导鼓励支持投资创业，行政机关依法行政，提高效能，提供规定服务并维护规定的投资环境 -/
def investmentEnvironment (adopted implemented guided encouraged supported lawful efficient
    openTransparent impartialClean convenientEfficient unifiedOpen fairCompetition trustworthy : Bool) : Bool :=
  adopted && implemented && guided && encouraged && supported && lawful && efficient &&
    openTransparent && impartialClean && convenientEfficient && unifiedOpen && fairCompetition && trustworthy

theorem implementationRequired (a b c d e f g h i j k l : Bool) :
    investmentEnvironment a false b c d e f g h i j k l = false := by
  simp [investmentEnvironment]

example : investmentEnvironment true true true true true true true true true true true true true = true := rfl
example : investmentEnvironment true false true true true true true true true true true true true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市优化投资环境条例»
