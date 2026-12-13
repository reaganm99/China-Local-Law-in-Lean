import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十九条（节选）　省人民代表大会举行会议的时候，省人民代表大会主席团，省人民代表大会常务委员会，或者十分之一以上的代表联名，可以书面提出对省人民代表大会常务委员会组成人员，省人民代表大会专门委员会成员，省政府组成人员，省高级人民法院院长，省人民检察院检察长的罢免案，由主席团交代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由省人民代表大会下次会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_c00bf9c04d49_49 : Rule :=
  ⟨"省人民代表大会举行会议的时候，省人民代表大会主席团，省人民代表大会常务委员会，或者十分之一以上的代表联名，可以书面提出对省人民代表大会常务委员会组成人员，省人民代表大会专门委员会成员，省政府组成人员，省高级人民法院院长，省人民检察院检察长的罢免案，由主席团交代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由省人民代表大会下次会议根据调查委员会的报告审议决定。", .ratio 1 10, false⟩
theorem rule_c00bf9c04d49_49 (e : Evidence) :
    review check_c00bf9c04d49_49 e = .met ↔ e.scope check_c00bf9c04d49_49.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_c00bf9c04d49_49 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_c00bf9c04d49_49.minimum e.total e.uniqueSigners = true :=
  met_iff check_c00bf9c04d49_49 e
example : tests check_c00bf9c04d49_49 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第八条（节选）　县级以上的地方各级人民代表大会代表十人以上联名，有权提出上一级人民代表大会代表的人选。
联名路径人数下限
-/
def check_edbfb52739d6_8 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表十人以上联名，有权提出上一级人民代表大会代表的人选。", .count 10, false⟩
theorem rule_edbfb52739d6_8 (e : Evidence) :
    review check_edbfb52739d6_8 e = .met ↔ e.scope check_edbfb52739d6_8.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_edbfb52739d6_8 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_edbfb52739d6_8.minimum e.total e.uniqueSigners = true :=
  met_iff check_edbfb52739d6_8 e
example : tests check_edbfb52739d6_8 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十二条（节选）　县级以上的地方各级人民代表大会会议期间，十分之一以上代表书面联名，有权提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
联名路径比例下限
-/
def check_edbfb52739d6_12 : Rule :=
  ⟨"县级以上的地方各级人民代表大会会议期间，十分之一以上代表书面联名，有权提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。", .ratio 1 10, true⟩
theorem rule_edbfb52739d6_12 (e : Evidence) :
    review check_edbfb52739d6_12 e = .met ↔ e.scope check_edbfb52739d6_12.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_edbfb52739d6_12 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_edbfb52739d6_12.minimum e.total e.uniqueSigners = true :=
  met_iff check_edbfb52739d6_12 e
example : tests check_edbfb52739d6_12 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
