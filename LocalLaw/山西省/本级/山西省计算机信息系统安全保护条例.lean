import Std

/- 《山西省计算机信息系统安全保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
-/

namespace LocalLaw.«山西省».«本级».«山西省计算机信息系统安全保护条例»

/- 原文
第二十六条　违反本条例第十六条规定的，由公安机关给予警告，并责令其限期改正。
违反本条例第十三条、第十八条规定，有关单位未报公安机关备案的，或者违反本条例第二十条规定，信息系统安全保护等级测评结果不符合等级保护要求而不进行整改的，由公安机关给予警告或者6个月以内停机整顿的处罚。
-/

/- 第二款行政处罚事由。分别记录违反第十三条或第十八条的未备案情形，以及不符合等级保护要求且未整改的情形 -/
def secondParagraphGround (article13Or18Applies unfiled nonconformingAssessment
    uncorrected : Bool) : Bool :=
  (article13Or18Applies && unfiled) || (nonconformingAssessment && uncorrected)

theorem uncorrectedAssessmentTriggersSecondParagraph :
    secondParagraphGround false false true true = true := rfl

example : secondParagraphGround true true false false = true := rfl
example : secondParagraphGround false false true false = false := rfl
example : secondParagraphGround false true false false = false := rfl

/- 原文
第二十七条　公安机关及其工作人员在计算机信息系统安全保护工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）泄露计算机信息系统运营、使用单位或者个人的有关信息、资料或者数据文件的；
（二）收到举报，未依据职责及时处理的；
（三）收到备案材料，未按照国家规定或者未在规定的时限内处理的；
（四）有徇私舞弊、滥用职权，不依法履行法定职责的其他情形的。
-/

/- 第二项和第三项行政处分事由。收到举报后未依法依责及时处理，或收到备案材料后处理不合规定或超出规定时限，分别构成处分事由 -/
def complaintOrFilingDisciplineGround (receivedComplaint complaintHandledAsRequiredOnTime
    receivedFiling filingHandledAsRequired filingHandledOnTime : Bool) : Bool :=
  (receivedComplaint && !complaintHandledAsRequiredOnTime) ||
    (receivedFiling && (!filingHandledAsRequired || !filingHandledOnTime))

theorem lateFilingHandlingTriggersDisciplineGround :
    complaintOrFilingDisciplineGround false true true true false = true := rfl

example : complaintOrFilingDisciplineGround true false false true true = true := rfl
example : complaintOrFilingDisciplineGround true true true false true = true := rfl
example : complaintOrFilingDisciplineGround true true true true true = false := rfl
example : complaintOrFilingDisciplineGround false false false false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省计算机信息系统安全保护条例»
