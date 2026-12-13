import Std

/- 《南京市长江岸线保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-10-11，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
-/

namespace LocalLaw.«江苏省».«南京市».«南京市长江岸线保护条例»

/- 原文
第十九条　河势基本稳定、岸线利用条件较好，开发利用对防洪安全、河势稳定、供水安全以及生态环境等影响较小的岸线，划为长江岸线开发利用区。
开发利用区规划利用应当考虑城市发展、土地利用、港口建设、防洪、环境保护之间的相互影响，按照节约集约、高效利用的原则，进行相应管控。
-/

/- 第一款规定的长江岸线开发利用区划定条件。河势基本稳定、岸线利用条件较好，且开发利用对防洪安全、河势稳定、供水安全和生态环境等影响较小的岸线，划入开发利用区。 -/
def qualifiesForDevelopmentZone
    (stableRiverRegime favorableShoreline limitedDevelopmentImpact : Bool) : Bool :=
  stableRiverRegime && favorableShoreline && limitedDevelopmentImpact

theorem significantImpactPrecludesDesignation :
    qualifiesForDevelopmentZone true true false = false := by decide

example : qualifiesForDevelopmentZone true true true = true := by decide
example : qualifiesForDevelopmentZone false true true = false := by decide

/- 原文
第二十条　严格控制长江岸线开发建设。禁止在长江干支流岸线一公里范围内新建、扩建化工园区和化工项目。
禁止在长江干流岸线三公里范围内新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外。
-/

/- 第二款规定的尾矿库建设限制。长江干流岸线三公里范围内禁止新建、改建、扩建尾矿库，提升安全、生态环境保护水平为目的的改建除外。距离按米计。 -/
inductive TailingsWork where
  | newBuild | reconstruction | expansion

def tailingsWorkProhibited
    (mainStem : Bool) (distanceMeters : Nat) (work : TailingsWork)
    (protectivePurpose : Bool) : Bool :=
  mainStem && decide (distanceMeters ≤ 3000) &&
    (match work with
    | .reconstruction => !protectivePurpose
    | .newBuild | .expansion => true)

theorem purposeExceptionAppliesOnlyToReconstruction :
    tailingsWorkProhibited true 3000 .reconstruction true = false ∧
    tailingsWorkProhibited true 3000 .newBuild true = true := by decide

example : tailingsWorkProhibited true 2999 .reconstruction false = true := by decide
example : tailingsWorkProhibited true 3001 .expansion false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市长江岸线保护条例»


/- 《南京市长江岸线保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-10-11，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
-/

namespace LocalLaw.«江苏省».«南京市».«南京市长江岸线保护条例».Extra50

/- 原文
第五十条　加强长江岸线智慧监管系统建设，建立跨行业、跨地区的岸线资源信息整合与共享机制，运用大数据、物联网、岸坡土体位移定点监测与遥感遥测等先进技术，实现岸线保护的实时监测监控、科学精准研判和远程调度管理。
-/

/- 行政协作。长江岸线监管建立跨行业跨地区资源数据整合共享。 -/
def yangtzeShorelineDataGovernance50 (shorelineRegulatorySystem crossIndustry crossDistrict integratesAndSharesData : Bool) : Bool := shorelineRegulatorySystem && crossIndustry && crossDistrict && integratesAndSharesData
theorem yangtzeShorelineDataGovernance50Positive : yangtzeShorelineDataGovernance50 true true true true = true := rfl
example : yangtzeShorelineDataGovernance50 true true true true = true := rfl
example : yangtzeShorelineDataGovernance50 true true true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市长江岸线保护条例».Extra50
