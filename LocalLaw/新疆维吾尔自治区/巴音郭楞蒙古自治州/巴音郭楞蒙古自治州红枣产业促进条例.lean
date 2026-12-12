import Std

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-08-18，施行日 2023-08-18
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州红枣产业促进条例»

/- 原文
第四条　若羌、且末区域是自治州优势红枣产区，红枣树是防风治沙的优质树种，自治州人民政府和优势红枣产区县级人民政府应当将红枣产业发展纳入本行政区域国民经济和社会发展规划，所需经费列入本级预算。
-/

/- 规划与财政预算。自治州和优势红枣产区县政府均须纳入发展规划并列入本级预算 -/
def industryPlanningCompliant (autonomousPrefecture mainAreaCounty inPlan inBudget : Bool) : Bool :=
  !(autonomousPrefecture || mainAreaCounty) || (inPlan && inBudget)

theorem planningWithoutBudgetInsufficient (autonomousPrefecture mainAreaCounty : Bool)
    (h : (autonomousPrefecture || mainAreaCounty) = true) :
    industryPlanningCompliant autonomousPrefecture mainAreaCounty true false = false := by
  simp [industryPlanningCompliant, h]

example : industryPlanningCompliant false true true true = true := by decide
example : industryPlanningCompliant true false true false = false := by decide

/- 原文
第三十五条　红枣交易不得有下列行为：
（一）侵犯注册商标专用权、违反地理标志保护产品有关规定的行为；
（二）在标注地理标志保护产品专用标志或者证明商标的红枣中掺杂非本产区红枣；
（三）法律法规禁止的其他行为。
-/

/- 红枣交易中的商标与产地规则。禁止侵犯注册商标专用权以及在标注指定地理标志或证明商标的红枣中掺入非本产区红枣等行为 -/
def dateTradeProhibited (trademarkInfringement indicationViolation protectedMark certificationMark
    outsideOriginMixed otherProhibited : Bool) : Bool :=
  trademarkInfringement || indicationViolation ||
    ((protectedMark || certificationMark) && outsideOriginMixed) || otherProhibited

theorem certificationMarkBarsOutsideOriginMixing
    (trademarkInfringement indicationViolation protectedMark otherProhibited : Bool) :
    dateTradeProhibited trademarkInfringement indicationViolation protectedMark true true
      otherProhibited = true := by
  simp [dateTradeProhibited]

example : dateTradeProhibited false false true false true false = true := by decide
example : dateTradeProhibited false false false true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州红枣产业促进条例»
