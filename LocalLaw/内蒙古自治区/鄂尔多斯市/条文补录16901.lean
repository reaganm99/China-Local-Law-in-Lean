import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十条（节选）　公安机关应当履行下列消防安全职责：（一）依法查处职权范围内的消防违法行为；（二）负责火灾扑救和应急救援现场治安秩序以及周边道路的交通管制、指挥、疏导工作；
按共同前提逐项核对前两项归属
-/
def check_15495d608bd7_10 : Rule :=
  ⟨"公安机关应当履行下列消防安全职责", .member, "依法查处职权范围内的消防违法行为", "负责火灾扑救和应急救援现场治安秩序以及周边道路的交通管制、指挥、疏导工作"⟩
theorem rule_15495d608bd7_10 (e : Evidence) (i : Position) :
    review check_15495d608bd7_10 e i = .listed ↔
    e.applies check_15495d608bd7_10 i (words check_15495d608bd7_10 i) = .yes ∧
    e.fact check_15495d608bd7_10 i (words check_15495d608bd7_10 i) = .yes :=
  positive_iff check_15495d608bd7_10 e i
example : tests check_15495d608bd7_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
