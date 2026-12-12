import Std

/- 《福州保税区条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285e3f131d75
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
-/

namespace LocalLaw.«福建省».«福州市».«福州保税区条例»

/- 原文
第十条　 
转口贸易的货物在保税区内储存不得超过一年。如有特殊情况，经海关批准可适当延长，但延长期限最多不得超过一年。
-/

/- 保税区内转口贸易货物的储存期限。以月为单位，储存不超过十二个月，或者存在特殊情况且获海关批准、总储存时间不超过二十四个月。 -/
def reexportStorageAllowed (months : Nat) (specialCase customsApproved : Bool) : Prop :=
  months ≤ 12 ∨ (specialCase = true ∧ customsApproved = true ∧ months ≤ 24)

theorem longerStorageRequiresApprovedException
    {months : Nat} {specialCase customsApproved : Bool}
    (overOneYear : 12 < months)
    (allowed : reexportStorageAllowed months specialCase customsApproved) :
    specialCase = true ∧ customsApproved = true ∧ months ≤ 24 := by
  rcases allowed with ordinary | extended
  · exact False.elim ((Nat.not_le_of_lt overOneYear) ordinary)
  · exact extended

example : reexportStorageAllowed 12 false false := by
  unfold reexportStorageAllowed
  decide

example : reexportStorageAllowed 24 true true := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 13 true false := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 25 true true := by
  unfold reexportStorageAllowed
  decide

/- 原文
第三十二条　 
进出保税区的人员、运输工具和交通工具，凭管委会签发的长期或临时通行证，在指定的出入口通行；进出的货物、物品和运输工具还必须向海关申报，接受海关检查。
进出保税区的人员，其携带物品应以自用合理数量为限。
-/

/- 运输工具进出保税区。运输工具须凭管委会签发的长期或临时通行证从指定出入口通行，并向海关申报及接受海关检查。 -/
def transportCrossingCompliant
    (longTermPass temporaryPass designatedGate customsDeclared customsInspected : Bool) : Prop :=
  (longTermPass = true ∨ temporaryPass = true) ∧ designatedGate = true ∧
    customsDeclared = true ∧ customsInspected = true

theorem vehiclePassCannotReplaceInspection (longTermPass temporaryPass : Bool) :
    ¬ transportCrossingCompliant longTermPass temporaryPass true true false := by
  intro compliant
  exact Bool.noConfusion compliant.2.2.2

example : transportCrossingCompliant false true true true true := by
  unfold transportCrossingCompliant
  decide

example : ¬ transportCrossingCompliant true false false true true := by
  unfold transportCrossingCompliant
  decide

/- 原文
第三十三条　 
除经管委会批准并办理有关手续的特定人员外，其它人员不得在保税区内居住留宿。
-/

/- 保税区内居住留宿例外。属于特定人员范围、获管委会批准且办理有关手续，始符合本条许可例外。 -/
def overnightStayException (designated approved proceduresCompleted : Bool) : Prop :=
  designated = true ∧ approved = true ∧ proceduresCompleted = true

theorem committeeApprovalDoesNotSufficeForOvernightStay :
    ¬ overnightStayException true true false := by
  unfold overnightStayException
  decide

example : overnightStayException true true true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException true false true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException false true true := by
  unfold overnightStayException
  decide

end LocalLaw.«福建省».«福州市».«福州保税区条例»
