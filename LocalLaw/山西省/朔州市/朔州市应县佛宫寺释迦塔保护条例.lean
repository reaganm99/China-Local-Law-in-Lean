import Std

/- 《朔州市应县佛宫寺释迦塔保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市应县佛宫寺释迦塔保护条例»

/- 原文
第十三条　佛宫寺释迦塔的建设控制地带范围为：东至瑞东北路，西至大同路，南至新建东西街，北至荣乌高速公路，文物保护范围以外的区域。
建设控制地带分为：Ⅰ类建设控制区、Ⅱ类建设控制区和Ⅲ类建设控制区。
Ⅰ类建设控制区范围：瑞东北路向北延长线以西，北环路以北，大同路向北延长线以东，荣乌高速公路以南区域。
Ⅱ类建设控制区范围：瑞东北路以西，东西街以北，迎宾北路以东，北环路以南区域；南街以西，西街以南，迎宾路以东，二道巷以北区域，以及此区域南侧辽代街东西边界以内区域。
Ⅲ类建设控制区范围：建设控制地带以内，文物保护范围和Ⅰ、Ⅱ类建设控制区以外区域。
建设控制地带的管理，按照山西省人民政府批准并公布实施的《佛宫寺释迦塔保护规划》执行。
-/

/- 第三类建设控制区的范围判定。在建设控制地带以内，并排除文物保护范围和第一、二类建设控制区 -/
def inThirdClass (insideControlBelt insideProtectedArea insideFirstClass insideSecondClass : Bool) : Bool :=
  insideControlBelt && !insideProtectedArea && !insideFirstClass && !insideSecondClass

theorem secondClassExcludedFromThird (belt protectedArea firstClass : Bool) :
    inThirdClass belt protectedArea firstClass true = false := by
  simp [inThirdClass]

example : inThirdClass true false false false = true := by decide
example : inThirdClass true true false false = false := by decide
example : inThirdClass false false false false = false := by decide

/- 原文
第二十四条　违反本条例第十四条规定的，分别由应县人民政府公安、生态环境、文物等行政部门依照有关法律、行政法规的规定处罚。
-/

/- 第十四条违规的处罚依据和执法主体。须由应县相应行政部门依有关法律或行政法规处罚 -/
def sanctionConditions (article14Violation countyDepartmentHasJurisdiction legalBasis regulatoryBasis : Bool) : Bool :=
  article14Violation && countyDepartmentHasJurisdiction && (legalBasis || regulatoryBasis)

theorem correspondingDepartmentRequired (legalBasis regulatoryBasis : Bool) :
    sanctionConditions true false legalBasis regulatoryBasis = false := by
  simp [sanctionConditions]

example : sanctionConditions true true false true = true := by decide
example : sanctionConditions true true false false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市应县佛宫寺释迦塔保护条例»
