import Std

/- 《菏泽市牡丹产业发展促进条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-10-10
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市牡丹产业发展促进条例»

/- 原文
第十二条　林业主管部门、农业农村部门应当加强牡丹病虫害综合防控体系建设，建立健全重大病虫害统防统控应对机制，推广生物、物理和其他综合性病虫害防控技术。
牡丹生产经营主体应当科学合理使用农药、肥料，不得使用剧毒、高毒、高残留农药。
-/

/- 重大病虫害统防统控应对机制建设。林业主管部门和农业农村部门均承担建立健全应对机制的职责。 -/
def jointMechanism (forestry agriculture : Bool) : Bool :=
  forestry && agriculture

theorem jointMechanismRequiresBoth (forestry agriculture : Bool) (h : jointMechanism forestry agriculture = true) : forestry = true ∧ agriculture = true := by
  cases forestry <;> cases agriculture <;> simp_all [jointMechanism]

example : jointMechanism true true = true := by decide
example : jointMechanism true false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市牡丹产业发展促进条例»
