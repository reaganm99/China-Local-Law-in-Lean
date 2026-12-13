import Std

/- 《承德市林长制河湖长制条例》
承德市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
-/

namespace LocalLaw.«河北省».«承德市».«承德市林长制河湖长制条例»

/- 原文
第十五条　推行河湖长制工作述职制度，总河湖长应当适时听取或者审阅本级河湖长有关责任单位主要负责人和下一级总河湖长履职情况报告；乡级以上河湖长每年听取或者审阅相应责任单位和下一级河湖长履职情况报告。
-/

/- 乡级以上河湖长年度述职审阅。分别检验相应责任单位及下一级河湖长的履职报告在本年是否以听取或审阅的方式处理 -/
def annualReportsCovered (unitHeard unitRead lowerHeard lowerRead : Bool) : Bool :=
  (unitHeard || unitRead) && (lowerHeard || lowerRead)

theorem unit_report_alone_insufficient (unitHeard unitRead : Bool) :
    annualReportsCovered unitHeard unitRead false false = false := by
  cases unitHeard <;> cases unitRead <;> rfl

example : annualReportsCovered true false false true = true := rfl
example : annualReportsCovered true true false false = false := rfl

/- 原文
第二十五条　林长制、河湖长制工作机构应当适时对林长制、河湖长制工作组织开展督导检查，对林长制、河湖长制工作落实情况进行通报，并根据需要向本级总林长、总河湖长及相关林长、河湖长报告。
-/

/- 工作机构督导检查与报告。在检验检查和通报均已完成的情况下，按需要追加向本级总林长、总河湖长及相关林长、河湖长报告这一条件 -/
def oversightComplete (inspected circulated reportNeeded reported : Bool) : Bool :=
  inspected && circulated && (!reportNeeded || reported)

theorem needed_report_required (reported : Bool) :
    oversightComplete true true true reported = reported := by
  cases reported <;> rfl

example : oversightComplete true true false false = true := rfl
example : oversightComplete true true true false = false := rfl

end LocalLaw.«河北省».«承德市».«承德市林长制河湖长制条例»
