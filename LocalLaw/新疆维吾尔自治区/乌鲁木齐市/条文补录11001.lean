import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第三条（节选）　本办法所称代表议案处理，是指市人民代表大会十名以上的代表联名，向市人民代表大会提出属于市人民代表大会及其常务委员会职权范围内的议事原案，交由人大各专门委员会和有关机关、组织进行处理。
联名路径人数下限
-/
def check_6c0ccca11d67_3 : Rule :=
  ⟨"本办法所称代表议案处理，是指市人民代表大会十名以上的代表联名，向市人民代表大会提出属于市人民代表大会及其常务委员会职权范围内的议事原案，交由人大各专门委员会和有关机关、组织进行处理。", .count 10, false⟩
theorem rule_6c0ccca11d67_3 (e : Evidence) :
    review check_6c0ccca11d67_3 e = .met ↔ e.scope check_6c0ccca11d67_3.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6c0ccca11d67_3 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6c0ccca11d67_3.minimum e.total e.uniqueSigners = true :=
  met_iff check_6c0ccca11d67_3 e
example : tests check_6c0ccca11d67_3 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
