import Std

/- 《上海市音像制品管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
-/

namespace LocalLaw.«上海市».«上海市音像制品管理条例»

/- 原文
第二十四条　音像复制单位应当保存所复制的音像制品的样品和委托方提供的复制委托书及有关证明文件，保存的期限不少于两年。
-/

/- 复制单位留存义务。复制单位应同时保存复制品样品、复制委托书和相关证明文件，三类材料各至少保存两年。 -/
def meetsRetentionRequirements (sampleYears mandateYears proofYears : Nat) : Prop :=
  2 ≤ sampleYears ∧ 2 ≤ mandateYears ∧ 2 ≤ proofYears

theorem short_proof_retention_fails (sampleYears mandateYears proofYears : Nat)
    (tooShort : proofYears < 2) :
    ¬ meetsRetentionRequirements sampleYears mandateYears proofYears := by
  intro retention
  exact (Nat.not_le_of_gt tooShort) retention.2.2

example : meetsRetentionRequirements 2 3 2 := by
  unfold meetsRetentionRequirements
  decide

example : ¬ meetsRetentionRequirements 2 2 1 := by
  unfold meetsRetentionRequirements
  decide

end LocalLaw.«上海市».«上海市音像制品管理条例»
