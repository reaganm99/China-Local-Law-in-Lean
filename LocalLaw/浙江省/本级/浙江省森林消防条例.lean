import Std

/- 《浙江省森林消防条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省森林消防条例»

/- 原文
第二十九条　因扑救森林火灾负伤、致残或者牺牲的人员，由县级人民政府按照国家和省有关规定给予医疗救治、抚恤。
对在扑救森林火灾中英勇献身，符合革命烈士条件的，由县级以上人民政府依照国家有关规定报省人民政府批准为革命烈士。
-/

/- 第二款烈士报批。扑救森林火灾时牺牲、英勇献身且符合烈士条件的，由县级以上人民政府报省人民政府批准。 -/
def requiresMartyrApprovalReport (diedFightingFire heroic eligible : Bool) : Bool :=
  diedFightingFire && heroic && eligible

theorem heroicDeathReportedForApproval (eligible : Bool) :
    requiresMartyrApprovalReport true true eligible = eligible := by
  rfl

example : requiresMartyrApprovalReport true true true = true := by decide
example : requiresMartyrApprovalReport true true false = false := by decide

/- 原文
第四十八条　本条例规定的行政处罚，林业行政主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的乡林业站和自然保护区、风景名胜区、国有林场、森林公园、大中型水库管理机构实施。
-/

/- 行政处罚委托。林业行政主管部门可以将条例规定的行政处罚委托给条文列举且符合行政处罚法规定条件的机构。 -/
inductive ForestryPenaltyRecipient where
  | townshipForestryStation
  | natureReserve | scenicArea | stateForestFarm | forestPark | mediumOrLargeReservoir
  | other

def fallsWithinDelegationScope
    (recipient : ForestryPenaltyRecipient) (qualified : Bool) : Bool :=
  match recipient with
  | .other => false
  | _ => qualified

theorem listedRecipientRequiresQualification (recipient : ForestryPenaltyRecipient) :
    fallsWithinDelegationScope recipient false = false := by
  cases recipient <;> rfl

example : fallsWithinDelegationScope .forestPark true = true := by decide
example : fallsWithinDelegationScope .other true = false := by decide
example : fallsWithinDelegationScope .forestPark false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省森林消防条例»
