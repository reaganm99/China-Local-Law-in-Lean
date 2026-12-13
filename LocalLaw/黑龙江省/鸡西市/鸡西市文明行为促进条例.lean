import Std

/- 《鸡西市文明行为促进条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2023-06-29，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例»

/- 原文
第十一条　[国家机关及其工作人员在依法履职过程中应当文明执法、文明办事、文明服务。]{.mark}
[窗口服务单位应当加强文明行为引导工作，窗口服务单位工作人员应当在文明行为促进工作中发挥引领示范作用，提高服务质量，树立文明形象。]{.mark}
[有关部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作。]{.mark}
-/

/- 第三款。按有关部门、受聘岗位及协助事项限定本款授权。 -/
inductive VolunteerRole where
  | assistant | supervisor | other
  deriving DecidableEq
inductive SupportTask where
  | education | publicOrder | stopUncivil | correctUncivil | other
  deriving DecidableEq

def hiringCovered (relevantDepartment : Bool) (role : VolunteerRole)
    (task : SupportTask) : Prop :=
  relevantDepartment = true ∧
    (role = .assistant ∨ role = .supervisor) ∧
    (task = .education ∨ task = .publicOrder ∨ task = .stopUncivil ∨ task = .correctUncivil)

theorem supervisorHiringRequiresRelevantDepartment (agency : Bool)
    (h : hiringCovered agency .supervisor .publicOrder) : agency = true :=
  h.1

example : hiringCovered true .supervisor .publicOrder := by
  unfold hiringCovered
  decide
example : ¬ hiringCovered true .supervisor .other := by
  unfold hiringCovered
  decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例»
