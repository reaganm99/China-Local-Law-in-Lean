import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十五条（节选）　市人民代表大会举行会议时，主席团、常务委员会，或者十分之一以上的市人大代表联名，可以书面提出对常务委员会组成人员、市人民政府市长和副市长、市中级人民法院院长、市人民检察院检察长的罢免案，由主席团交各代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_6dfd6f3d15ff_55 : Rule :=
  ⟨"市人民代表大会举行会议时，主席团、常务委员会，或者十分之一以上的市人大代表联名，可以书面提出对常务委员会组成人员、市人民政府市长和副市长、市中级人民法院院长、市人民检察院检察长的罢免案，由主席团交各代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。", .ratio 1 10, false⟩
theorem rule_6dfd6f3d15ff_55 (e : Evidence) :
    review check_6dfd6f3d15ff_55 e = .met ↔ e.scope check_6dfd6f3d15ff_55.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6dfd6f3d15ff_55 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6dfd6f3d15ff_55.minimum e.total e.uniqueSigners = true :=
  met_iff check_6dfd6f3d15ff_55 e
example : tests check_6dfd6f3d15ff_55 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十七条（节选）　主席团或者十分之一以上市人大代表书面联名，可以提议组织调查委员会，由主席团提请大会全体会议决定。
联名路径比例下限
-/
def check_6dfd6f3d15ff_67 : Rule :=
  ⟨"主席团或者十分之一以上市人大代表书面联名，可以提议组织调查委员会，由主席团提请大会全体会议决定。", .ratio 1 10, true⟩
theorem rule_6dfd6f3d15ff_67 (e : Evidence) :
    review check_6dfd6f3d15ff_67 e = .met ↔ e.scope check_6dfd6f3d15ff_67.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6dfd6f3d15ff_67 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6dfd6f3d15ff_67.minimum e.total e.uniqueSigners = true :=
  met_iff check_6dfd6f3d15ff_67 e
example : tests check_6dfd6f3d15ff_67 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
