import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十五条（节选）　省人大常委会组成人员五分之一以上书面联名，对省人大常委会决定任命、任命或者批准任命的地方国家机关工作人员提出的撤职案，由主任会议决定是否提请省人大常委会会议审议；或者由主任会议提议，经全体会议决定，组织调查委员会，由以后的常务委员会会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_a3d9d05d8c08_45 : Rule :=
  ⟨"省人大常委会组成人员五分之一以上书面联名，对省人大常委会决定任命、任命或者批准任命的地方国家机关工作人员提出的撤职案，由主任会议决定是否提请省人大常委会会议审议；或者由主任会议提议，经全体会议决定，组织调查委员会，由以后的常务委员会会议根据调查委员会的报告审议决定。", .ratio 1 5, true⟩
theorem rule_a3d9d05d8c08_45 (e : Evidence) :
    review check_a3d9d05d8c08_45 e = .met ↔ e.scope check_a3d9d05d8c08_45.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_a3d9d05d8c08_45 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_a3d9d05d8c08_45.minimum e.total e.uniqueSigners = true :=
  met_iff check_a3d9d05d8c08_45 e
example : tests check_a3d9d05d8c08_45 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第八条（节选）　下列国家机关、机构和人员依法可以向省人大常委会提出有关重大事项的议案、报告：（一）省人大常委会主任会议；（二）省人民政府、省监察委员会、省高级人民法院、省人民检察院；（三）省人大专门委员会，受主任会议委托的省人大常委会工作机构、办事机构；（四）省人大常委会组成人员五人以上联名。
联名路径人数下限
-/
def check_3f32698cdd79_8 : Rule :=
  ⟨"下列国家机关、机构和人员依法可以向省人大常委会提出有关重大事项的议案、报告：（一）省人大常委会主任会议；（二）省人民政府、省监察委员会、省高级人民法院、省人民检察院；（三）省人大专门委员会，受主任会议委托的省人大常委会工作机构、办事机构；（四）省人大常委会组成人员五人以上联名。", .count 5, false⟩
theorem rule_3f32698cdd79_8 (e : Evidence) :
    review check_3f32698cdd79_8 e = .met ↔ e.scope check_3f32698cdd79_8.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3f32698cdd79_8 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3f32698cdd79_8.minimum e.total e.uniqueSigners = true :=
  met_iff check_3f32698cdd79_8 e
example : tests check_3f32698cdd79_8 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十六条（节选）　省人民代表大会常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长和省人民检察院检察长的人选，由主席团提名或者由代表三十人以上书面联名提出。
联名路径人数下限
-/
def check_f58f26040028_46 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长和省人民检察院检察长的人选，由主席团提名或者由代表三十人以上书面联名提出。", .count 30, true⟩
theorem rule_f58f26040028_46 (e : Evidence) :
    review check_f58f26040028_46 e = .met ↔ e.scope check_f58f26040028_46.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f58f26040028_46 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f58f26040028_46.minimum e.total e.uniqueSigners = true :=
  met_iff check_f58f26040028_46 e
example : tests check_f58f26040028_46 31 30 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
