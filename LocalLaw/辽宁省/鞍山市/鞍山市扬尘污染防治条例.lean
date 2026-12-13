import Std

/- 《鞍山市扬尘污染防治条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市扬尘污染防治条例»

/- 原文
第二十二条　建（构）筑物拆除施工，除遵守本条例第二十一条规定外，还应当遵守下列防尘规定：
（一）拆除房屋或者进行房屋爆破，应当对被拆除或者被爆破的房屋采取洒水或者喷淋等防尘措施；人工拆除房屋时，实行洒水或者喷淋措施可能导致房屋结构疏松而危及施工人员安全的除外；
（二）建筑垃圾应当集中堆放，不得在工地围挡外堆放；建筑垃圾清运、装卸作业时应当采取洒水、喷淋等抑尘措施。
-/

/- 第二项的拆除施工建筑垃圾管理。拆除施工建筑垃圾集中堆放且不得放到工地围挡外，清运或装卸时采取抑尘措施。 -/
def meetsDemolitionWasteRequirements
    (centralized outsideBarrier transporting loadingOrUnloading suppressed : Bool) : Bool :=
  centralized && !outsideBarrier &&
    (!(transporting || loadingOrUnloading) || suppressed)

theorem handling_without_suppression_fails
    (centralized outsideBarrier transporting loadingOrUnloading : Bool)
    (h : (transporting || loadingOrUnloading) = true) :
    meetsDemolitionWasteRequirements centralized outsideBarrier transporting
      loadingOrUnloading false = false := by
  unfold meetsDemolitionWasteRequirements
  rw [h]
  simp

example : meetsDemolitionWasteRequirements true false true false true = true := by rfl
example : meetsDemolitionWasteRequirements true false false true false = false := by rfl
example : meetsDemolitionWasteRequirements true true false false false = false := by rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市扬尘污染防治条例»


/- 《鞍山市扬尘污染防治条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市扬尘污染防治条例».Extra4

/- 原文
第四条　扬尘污染防治遵循政府主导、污染者负责、部门监管、属地管理、防治结合、协同控制、公众参与的原则。
-/

/- 扬尘污染防治原则。防治工作遵循政府主导、污染者负责、部门监管、属地管理、防治结合、协同控制和公众参与。 -/
def dustControlPrinciples (governmentLead polluterResponsible agencyOversight territorialManagement
    preventionAndControl coordinatedControl publicParticipation : Bool) : Bool :=
  governmentLead && polluterResponsible && agencyOversight && territorialManagement &&
    preventionAndControl && coordinatedControl && publicParticipation

theorem polluterResponsibilityIsRequired (polluter : Bool) :
    dustControlPrinciples true polluter true true true true true = polluter := by
  cases polluter <;> rfl

example : dustControlPrinciples true true true true true true true = true := by decide
example : dustControlPrinciples true true true true true true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市扬尘污染防治条例».Extra4
