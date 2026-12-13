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


/- 《云浮市畜禽养殖污染防治条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市畜禽养殖污染防治条例».Extra23

/- 原文
第二十三条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照国家和省有关动物防疫的规定进行无害化处理，不得随意处置。
-/

/- 第二十三条，病害畜禽养殖废弃物的处置义务。对属于本条的废弃物，处置须符合国家及省有关动物防疫规定的无害化要求，并且不得随意处置。具体法定要求由外部规范确定。 -/
def article23Complies (covered treatedAsRequired arbitrarilyDisposed : Bool) : Prop :=
  covered = true → treatedAsRequired = true ∧ arbitrarilyDisposed = false

theorem article23_review_iff (treatedAsRequired arbitrarilyDisposed : Bool) :
    article23Complies true treatedAsRequired arbitrarilyDisposed ↔
      treatedAsRequired = true ∧ arbitrarilyDisposed = false := by
  simp [article23Complies]

example : article23Complies true true false := by
  exact (article23_review_iff true false).mpr ⟨rfl, rfl⟩

example : ¬ article23Complies true false false := by
  intro h
  cases (article23_review_iff false false).mp h |>.1

example : ¬ article23Complies true true true := by
  intro h
  cases (article23_review_iff true true).mp h |>.2

end LocalLaw.«广东省».«云浮市».«云浮市畜禽养殖污染防治条例».Extra23
