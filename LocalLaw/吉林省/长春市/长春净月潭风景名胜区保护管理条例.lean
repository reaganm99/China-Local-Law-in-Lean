import Std

/- 《长春净月潭风景名胜区保护管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2023-12-05
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
-/

namespace LocalLaw.«吉林省».«长春市».«长春净月潭风景名胜区保护管理条例»

/- 原文
第四条　净月潭风景区具体范围为：北起石碑岭—净月潭大坝，南至南大顶子—马家岭，西起甘大山—邰家屯水库—长清公路，东至石碑岭—前罗全背—净月高新技术产业开发区与双阳区边界，面积为96.38平方公里。
-/

/- 景区四至及面积。按原文列明东南西北界线的地标顺序，以公顷表示面积。 -/
inductive ScenicBoundary where
  | north | south | east | west

def article4Landmarks : ScenicBoundary → List String
  | .north => ["石碑岭", "净月潭大坝"]
  | .south => ["南大顶子", "马家岭"]
  | .west => ["甘大山", "邰家屯水库", "长清公路"]
  | .east => ["石碑岭", "前罗全背", "净月高新技术产业开发区与双阳区边界"]

def article4AreaHectares : Nat := 9638

theorem article4_northBoundaryLandmarks :
    article4Landmarks .north = ["石碑岭", "净月潭大坝"] := rfl

example : (article4Landmarks .east).length = 3 := by decide
example : article4Landmarks .west ≠ article4Landmarks .south := by decide
example : article4AreaHectares = 9638 := rfl

end LocalLaw.«吉林省».«长春市».«长春净月潭风景名胜区保护管理条例»
