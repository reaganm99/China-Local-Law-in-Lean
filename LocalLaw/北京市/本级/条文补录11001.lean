import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十五条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案，由主任会议决定是否列入常务委员会会议议程，或者先交有关的专门委员会审议、常务委员会有关工作机构研究，提出是否列入会议议程的意见，再决定是否列入常务委员会会议议程；不列入常务委员会会议议程的，应当向常务委员会会议报告，或者向提议案人说明。
联名路径人数下限
-/
def check_69b9fa6a7fff_15 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案，由主任会议决定是否列入常务委员会会议议程，或者先交有关的专门委员会审议、常务委员会有关工作机构研究，提出是否列入会议议程的意见，再决定是否列入常务委员会会议议程；不列入常务委员会会议议程的，应当向常务委员会会议报告，或者向提议案人说明。", .count 5, false⟩
theorem rule_69b9fa6a7fff_15 (e : Evidence) :
    review check_69b9fa6a7fff_15 e = .met ↔ e.scope check_69b9fa6a7fff_15.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_69b9fa6a7fff_15 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_69b9fa6a7fff_15.minimum e.total e.uniqueSigners = true :=
  met_iff check_69b9fa6a7fff_15 e
example : tests check_69b9fa6a7fff_15 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十八条（节选）　常务委员会组成人员五人以上联名提出的对市人民政府重大建设项目决定的议案，由主任会议决定是否提请常务委员会会议讨论、决定；或者先交有关专门委员会或者常务委员会有关工作机构进行初步审查，提出报告，再由主任会议决定是否提请常务委员会会议讨论、决定。
联名路径人数下限
-/
def check_c1a93b6a9d2c_38 : Rule :=
  ⟨"常务委员会组成人员五人以上联名提出的对市人民政府重大建设项目决定的议案，由主任会议决定是否提请常务委员会会议讨论、决定；或者先交有关专门委员会或者常务委员会有关工作机构进行初步审查，提出报告，再由主任会议决定是否提请常务委员会会议讨论、决定。", .count 5, false⟩
theorem rule_c1a93b6a9d2c_38 (e : Evidence) :
    review check_c1a93b6a9d2c_38 e = .met ↔ e.scope check_c1a93b6a9d2c_38.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_c1a93b6a9d2c_38 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_c1a93b6a9d2c_38.minimum e.total e.uniqueSigners = true :=
  met_iff check_c1a93b6a9d2c_38 e
example : tests check_c1a93b6a9d2c_38 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
