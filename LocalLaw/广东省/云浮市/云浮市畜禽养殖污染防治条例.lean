import Std

/- 《云浮市畜禽养殖污染防治条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市畜禽养殖污染防治条例»

/- 原文
第三十三条　本条例所称的以上、以下包含本数。
-/

/- 条例所用数值界限。“以上”和“以下”分别表示含本数的下界和上界。 -/
def atOrAbove (value boundary : Nat) : Prop := boundary ≤ value

def atOrBelow (value boundary : Nat) : Prop := value ≤ boundary

theorem bothBoundsIncludeTheStatedNumber (boundary : Nat) :
    atOrAbove boundary boundary ∧ atOrBelow boundary boundary :=
  ⟨Nat.le_refl boundary, Nat.le_refl boundary⟩

example : atOrAbove 8 8 ∧ atOrBelow 8 8 := bothBoundsIncludeTheStatedNumber 8
example : ¬ atOrAbove 7 8 := by unfold atOrAbove; decide
example : ¬ atOrBelow 9 8 := by unfold atOrBelow; decide

end LocalLaw.«广东省».«云浮市».«云浮市畜禽养殖污染防治条例»
