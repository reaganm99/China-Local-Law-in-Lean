import Std

/- 《德阳市文明行为促进条例》
德阳市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市文明行为促进条例»

/- 原文
第二十四条　倡导和鼓励下列行为：
（一）见义勇为；
（二）紧急救助；
（三）志愿服务；
（四）慈善公益；
（五）无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体；
（六）弘扬德孝文化，培育和传承良好家训家风；
（七）社会互助，拥军优属，关爱特殊群体；
（八）低碳生活，绿色出行；
（九）文明节俭办理婚丧祭贺等事宜；
（十）其他有益于促进社会文明的行为。
-/

/- 条文明列倡导与鼓励的志愿服务和低碳绿色行为。条文明确将志愿服务、低碳生活和绿色出行列入倡导和鼓励的行为。 -/
inductive SelectedConduct where
  | volunteering
  | lowCarbonLiving
  | greenTravel
  | unrelated
  deriving DecidableEq

def expresslyEncouraged : SelectedConduct → Bool
  | .volunteering | .lowCarbonLiving | .greenTravel => true
  | .unrelated => false

theorem volunteeringEncouraged : expresslyEncouraged .volunteering = true := rfl

example : expresslyEncouraged .greenTravel = true := rfl
example : expresslyEncouraged .unrelated = false := rfl

/- 原文
第四十一条　违反本条例实施不文明行为应当受到行政处罚、当事人拒不改正或者多次违反的，有关行政执法部门依法从重处罚。
-/

/- 不文明行为行政处罚的从重条件。违反条例实施的不文明行为应当受到行政处罚，且当事人拒不改正或多次违反的，执法部门依法从重处罚。 -/
def aggravateCivilityPenalty (punishableViolation refusesCorrection repeatedViolation : Bool) : Bool :=
  punishableViolation && (refusesCorrection || repeatedViolation)

theorem aggravateCivilityPenalty_iff (punishableViolation refusesCorrection repeatedViolation : Bool) :
    aggravateCivilityPenalty punishableViolation refusesCorrection repeatedViolation = true ↔ punishableViolation = true ∧ (refusesCorrection = true ∨ repeatedViolation = true) := by
  simp [aggravateCivilityPenalty, Bool.and_eq_true, Bool.or_eq_true]

example : aggravateCivilityPenalty true true true = true := by decide
example : aggravateCivilityPenalty false true true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市文明行为促进条例»
