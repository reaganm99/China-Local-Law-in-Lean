import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第七条（节选）　市人民政府、市中级人民法院、市人民检察院、常委会组成人员五人以上联名、专门委员会、工作委员会、各区（县）人民代表大会常务委员会可以向常委会提出由常委会举行听证会的动议，由常委会主任会议（以下简称主任会议）决定是否举行听证会，或者先交有关的专门委员会、工作委员会研究并提出意见后，再决定是否举行听证会。
联名路径人数下限
-/
def check_273e78f1c4f8_7 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院、常委会组成人员五人以上联名、专门委员会、工作委员会、各区（县）人民代表大会常务委员会可以向常委会提出由常委会举行听证会的动议，由常委会主任会议（以下简称主任会议）决定是否举行听证会，或者先交有关的专门委员会、工作委员会研究并提出意见后，再决定是否举行听证会。", .count 5, false⟩
theorem rule_273e78f1c4f8_7 (e : Evidence) :
    review check_273e78f1c4f8_7 e = .met ↔ e.scope check_273e78f1c4f8_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_273e78f1c4f8_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_273e78f1c4f8_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_273e78f1c4f8_7 e
example : tests check_273e78f1c4f8_7 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十三条（节选）　常务委员会组成人员五人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，或者先委托有关工作委员会进行初步审查，再由主任会议决定是否提请常务委员会会议审议。
联名路径人数下限
-/
def check_bc010170df86_23 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，对列入会议议程的议案以及决议、决定草案可以在表决前提出书面修正案，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，或者先委托有关工作委员会进行初步审查，再由主任会议决定是否提请常务委员会会议审议。", .count 5, false⟩
theorem rule_bc010170df86_23 (e : Evidence) :
    review check_bc010170df86_23 e = .met ↔ e.scope check_bc010170df86_23.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_bc010170df86_23 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_bc010170df86_23.minimum e.total e.uniqueSigners = true :=
  met_iff check_bc010170df86_23 e
example : tests check_bc010170df86_23 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
