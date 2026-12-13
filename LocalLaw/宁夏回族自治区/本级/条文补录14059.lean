import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十条（节选）　在自治区人民代表大会会议期间，代表有权就代表建议、批评和意见办理工作依法向有关承办单位提出询问，或者十人以上联名提出质询。
联名路径人数下限
-/
def check_8ced354526ef_40 : Rule :=
  ⟨"在自治区人民代表大会会议期间，代表有权就代表建议、批评和意见办理工作依法向有关承办单位提出询问，或者十人以上联名提出质询。", .count 10, false⟩
theorem rule_8ced354526ef_40 (e : Evidence) :
    review check_8ced354526ef_40 e = .met ↔ e.scope check_8ced354526ef_40.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_8ced354526ef_40 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_8ced354526ef_40.minimum e.total e.uniqueSigners = true :=
  met_iff check_8ced354526ef_40 e
example : tests check_8ced354526ef_40 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十三条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出撤销由常务委员会任命和批准任命的国家机关工作人员职务的议案。
联名路径人数下限
-/
def check_68a99bfa92ab_23 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，可以向常务委员会提出撤销由常务委员会任命和批准任命的国家机关工作人员职务的议案。", .count 5, false⟩
theorem rule_68a99bfa92ab_23 (e : Evidence) :
    review check_68a99bfa92ab_23 e = .met ↔ e.scope check_68a99bfa92ab_23.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_68a99bfa92ab_23 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_68a99bfa92ab_23.minimum e.total e.uniqueSigners = true :=
  met_iff check_68a99bfa92ab_23 e
example : tests check_68a99bfa92ab_23 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
