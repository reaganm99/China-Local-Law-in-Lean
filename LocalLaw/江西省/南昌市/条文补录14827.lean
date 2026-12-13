import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十条（节选）　市人民代表大会常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长的人选，由主席团或者代表20人以上书面联名提出。
联名路径人数下限
-/
def check_04048ecbfdd0_40 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长的人选，由主席团或者代表20人以上书面联名提出。", .count 20, true⟩
theorem rule_04048ecbfdd0_40 (e : Evidence) :
    review check_04048ecbfdd0_40 e = .met ↔ e.scope check_04048ecbfdd0_40.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_04048ecbfdd0_40 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_04048ecbfdd0_40.minimum e.total e.uniqueSigners = true :=
  met_iff check_04048ecbfdd0_40 e
example : tests check_04048ecbfdd0_40 21 20 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十条（节选）　市人民代表大会举行会议的时候，主席团、常务委员会，或者十分之一以上的代表联名，可以书面提出对市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员、市人民政府组成人员、市中级人民法院院长、市人民检察院检察长的罢免案，由主席团交各代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。
联名路径比例下限
-/
def check_04048ecbfdd0_50 : Rule :=
  ⟨"市人民代表大会举行会议的时候，主席团、常务委员会，或者十分之一以上的代表联名，可以书面提出对市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员、市人民政府组成人员、市中级人民法院院长、市人民检察院检察长的罢免案，由主席团交各代表团审议后，提请大会全体会议表决，或者由主席团提出建议，经大会全体会议决定，组织调查委员会进行调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。", .ratio 1 10, false⟩
theorem rule_04048ecbfdd0_50 (e : Evidence) :
    review check_04048ecbfdd0_50 e = .met ↔ e.scope check_04048ecbfdd0_50.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_04048ecbfdd0_50 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_04048ecbfdd0_50.minimum e.total e.uniqueSigners = true :=
  met_iff check_04048ecbfdd0_50 e
example : tests check_04048ecbfdd0_50 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十七条（节选）　市人民代表大会会议期间，代表10人以上联名，可以书面提出对市人民政府及所属部门和市中级人民法院、市人民检察院的质询案。
联名路径人数下限
-/
def check_04048ecbfdd0_57 : Rule :=
  ⟨"市人民代表大会会议期间，代表10人以上联名，可以书面提出对市人民政府及所属部门和市中级人民法院、市人民检察院的质询案。", .count 10, false⟩
theorem rule_04048ecbfdd0_57 (e : Evidence) :
    review check_04048ecbfdd0_57 e = .met ↔ e.scope check_04048ecbfdd0_57.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_04048ecbfdd0_57 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_04048ecbfdd0_57.minimum e.total e.uniqueSigners = true :=
  met_iff check_04048ecbfdd0_57 e
example : tests check_04048ecbfdd0_57 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十九条（节选）　市人民代表大会代表10人以上联名，可以向市人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关的专门委员会审议，提出是否列入大会会议议程的意见，再由主席团决定是否列入会议议程。
联名路径人数下限
-/
def check_3147a4f1ca12_19 : Rule :=
  ⟨"市人民代表大会代表10人以上联名，可以向市人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关的专门委员会审议，提出是否列入大会会议议程的意见，再由主席团决定是否列入会议议程。", .count 10, false⟩
theorem rule_3147a4f1ca12_19 (e : Evidence) :
    review check_3147a4f1ca12_19 e = .met ↔ e.scope check_3147a4f1ca12_19.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3147a4f1ca12_19 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3147a4f1ca12_19.minimum e.total e.uniqueSigners = true :=
  met_iff check_3147a4f1ca12_19 e
example : tests check_3147a4f1ca12_19 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十条（节选）　常务委员会组成人员5人以上联名，可以向市人民代表大会常务委员会提出法规案，由主任会议决定是否列入常务委员会会议议程，或者先交有关专门委员会审议，提出是否列入常务委员会会议议程的意见，再决定是否列入常务委员会会议议程。
联名路径人数下限
-/
def check_3147a4f1ca12_30 : Rule :=
  ⟨"常务委员会组成人员5人以上联名，可以向市人民代表大会常务委员会提出法规案，由主任会议决定是否列入常务委员会会议议程，或者先交有关专门委员会审议，提出是否列入常务委员会会议议程的意见，再决定是否列入常务委员会会议议程。", .count 5, false⟩
theorem rule_3147a4f1ca12_30 (e : Evidence) :
    review check_3147a4f1ca12_30 e = .met ↔ e.scope check_3147a4f1ca12_30.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3147a4f1ca12_30 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3147a4f1ca12_30.minimum e.total e.uniqueSigners = true :=
  met_iff check_3147a4f1ca12_30 e
example : tests check_3147a4f1ca12_30 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十七条（节选）　市人民代表大会专门委员会或者常务委员会组成人员5人以上联名，可以在法规草案表决稿交付全体会议表决前，书面提出对表决稿的修正案，由主任会议决定是否提请常务委员会会议审议。
联名路径人数下限
-/
def check_3147a4f1ca12_47 : Rule :=
  ⟨"市人民代表大会专门委员会或者常务委员会组成人员5人以上联名，可以在法规草案表决稿交付全体会议表决前，书面提出对表决稿的修正案，由主任会议决定是否提请常务委员会会议审议。", .count 5, false⟩
theorem rule_3147a4f1ca12_47 (e : Evidence) :
    review check_3147a4f1ca12_47 e = .met ↔ e.scope check_3147a4f1ca12_47.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3147a4f1ca12_47 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3147a4f1ca12_47.minimum e.total e.uniqueSigners = true :=
  met_iff check_3147a4f1ca12_47 e
example : tests check_3147a4f1ca12_47 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
