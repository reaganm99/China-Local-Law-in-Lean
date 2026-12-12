import Std

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例»

/- 原文
第四条　自然保护区所在地的县级以上人民政府应当加强对自然保护区建设的统筹协调，完善支持自然保护区建设的政策措施，将自然保护区建设纳入国民经济和社会发展相关规划。
-/

/- 保护区建设规划。所在地县级以上人民政府应当统筹协调、完善支持措施并纳入相关规划。 -/
def reservePlanningCompliant (inJurisdiction countyOrAbove coordinated support planned : Bool) : Bool :=
  !(inJurisdiction && countyOrAbove) || (coordinated && support && planned)

theorem planningRequiresAllMeasures (coordinated support planned : Bool) :
    reservePlanningCompliant true true coordinated support planned =
      (coordinated && support && planned) := by
  rfl

example : reservePlanningCompliant true true true true true = true := by decide
example : reservePlanningCompliant true true true false true = false := by decide

/- 原文
第十六条　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
-/

/- 行政处罚救济。当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。 -/
def reservePenaltyRemedy (party contestsPenalty lawfulReview lawfulLitigation : Bool) : Bool :=
  party && contestsPenalty && (lawfulReview || lawfulLitigation)

theorem eitherLawfulRemedySuffices (lawfulReview lawfulLitigation : Bool) :
    reservePenaltyRemedy true true lawfulReview lawfulLitigation =
      (lawfulReview || lawfulLitigation) := by
  rfl

example : reservePenaltyRemedy true true false true = true := by decide
example : reservePenaltyRemedy true true true false = true := by decide
example : reservePenaltyRemedy false true true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例»
