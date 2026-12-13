import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十二条（节选）　市人民代表大会会议期间，市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上代表联名，可以向市人民代表大会提出属于本级人民代表大会职权范围内的地方性法规案。
联名路径人数下限
-/
def check_e5f148387d01_12 : Rule :=
  ⟨"市人民代表大会会议期间，市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上代表联名，可以向市人民代表大会提出属于本级人民代表大会职权范围内的地方性法规案。", .count 10, false⟩
theorem rule_e5f148387d01_12 (e : Evidence) :
    review check_e5f148387d01_12 e = .met ↔ e.scope check_e5f148387d01_12.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_e5f148387d01_12 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_e5f148387d01_12.minimum e.total e.uniqueSigners = true :=
  met_iff check_e5f148387d01_12 e
example : tests check_e5f148387d01_12 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
