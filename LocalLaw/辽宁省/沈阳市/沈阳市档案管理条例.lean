import Std

/- 《沈阳市档案管理条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e7a511dad
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市档案管理条例»

/- 原文
第三条　本条例所称档案，是指本市行政区域内的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会具有保存价值的各种文字、图表、音像等形式的历史记录。
-/

/- 档案认定条件。本市行政区域内的有关主体在活动中直接形成且对国家和社会具有保存价值的历史记录符合档案定义 -/
def qualifiesAsArchive (inCity eligibleCreator directlyProduced preservationValue historicalRecord : Bool) : Bool :=
  inCity && eligibleCreator && directlyProduced && preservationValue && historicalRecord

theorem indirectRecordExcluded (inCity creator value record : Bool) :
    qualifiesAsArchive inCity creator false value record = false := by
  cases inCity <;> cases creator <;> rfl
example : qualifiesAsArchive true true true true true = true := rfl
example : qualifiesAsArchive true true true false true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市档案管理条例»
