import Std

/- 《咸阳市促进科技成果转化条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2024-06-17，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市促进科技成果转化条例»

/- 原文
第二十一条　鼓励和支持省级及以上重点实验室、技术创新中心、工程实验室、产业创新中心、制造业创新中心等创新平台在本市设立分支机构，开展科技成果转化。
-/

/- 省级及以上创新平台的在市分支机构。建模本条鼓励、支持设立分支机构开展科技成果转化的适用条件。 -/
def branchSupport (qualifiedPlatform localBranch transformation : Bool) : Bool :=
  qualifiedPlatform && localBranch && transformation

theorem branchSupportRequiresLocalTransformation (qualifiedPlatform transformation : Bool) :
    branchSupport qualifiedPlatform false transformation = false := by
  cases qualifiedPlatform <;> rfl

example : branchSupport true true true = true := rfl
example : branchSupport false true true = false := rfl

/- 原文
第五十三条　本条例关于中医农业的含义，是指应用中医药技术成果改造提升传统农业，实现生态化、绿色化发展形成的新兴产业，主要包括提升动物健康水平、替代化肥与化学农药、改良与修复土壤等的中医药研发、生产与服务等业态。
-/

/- 中医农业的产业定义。采用成果应用、传统农业改造和生态化绿色化发展的定义要素。 -/
def isTraditionalMedicineAgriculture
    (appliesTechnicalResults transformsTraditionalAgriculture greenDevelopment : Bool) : Bool :=
  appliesTechnicalResults && transformsTraditionalAgriculture && greenDevelopment

theorem industryDefinitionRequiresGreenDevelopment (applies transforms : Bool) :
    isTraditionalMedicineAgriculture applies transforms false = false := by
  cases applies <;> cases transforms <;> rfl

example : isTraditionalMedicineAgriculture true true true = true := rfl
example : isTraditionalMedicineAgriculture false true true = false := rfl

end LocalLaw.«陕西省».«咸阳市».«咸阳市促进科技成果转化条例»
