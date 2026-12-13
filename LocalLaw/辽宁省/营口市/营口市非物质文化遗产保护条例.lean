import Std

/- 《营口市非物质文化遗产保护条例》
营口市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市非物质文化遗产保护条例»

/- 原文
第八条　市、县（市）区人民政府应当根据非物质文化遗产保护工作的需要，组织非物质文化遗产调查。非物质文化遗产调查由文化和旅游主管部门负责进行，全面掌握非物质文化遗产存续状况，建立非物质文化遗产项目档案及数据库，运用现代信息管理手段对非物质文化遗产代表性项目的内容、表现形式、演变过程、核心技艺和传承实践情况进行全面、真实、系统的记录，实施信息化、数字化保护。除依法应当保密外，档案及相关数据信息应当向社会公开，便于公众查阅。
-/

/- 档案及相关数据信息向社会公开。非物质文化遗产调查档案及相关数据信息应当向社会公开，依法应当保密的除外 -/
def publicDisclosureRequired (coveredRecordOrData legallyConfidential : Bool) : Bool :=
  coveredRecordOrData && !legallyConfidential

theorem confidentialRecordsExempt (coveredRecordOrData legallyConfidential : Bool)
    (hConfidential : legallyConfidential = true) :
    publicDisclosureRequired coveredRecordOrData legallyConfidential = false := by
  simp [publicDisclosureRequired, hConfidential]

example : publicDisclosureRequired true false = true := rfl
example : publicDisclosureRequired true true = false := rfl

end LocalLaw.«辽宁省».«营口市».«营口市非物质文化遗产保护条例»
