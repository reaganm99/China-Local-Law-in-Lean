import Std

/- 《无锡市文明行为促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2018-12-30，施行日 2019-03-05
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市文明行为促进条例»

/- 原文
第四十四条　因文明行为受到表彰的信息或者因不文明行为受到处罚的信息，有关部门应当依法录入公共信用信息系统。
-/

/- 有关部门录入公共信用信息。文明行为表彰信息与不文明行为处罚信息，任有其一均触发依法录入公共信用信息系统的义务。 -/
def mustEnterPublicCreditInformation
    (commendedForCivilConduct punishedForUncivilConduct : Bool) : Bool :=
  commendedForCivilConduct || punishedForUncivilConduct

theorem punishedUncivilConductRequiresEntry :
    mustEnterPublicCreditInformation false true = true := rfl

example : mustEnterPublicCreditInformation true false = true := rfl
example : mustEnterPublicCreditInformation false false = false := rfl

/- 原文
第五十条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关行政主管部门应当从轻、减轻或者免予处罚。
-/

/- 有关行政主管部门安排社会服务及处理罚款。对依本条例应受罚款且自愿参加相关社会服务的违法行为人，有关行政主管部门可按规定安排服务。行为人参加并完成相应服务后，部门应当从轻、减轻或者免予处罚。 -/
def mayArrangeCivilConductService
    (fineRequiredUnderOrdinance volunteersForRelatedService : Bool) : Bool :=
  fineRequiredUnderOrdinance && volunteersForRelatedService

def mustGrantCivilConductPenaltyRelief
    (fineRequiredUnderOrdinance volunteersForRelatedService participated completed : Bool) :
    Bool :=
  mayArrangeCivilConductService fineRequiredUnderOrdinance volunteersForRelatedService &&
    participated && completed

theorem participationWithoutCompletionDoesNotTriggerRelief
    (fineRequiredUnderOrdinance volunteersForRelatedService : Bool) :
    mustGrantCivilConductPenaltyRelief
      fineRequiredUnderOrdinance volunteersForRelatedService true false = false := by
  simp [mustGrantCivilConductPenaltyRelief]

example : mayArrangeCivilConductService true false = false := rfl
example : mustGrantCivilConductPenaltyRelief true true true true = true := rfl
example : mustGrantCivilConductPenaltyRelief true true false true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市文明行为促进条例»
