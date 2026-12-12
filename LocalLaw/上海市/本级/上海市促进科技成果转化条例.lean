import Std

/- 《上海市促进科技成果转化条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-04-20，施行日 2017-06-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
-/

namespace LocalLaw.«上海市».«上海市促进科技成果转化条例»

/- 原文
第四十二条　本市财政资金设立的科技项目的承担者违反本条例第三十一条第三款规定，未汇总并报送科技成果和相关知识产权信息的，由组织实施项目的有关部门责令限期改正；逾期不改的，予以通报批评，并禁止其在二年内承担本市财政资金设立的科技项目。
-/

/- 第四十二条关于逾期未改正的处理。本市财政资金设立的科技项目承担者未按规定汇总并报送相关信息，且在责令期限内未改正的，其承担同类项目的禁止期间为二年。 -/
def projectBarYears (municipalProject missingReport overdueUncorrected : Bool) : Option Nat :=
  if municipalProject && missingReport && overdueUncorrected then some 2 else none

theorem projectBarLastsTwoYears
    (municipalProject missingReport overdueUncorrected : Bool)
    (hMunicipal : municipalProject = true) (hMissing : missingReport = true)
    (hOverdue : overdueUncorrected = true) :
    projectBarYears municipalProject missingReport overdueUncorrected = some 2 := by
  simp [projectBarYears, hMunicipal, hMissing, hOverdue]

example : projectBarYears true true true = some 2 := by decide
example : projectBarYears true true false = none := by decide

end LocalLaw.«上海市».«上海市促进科技成果转化条例»
