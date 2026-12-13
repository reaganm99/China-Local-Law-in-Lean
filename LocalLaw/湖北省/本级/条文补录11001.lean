import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十九条（节选）　下列单位和人员可以向常委会提出属于常委会职权范围内的议案：（一）主任会议；（二）省人民政府、省高级人民法院、省人民检察院；（三）省人大各专门委员会；（四）常委会组成人员五人以上联名。
联名路径人数下限
-/
def check_38997af1f283_19 : Rule :=
  ⟨"下列单位和人员可以向常委会提出属于常委会职权范围内的议案：（一）主任会议；（二）省人民政府、省高级人民法院、省人民检察院；（三）省人大各专门委员会；（四）常委会组成人员五人以上联名。", .count 5, false⟩
theorem rule_38997af1f283_19 (e : Evidence) :
    review check_38997af1f283_19 e = .met ↔ e.scope check_38997af1f283_19.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_38997af1f283_19 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_38997af1f283_19.minimum e.total e.uniqueSigners = true :=
  met_iff check_38997af1f283_19 e
example : tests check_38997af1f283_19 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十条（节选）　主任会议或者常委会五分之一以上组成人员联名，可以向常委会书面提出对本省的全国人大代表的罢免案和对常委会任命的国家机关工作人员的撤职案。
联名路径比例下限
-/
def check_38997af1f283_40 : Rule :=
  ⟨"主任会议或者常委会五分之一以上组成人员联名，可以向常委会书面提出对本省的全国人大代表的罢免案和对常委会任命的国家机关工作人员的撤职案。", .ratio 1 5, false⟩
theorem rule_38997af1f283_40 (e : Evidence) :
    review check_38997af1f283_40 e = .met ↔ e.scope check_38997af1f283_40.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_38997af1f283_40 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_38997af1f283_40.minimum e.total e.uniqueSigners = true :=
  met_iff check_38997af1f283_40 e
example : tests check_38997af1f283_40 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十一条（节选）　主席团或者十分之一以上的代表书面联名，可以向省人民代表大会提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
联名路径比例下限
-/
def check_84590a6880d3_61 : Rule :=
  ⟨"主席团或者十分之一以上的代表书面联名，可以向省人民代表大会提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。", .ratio 1 10, true⟩
theorem rule_84590a6880d3_61 (e : Evidence) :
    review check_84590a6880d3_61 e = .met ↔ e.scope check_84590a6880d3_61.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_84590a6880d3_61 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_84590a6880d3_61.minimum e.total e.uniqueSigners = true :=
  met_iff check_84590a6880d3_61 e
example : tests check_84590a6880d3_61 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十二条（节选）　在本级人民代表大会闭会期间，根据本级人民政府、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以决定撤销本级人民政府个别副职领导人员和由本级人大常委会任命的本级人民政府其他组成人员的职务。
联名路径比例下限
-/
def check_6d0701d9bc1f_12 : Rule :=
  ⟨"在本级人民代表大会闭会期间，根据本级人民政府、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以决定撤销本级人民政府个别副职领导人员和由本级人大常委会任命的本级人民政府其他组成人员的职务。", .ratio 1 5, true⟩
theorem rule_6d0701d9bc1f_12 (e : Evidence) :
    review check_6d0701d9bc1f_12 e = .met ↔ e.scope check_6d0701d9bc1f_12.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6d0701d9bc1f_12 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6d0701d9bc1f_12.minimum e.total e.uniqueSigners = true :=
  met_iff check_6d0701d9bc1f_12 e
example : tests check_6d0701d9bc1f_12 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十六条（节选）　在本级人民代表大会闭会期间，根据本级监察委员会、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的监察委员会副主任、委员的职务。
联名路径比例下限
-/
def check_6d0701d9bc1f_16 : Rule :=
  ⟨"在本级人民代表大会闭会期间，根据本级监察委员会、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的监察委员会副主任、委员的职务。", .ratio 1 5, true⟩
theorem rule_6d0701d9bc1f_16 (e : Evidence) :
    review check_6d0701d9bc1f_16 e = .met ↔ e.scope check_6d0701d9bc1f_16.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6d0701d9bc1f_16 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6d0701d9bc1f_16.minimum e.total e.uniqueSigners = true :=
  met_iff check_6d0701d9bc1f_16 e
example : tests check_6d0701d9bc1f_16 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十一条（节选）　在本级人民代表大会闭会期间，根据本级人民法院、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的人民法院副院长、审判委员会委员、庭长、副庭长、审判员的职务。
联名路径比例下限
-/
def check_6d0701d9bc1f_21 : Rule :=
  ⟨"在本级人民代表大会闭会期间，根据本级人民法院、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的人民法院副院长、审判委员会委员、庭长、副庭长、审判员的职务。", .ratio 1 5, true⟩
theorem rule_6d0701d9bc1f_21 (e : Evidence) :
    review check_6d0701d9bc1f_21 e = .met ↔ e.scope check_6d0701d9bc1f_21.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6d0701d9bc1f_21 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6d0701d9bc1f_21.minimum e.total e.uniqueSigners = true :=
  met_iff check_6d0701d9bc1f_21 e
example : tests check_6d0701d9bc1f_21 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十六条（节选）　在本级人民代表大会闭会期间，根据本级人民检察院、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的人民检察院副检察长、检察委员会委员、检察员的职务。
联名路径比例下限
-/
def check_6d0701d9bc1f_26 : Rule :=
  ⟨"在本级人民代表大会闭会期间，根据本级人民检察院、主任会议或者人大常委会五分之一以上组成人员书面联名依法提出的撤职案，可以撤销由本级人大常委会任命的人民检察院副检察长、检察委员会委员、检察员的职务。", .ratio 1 5, true⟩
theorem rule_6d0701d9bc1f_26 (e : Evidence) :
    review check_6d0701d9bc1f_26 e = .met ↔ e.scope check_6d0701d9bc1f_26.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6d0701d9bc1f_26 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6d0701d9bc1f_26.minimum e.total e.uniqueSigners = true :=
  met_iff check_6d0701d9bc1f_26 e
example : tests check_6d0701d9bc1f_26 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十八条（节选）　人大常委会五分之一以上的组成人员书面联名依法提出的撤职案，由主任会议决定是否提请人大常委会会议审议；或者由主任会议提议，经全体会议决定，组织调查委员会，由以后的人大常委会会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_6d0701d9bc1f_38 : Rule :=
  ⟨"人大常委会五分之一以上的组成人员书面联名依法提出的撤职案，由主任会议决定是否提请人大常委会会议审议；或者由主任会议提议，经全体会议决定，组织调查委员会，由以后的人大常委会会议根据调查委员会的报告审议决定。", .ratio 1 5, true⟩
theorem rule_6d0701d9bc1f_38 (e : Evidence) :
    review check_6d0701d9bc1f_38 e = .met ↔ e.scope check_6d0701d9bc1f_38.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_6d0701d9bc1f_38 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_6d0701d9bc1f_38.minimum e.total e.uniqueSigners = true :=
  met_iff check_6d0701d9bc1f_38 e
example : tests check_6d0701d9bc1f_38 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十二条（节选）　县级以上的地方各级人民代表大会十分之一以上代表联名，有权依法提议组织关于特定问题的调查委员会。
联名路径比例下限
-/
def check_8ce4bcdbcd26_22 : Rule :=
  ⟨"县级以上的地方各级人民代表大会十分之一以上代表联名，有权依法提议组织关于特定问题的调查委员会。", .ratio 1 10, false⟩
theorem rule_8ce4bcdbcd26_22 (e : Evidence) :
    review check_8ce4bcdbcd26_22 e = .met ↔ e.scope check_8ce4bcdbcd26_22.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_8ce4bcdbcd26_22 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_8ce4bcdbcd26_22.minimum e.total e.uniqueSigners = true :=
  met_iff check_8ce4bcdbcd26_22 e
example : tests check_8ce4bcdbcd26_22 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第三十八条（节选）　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以以书面形式向村民委员会和乡镇人民政府提出罢免村民委员会成员的要求，并说明要求罢免的理由。
联名路径比例下限
-/
def check_1fce0984abe0_38 : Rule :=
  ⟨"本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以以书面形式向村民委员会和乡镇人民政府提出罢免村民委员会成员的要求，并说明要求罢免的理由。", .ratio 1 3, false⟩
theorem rule_1fce0984abe0_38 (e : Evidence) :
    review check_1fce0984abe0_38 e = .met ↔ e.scope check_1fce0984abe0_38.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_1fce0984abe0_38 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_1fce0984abe0_38.minimum e.total e.uniqueSigners = true :=
  met_iff check_1fce0984abe0_38 e
example : tests check_1fce0984abe0_38 3 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
