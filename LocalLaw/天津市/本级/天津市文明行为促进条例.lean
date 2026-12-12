import Std

/-
《天津市文明行为促进条例》 · 2019年3月29日通过，2026年11月27日修正
https://www.tjftz.gov.cn/contents/7221/383822.html
-/

namespace LocalLaw.«天津市».«文明行为»

/- 原文 · 第五十八条
第五十八条　在公共场所组织或者开展娱乐、健身等活动，使用音响器材，音量过大干扰他人正常生活的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。构成违反治安管理行为的，由公安机关依法处理。
-/

/- 第五十八条。假定公共场所、活动类型、音响扰民、责令改正后拒不改正等
均已认定。条文用“可以”，这里只判断选择罚款时的通常幅度，不预测裁量。
不处理警告、治安管理、从轻、减免等问题。所有金额均限定为整数元。 -/
inductive Actor where
  | individual
  | organization

def soundFine (actor : Actor) (yuan : Nat) : Prop :=
  match actor with
  | .individual => 200 ≤ yuan ∧ yuan ≤ 1000
  | .organization => 2000 ≤ yuan ∧ yuan ≤ 20000

theorem minimumGap (person org : Nat)
    (hp : soundFine .individual person) (ho : soundFine .organization org) :
    person + 1000 ≤ org := by
  unfold soundFine at hp ho
  omega

example : soundFine .individual 1000 ∧ soundFine .organization 2000 ∧
    1000 + 1000 = (2000 : Nat) := by
  simp [soundFine]

/- 原文 · 第七十三条
第七十三条　制造、销售违反法律法规或者违背公序良俗的丧葬用品的，由民政部门会同市场监管部门责令改正，没收违法所得；没有违法所得或者违法所得不足十万元的，处三万元以上二十万元以下罚款；违法所得十万元以上的，处违法所得二倍以上五倍以下罚款。
-/

/- 第七十三条。以制造、销售违反法律法规或者违背公序良俗的丧葬用品为前提。
gain 是已认定的违法所得（无所得记零），不含另行没收的计算，也不等同于销售额。 -/
def funeralFine (gain yuan : Nat) : Prop :=
  if gain < 100000 then 30000 ≤ yuan ∧ yuan ≤ 200000
  else 2 * gain ≤ yuan ∧ yuan ≤ 5 * gain

theorem sharedBoundary (low high yuan : Nat) (hl : low < 100000) (hh : 100000 ≤ high) :
    (funeralFine low yuan ∧ funeralFine high yuan) ↔ high = 100000 ∧ yuan = 200000 := by
  simp only [funeralFine, if_pos hl, if_neg (Nat.not_lt.mpr hh)]
  omega

example : funeralFine 99999 200000 ∧ funeralFine 100000 200000 ∧
    ¬ funeralFine 100001 200000 := by simp [funeralFine]

end LocalLaw.«天津市».«文明行为»
