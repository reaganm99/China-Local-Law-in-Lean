import Std

/- 《定西市气象灾害防御若干规定》
定西市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市气象灾害防御若干规定»

/- 原文
第十五条　市、县（区）人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列应急处置措施：
（一）标明危险区域，划定警戒区，实行交通管制；
（二）组织人员撤离、疏散；
（三）关闭或者限制使用易受气象灾害危害的场所；
（四）决定停课、停业、停工、停产、停运，及时向社会公布，并根据灾害发展态势动态调整；
（五）启用应急救援物资储备和避难场所，实施医疗救护和卫生防疫等；
（六）开展气象因素引发的衍生、次生灾害监测；
（七）法律、法规规定的其他措施。
-/

/- 依法决定停课、停业、停工、停产、停运的程序。市、县（区）政府根据应急处置需要决定五类暂停时，应及时公告并根据灾害态势动态调整 -/
def suspensionProcedure (competentGovernment responseNeed timelyNotice adaptiveReview : Bool) : Bool :=
  competentGovernment && responseNeed && timelyNotice && adaptiveReview

theorem suspension_requires_timely_notice
    (competentGovernment responseNeed adaptiveReview : Bool) :
    suspensionProcedure competentGovernment responseNeed false adaptiveReview = false := by
  simp [suspensionProcedure]

example : suspensionProcedure true true true true = true := by decide
example : suspensionProcedure true true false true = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市气象灾害防御若干规定»
