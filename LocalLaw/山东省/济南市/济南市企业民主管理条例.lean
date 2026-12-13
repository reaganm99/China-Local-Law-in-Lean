import Std

/- 《济南市企业民主管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2010-03-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
-/

namespace LocalLaw.«山东省».«济南市».«济南市企业民主管理条例»

/- 原文
第三十六条　区域、行业职工代表大会通过开展民主管理活动，解决本区域或者行业涉及职工利益的共性问题。
-/

/- 全文。区域或行业职代会通过民主管理解决共同职工利益。 -/
def regionalEmployeeDemocracy36 (regionalCongress industryCongress democraticManagement commonEmployeeInterest : Bool) : Bool := (regionalCongress || industryCongress) && democraticManagement && commonEmployeeInterest
theorem regionalEmployeeDemocracy36Positive : regionalEmployeeDemocracy36 false true true true = true := rfl
example : regionalEmployeeDemocracy36 false true true true = true := rfl
example : regionalEmployeeDemocracy36 false true true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市企业民主管理条例»
