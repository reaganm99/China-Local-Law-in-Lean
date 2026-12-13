import Std

/- 《资阳市文明行为促进条例》
资阳市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市文明行为促进条例»

/- 原文
第二十一条　市、县（区）精神文明建设委员会办事机构指导有关部门建立文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息和受到行政处罚的不文明行为信息进行记录，按照有关法律法规的规定加强文明行为信息的使用。
-/

/- 文明行为记录制度指导职责和明示记录范围。市、县（区）精神文明建设委员会办事机构指导有关部门建立记录制度，记录明示的文明行为信息和受到行政处罚的不文明行为信息，并依法加强信息使用。文明行为例示非穷尽。 -/
inductive ConductInformation where
  | courageousAction
  | volunteerService
  | charitableActivity
  | otherCivilConduct
  | uncivilConduct (administrativePenalty : Bool)

def inConductRecordScope : ConductInformation → Bool
  | .uncivilConduct administrativePenalty => administrativePenalty
  | _ => true

theorem uncivilRecordRequiresAdministrativePenalty (penalty : Bool) :
    inConductRecordScope (.uncivilConduct penalty) = true ↔ penalty = true := by
  rfl

example : inConductRecordScope .volunteerService = true := by decide
example : inConductRecordScope (.uncivilConduct false) = false := by decide

end LocalLaw.«四川省».«资阳市».«资阳市文明行为促进条例»
