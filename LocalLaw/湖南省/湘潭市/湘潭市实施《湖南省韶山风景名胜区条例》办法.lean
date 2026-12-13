import Std

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
湘潭市人民代表大会常务委员会 · 索引公布日 2021-11-01，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市实施《湖南省韶山风景名胜区条例》办法»

/- 原文
第一条　根据《湖南省韶山风景名胜区条例》的相关规定，结合韶山风景名胜区的实际，制定本办法。
-/

/- 制定依据。制定办法以省条例相关规定为依据，并结合景区实际。 -/
def hasStatedBases (provincialRules localConditions : Bool) : Bool :=
  provincialRules && localConditions

theorem statedBasesSuffice : hasStatedBases true true = true := by decide

example : hasStatedBases true false = false := by decide
example : hasStatedBases false true = false := by decide

/- 原文
第十八条　韶山风景名胜区管理机构在韶山风景名胜区实行自然资源、市场监管、生态环境、文化旅游、交通运输、农业、林业、殡葬等领域的综合行政执法，行使相对集中行政处罚权。
-/

/- 综合行政执法。管理机构在景区内对自然资源等列举领域实行综合行政执法。 -/
inductive ListedField
  | naturalResources | market | ecology | tourism | transport | agriculture | forestry | funerals

def coveredEnforcement (insideScenicArea : Bool) (field : Option ListedField) : Bool :=
  insideScenicArea && field.isSome

theorem naturalResourcesInArea : coveredEnforcement true (some .naturalResources) = true := by decide

example : coveredEnforcement false (some .tourism) = false := by decide
example : coveredEnforcement true none = false := by decide
example : coveredEnforcement true (some .forestry) = true := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市实施《湖南省韶山风景名胜区条例》办法»
