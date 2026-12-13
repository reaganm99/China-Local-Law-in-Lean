import Std

/- 《宁德市饮用水水源地保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市饮用水水源地保护条例»

/- 原文
第三条　饮用水水源地保护坚持科学规划、保护优先、防治结合、公众参与、损害担责、确保安全的原则。
-/

/- 保护原则。以六项原则均纳入为原则完整性检查 -/
def sourceProtectionPrinciples (scientificPlanning protectionFirst preventionAndControl
    participation liability safety : Bool) : Bool :=
  scientificPlanning && protectionFirst && preventionAndControl &&
    participation && liability && safety

theorem noCompletenessWithoutParticipation (planning priority prevention liability safety : Bool) :
    sourceProtectionPrinciples planning priority prevention false liability safety = false := by
  simp [sourceProtectionPrinciples]

example : sourceProtectionPrinciples true true true true true true = true := by decide
example : sourceProtectionPrinciples true true true true false true = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市饮用水水源地保护条例»
