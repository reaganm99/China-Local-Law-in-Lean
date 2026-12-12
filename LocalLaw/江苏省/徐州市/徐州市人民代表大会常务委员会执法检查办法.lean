import Std

/- 《徐州市人民代表大会常务委员会执法检查办法》
徐州市人民代表大会常务委员会 · 索引公布日 2009-08-05
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市人民代表大会常务委员会执法检查办法»

/- 原文
第十条　执法检查组应当通过报纸、网站或者其他新闻媒体向社会公开执法检查事项和执法检查组联系方式，征求公众的意见和建议。
-/

/- 向社会公开并征求意见。执法检查组应通过报纸、网站或者其他新闻媒体公开检查事项及联系方式，并征求公众意见和建议 -/
def inspectionNoticeOK (newspaper website otherNewsMedia publishesSubject publishesContact
    seeksPublicInput : Bool) : Bool :=
  (newspaper || website || otherNewsMedia) && publishesSubject && publishesContact && seeksPublicInput

theorem inspectionNoticeRequiresContact (newspaper website otherNewsMedia publishesSubject
    seeksPublicInput : Bool) :
    inspectionNoticeOK newspaper website otherNewsMedia publishesSubject false seeksPublicInput = false := by
  simp [inspectionNoticeOK]

example : inspectionNoticeOK false true false true true true = true := by decide
example : inspectionNoticeOK true false false true false true = false := by decide

/- 原文
第十八条　市人民政府、市中级人民法院或者市人民检察院应当在收到审议意见后三个月内，由其办事机构将研究处理情况征求市人大常委会有关工作机构意见后，向常委会提出报告。必要时，主任会议可以决定提请常委会审议，或者由常委会组织跟踪检查；常委会也可以委托常委会有关工作机构组织跟踪检查。
-/

/- 研究处理情况报告的期限及意见征求。市政府、市中级法院或市检察院的办事机构须在收到审议意见后三个月内向常委会报告，并事先征求常委会有关工作机构意见 -/
def responseReportOK (elapsedMonths : Nat) (consultedBeforeReport : Bool) : Bool :=
  decide (elapsedMonths ≤ 3) && consultedBeforeReport

theorem responseInFourthMonthIsLate (consulted : Bool) :
    responseReportOK 4 consulted = false := by
  simp [responseReportOK]

example : responseReportOK 3 true = true := by decide
example : responseReportOK 2 false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市人民代表大会常务委员会执法检查办法»
