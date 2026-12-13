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


/- 《上海市音像制品管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
-/

namespace LocalLaw.«上海市».«本级».«上海市音像制品管理条例».Extra39

/- 原文
第三十九条　本条例所称的音像制品经营许可证，是《音像制品出版许可证》、《音像制品制作许可证》、音像制品类《复制经营许可证》、音像制品类《出版物经营许可证》的统称。
-/

/- 全文。音像制品经营许可证是所列四类证书的统称。 -/
def audiovisualPermitTypes39 (publicationPermit productionPermit audiovisualDuplicationPermit audiovisualDistributionPermit : Bool) : Bool := publicationPermit || productionPermit || audiovisualDuplicationPermit || audiovisualDistributionPermit
theorem audiovisualPermitTypes39Positive : audiovisualPermitTypes39 false false true false = true := rfl
example : audiovisualPermitTypes39 false false true false = true := rfl
example : audiovisualPermitTypes39 false false false false = false := rfl

end LocalLaw.«上海市».«本级».«上海市音像制品管理条例».Extra39
