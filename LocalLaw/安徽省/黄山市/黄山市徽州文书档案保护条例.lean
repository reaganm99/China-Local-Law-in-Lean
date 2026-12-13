import Std

/- 《黄山市徽州文书档案保护条例》
黄山市人民代表大会常务委员会 · 索引公布日 2021-10-21，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市徽州文书档案保护条例»

/- 原文
第七条　市、县（区）国家综合档案馆负责徽州文书档案收集、保护、利用、管理工作。
-/

/- 市、县（区）国家综合档案馆。上述档案馆负责徽州文书档案的收集、保护、利用和管理。 -/
inductive ArchiveInstitution where
  | cityComprehensive | countyComprehensive | other
  deriving DecidableEq

inductive RecordTask where
  | collection | protection | utilization | management | other
  deriving DecidableEq

def archiveResponsible (institution : ArchiveInstitution) (huizhouRecord : Bool)
    (task : RecordTask) : Bool :=
  huizhouRecord && decide (institution ≠ .other) && decide (task ≠ .other)

theorem countyArchiveManagesHuizhouRecords :
    archiveResponsible .countyComprehensive true .management = true := by decide

example : archiveResponsible .cityComprehensive true .collection = true := by decide
example : archiveResponsible .other true .protection = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市徽州文书档案保护条例»
