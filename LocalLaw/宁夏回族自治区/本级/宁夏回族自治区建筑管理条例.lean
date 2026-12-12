import Std

/- 《宁夏回族自治区建筑管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建筑管理条例»

/- 原文
第十三条　建设单位应当自领取施工许可证之日起三个月内开工。因故不能按期开工的，应当向发证机关申请延期；延期以两次为限，每次不得超过三个月。不开工又不申请延期或超过延期时限的，施工许可证自行废止。
-/

/- 开工期限及延期次数与时长。初始开工期限三个月。依法申请延期，每次最多三个月，最多两次。列表记录已获准的延期月数，模型采用整月。 -/
def TimelyStart (elapsedMonths : Nat) (approvedExtensions : List Nat) : Prop :=
  approvedExtensions.length ≤ 2 ∧
    (∀ months ∈ approvedExtensions, months ≤ 3) ∧
    elapsedMonths ≤ 3 + approvedExtensions.sum

theorem compliant_start_within_nine_months
    {elapsedMonths : Nat} {approvedExtensions : List Nat}
    (h : TimelyStart elapsedMonths approvedExtensions) : elapsedMonths ≤ 9 := by
  rcases h with ⟨count, limits, elapsed⟩
  rcases approvedExtensions with _ | ⟨first, rest⟩
  · simp at elapsed
    omega
  rcases rest with _ | ⟨second, more⟩
  · have bound := limits first (by simp)
    simp at elapsed
    omega
  rcases more with _ | ⟨third, remaining⟩
  · have firstBound := limits first (by simp)
    have secondBound := limits second (by simp)
    simp at elapsed
    omega
  · simp at count

example : TimelyStart 9 [3, 3] := by
  unfold TimelyStart
  simp

example : ¬ TimelyStart 8 [2, 2] := by
  unfold TimelyStart
  simp

example : ¬ TimelyStart 6 [1, 1, 1] := by
  unfold TimelyStart
  simp

/- 原文
第二十三条　禁止倒手转包工程。
建筑工程总承包单位可以将承包工程中的非主体工程发包给具有相应资质条件的分包单位，但是，除总承包合同中约定的分包外，必须经建设单位同意。分包单位不得将分包工程再分包。施工总承包的，建筑工程主体结构的施工必须由总承包单位自行完成。
-/

/- 总承包单位分包非主体工程。非主体工程可以分包给具备相应资质的分包单位。除总承包合同约定的分包外，须经建设单位同意。 -/
def SubcontractAllowed (nonMain qualified inContract ownerConsents : Prop) : Prop :=
  nonMain ∧ qualified ∧ (inContract ∨ ownerConsents)

theorem unlisted_subcontract_needs_owner_consent
    {nonMain qualified inContract ownerConsents : Prop}
    (allowed : SubcontractAllowed nonMain qualified inContract ownerConsents)
    (unlisted : ¬ inContract) : ownerConsents :=
  allowed.2.2.resolve_left unlisted

example : SubcontractAllowed True True True False := by
  unfold SubcontractAllowed
  decide

example : ¬ SubcontractAllowed True True False False := by
  unfold SubcontractAllowed
  decide

example : ¬ SubcontractAllowed False True True True := by
  unfold SubcontractAllowed
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建筑管理条例»
