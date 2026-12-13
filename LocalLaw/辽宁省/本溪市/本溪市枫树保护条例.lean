import Std

/- 《本溪市枫树保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市枫树保护条例»

/- 原文
第四条　枫树保护应遵循生态优先、绿色发展，统筹规划、分区管理，强化保护、永续利用，政府主导、属地管理的原则。
-/

/- 保护原则。以分区管理、属地管理等为保护原则，此处检验两项管理要求。 -/
def managementPrinciples (zoned territorial : Bool) : Bool :=
  zoned && territorial
theorem territorialManagementRequired (z : Bool) : managementPrinciples z false = false := by
  simp [managementPrinciples]
example : managementPrinciples true true = true := by decide
example : managementPrinciples true false = false := by decide

/- 原文
第九条　枫树保护实行分区管理和挂牌保护。
（一）本市有枫树资源的自然保护区、自然公园、旅游景区景点、主要公路两侧可视范围内的区域应划为枫树重点保护区。主要公路两侧可视范围内枫树重点保护区由各县（区）人民政府界定，并向社会公布；
（二）重点保护区以外的，为枫树一般保护区；
（三）对具有观赏价值的枫树单株、单丛或者成片区域进行挂牌保护。
-/

/- 重点保护区。本市有枫树资源的自然保护区、自然公园、旅游景区景点和主要公路两侧可视范围内的区域应划为重点保护区。 -/
def keyZone (hasMaples reserve naturePark scenicSpot visibleFromMajorRoad : Bool) : Bool :=
  hasMaples && (reserve || naturePark || scenicSpot || visibleFromMajorRoad)
theorem mapleNatureParkIsKeyZone (r s v : Bool) : keyZone true r true s v = true := by
  simp [keyZone]
example : keyZone true false false false true = true := by decide
example : keyZone false true false false false = false := by decide

/- 原文
第十七条　支持科研机构、大专院校开展枫树变色机理及气象因子变化规律、引进驯化扩繁新品种的研究，开展种质资源调查与基因收集，建立优良种质资源圃、基因库，有效保护物种多样性。创建苗木繁育基地，夯实枫树种质资源。
-/

/- 研究支持对象及事项。支持科研机构和大专院校研究枫树变色机理及气象因子变化规律。 -/
def supportsColorResearch (researchInstitute college studiesColorOrWeather : Bool) : Bool :=
  (researchInstitute || college) && studiesColorOrWeather
theorem collegesQualifyForResearchSupport (r : Bool) : supportsColorResearch r true true = true := by
  simp [supportsColorResearch]
example : supportsColorResearch true false true = true := by decide
example : supportsColorResearch true true false = false := by decide

/- 原文
第二十一条　本条例未作规定或者规定不详细的以相关上位法规定为准。
-/

/- 上位法适用。本条例未规定或规定不详细的事项以相关上位法规定为准。 -/
def useHigherLaw (hasLocalRule hasDetailedRule relevantHigherRule : Bool) : Bool :=
  (!hasLocalRule || !hasDetailedRule) && relevantHigherRule
theorem omissionInvokesHigherLaw (d : Bool) : useHigherLaw false d true = true := by
  rfl
example : useHigherLaw true false true = true := by decide
example : useHigherLaw true true true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市枫树保护条例»
