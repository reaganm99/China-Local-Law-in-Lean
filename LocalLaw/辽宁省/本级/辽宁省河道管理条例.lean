import Std

/- 《辽宁省河道管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省河道管理条例»

/- 原文
第十条　堤防护堤地范围由水行政主管部门按照国家堤防工程管理设计有关标准和规定划定，报本级人民政府批准，并向社会公告。已划定堤防护堤地范围的除外。
-/

/- 仅核对护堤地划定流程，标准适用和既有区划事实另核。已划定的除外。其余由水行政主管部门依标准划定，报本级政府批准，并向社会公告。 -/
inductive Delimitation where
  | excluded | incomplete | complete
  deriving DecidableEq

def reviewDelimitation (existing competentOffice standards localApproval published : Bool) : Delimitation :=
  if existing then .excluded
  else if competentOffice && standards && localApproval && published then .complete
  else .incomplete

theorem existingIsExcluded (a b c d : Bool) : reviewDelimitation true a b c d = .excluded := rfl
example : reviewDelimitation false true true true true = .complete := rfl
example : reviewDelimitation false true true false true = .incomplete := rfl
example : reviewDelimitation false true true true false = .incomplete := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省河道管理条例»
