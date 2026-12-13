import Std

/- 《安阳市南海泉域水资源保护条例》
安阳市人民代表大会常务委员会 · 索引公布日 2023-07-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市南海泉域水资源保护条例»

/- 原文
第六条　南海泉域水资源保护实行河长制，各级河长负责组织领导南海泉域水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作，建立健全南海泉域水资源保护检查和考核评价机制，督促、协调政府和相关单位依法履行职责。
-/

/- 南海泉域水资源保护的河长职责。各级河长承担组织领导、建立健全检查和考核评价机制、督促协调依法履职的职责。 -/
def riverChiefDutiesCovered (organizesAndLeads reviewMechanism coordinatesPerformance : Bool) : Bool :=
  organizesAndLeads && reviewMechanism && coordinatesPerformance

theorem riverChiefNeedsReviewMechanism (organizesAndLeads coordinatesPerformance : Bool) :
    riverChiefDutiesCovered organizesAndLeads false coordinatesPerformance = false := by
  cases organizesAndLeads <;> rfl

example : riverChiefDutiesCovered true true true = true := rfl
example : riverChiefDutiesCovered true false true = false := rfl

/- 原文
第十九条　违反本条例第十五条第四项规定的，由县级以上农业农村部门责令停止违法行为，对放生外来物种的，依照《中华人民共和国生物安全法》等有关法律、法规的规定处罚。
-/

/- 责令停止违法行为。违反第十五条第四项规定的，由县级以上农业农村部门责令停止违法行为。 -/
def stopOrderRequired (citedViolation agricultureDepartment countyLevelOrHigher : Bool) : Bool :=
  citedViolation && agricultureDepartment && countyLevelOrHigher

theorem stopOrderNeedsCountyLevelOrHigher
    (citedViolation agricultureDepartment : Bool) :
    stopOrderRequired citedViolation agricultureDepartment false = false := by
  cases citedViolation <;> cases agricultureDepartment <;> rfl

example : stopOrderRequired true true true = true := rfl
example : stopOrderRequired true true false = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市南海泉域水资源保护条例»
