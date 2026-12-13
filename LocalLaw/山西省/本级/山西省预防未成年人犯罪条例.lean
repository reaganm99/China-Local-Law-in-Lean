import Std

/- 《山西省预防未成年人犯罪条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
-/

namespace LocalLaw.«山西省».«本级».«山西省预防未成年人犯罪条例»

/- 原文
第二十九条　对有严重不良行为的未成年人，公安机关采取矫治教育措施的，应当出具书面决定，告知未成年人及其监护人措施内容、期限、理由以及申诉途径。
-/

/- 公安机关对有严重不良行为的未成年人采取矫治教育措施。须出具书面决定，并向未成年人及其监护人告知措施内容、期限、理由及申诉途径 -/
def decisionAndNoticeComplete
    (written minor guardian content duration reasons appeal : Bool) : Bool :=
  written && minor && guardian && content && duration && reasons && appeal

theorem noticeFailsWithoutGuardian (w m c d r a : Bool) :
    decisionAndNoticeComplete w m false c d r a = false := by
  simp [decisionAndNoticeComplete]

example : decisionAndNoticeComplete true true true true true true true = true := by decide
example : decisionAndNoticeComplete true true false true true true true = false := by decide

/- 原文
第四十五条　公安机关、人民检察院、人民法院在办理涉及未成年人案件过程中，发现行业主管部门、乡镇人民政府、街道办事处、学校不依法履行或者怠于履行职责，致使未成年人合法权益受到损害或者存在损害危险的，应当及时提出书面建议，被建议单位应当作出相应处理并在一个月内书面回复。
-/

/- 公安机关、人民检察院或人民法院办理涉及未成年人案件时发现有关单位失职。失职造成合法权益受损或存在损害危险时须及时提出书面建议，被建议单位须相应处理且在一个月内书面回复 -/
def recommendationRequired
    (handlingCase neglectOrUnlawfulFailure resultingHarm resultingRisk : Bool) : Bool :=
  handlingCase && neglectOrUnlawfulFailure && (resultingHarm || resultingRisk)

def recommendationResponseComplete (handled written withinOneMonth : Bool) : Bool :=
  handled && written && withinOneMonth

theorem riskTriggersRecommendation :
    recommendationRequired true true false true = true := by decide

example : recommendationRequired true true true false = true := by decide
example : recommendationRequired true true false false = false := by decide
example : recommendationResponseComplete true true true = true := by decide
example : recommendationResponseComplete true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省预防未成年人犯罪条例»
