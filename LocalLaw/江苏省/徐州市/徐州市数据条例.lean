import Std

/- 《徐州市数据条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-04-13，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市数据条例»

/- 原文
第十四条　市、县（市、区）人民政府及其有关部门应当加强基层数据“一表通”建设，推进基层信息填报渠道整合，拓展信息社会化、自动化采集模式。
-/

/- 基层信息填报工作。以加强基层数据“一表通”建设、推进填报渠道整合及拓展采集模式表述该行政工作。 -/
def grassrootsReportingWork (oneForm channelsIntegrated socialCollection automatedCollection : Bool) : Bool :=
  oneForm && channelsIntegrated && socialCollection && automatedCollection

theorem channelIntegrationRequired (channelsIntegrated : Bool) :
    grassrootsReportingWork true channelsIntegrated true true = channelsIntegrated := by
  cases channelsIntegrated <;> rfl

example : grassrootsReportingWork true true true true = true := by decide
example : grassrootsReportingWork true false true true = false := by decide

/- 原文
第十五条　公共管理和服务机构按照法定权限、范围、程序和公共数据目录以及相关标准规范收集公共数据。可以通过共享方式获取的公共数据，不得重复收集。
-/

/- 公共管理和服务机构收集公共数据。将法定权限、范围、程序、公共数据目录和相关标准规范作为收集条件，并排除可以共享获取时的重复收集。 -/
def meetsCollectionRequirements (authority scope procedure catalogue standards shareable repeated : Bool) : Bool :=
  authority && scope && procedure && catalogue && standards && !(shareable && repeated)

theorem sharedDataRepeatBarred (authority scope procedure catalogue standards : Bool) :
    meetsCollectionRequirements authority scope procedure catalogue standards true true = false := by
  simp [meetsCollectionRequirements]

example : meetsCollectionRequirements true true true true true false true = true := by decide
example : meetsCollectionRequirements true true true true true true true = false := by decide
example : meetsCollectionRequirements true true false true true false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市数据条例»
