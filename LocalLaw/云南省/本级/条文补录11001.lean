import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第五条（节选）　代表资格审查委员会组成人员人选应当是省人大常委会组成人员；（五）省人大常委会主任会议或者五分之一以上的常委会组成人员书面联名，可以向省人大常委会提议组织关于特定问题的调查委员会，由省人大常委会全体会议决定。
联名路径比例下限
-/
def check_07c036b9f43e_5 : Rule :=
  ⟨"代表资格审查委员会组成人员人选应当是省人大常委会组成人员；（五）省人大常委会主任会议或者五分之一以上的常委会组成人员书面联名，可以向省人大常委会提议组织关于特定问题的调查委员会，由省人大常委会全体会议决定。", .ratio 1 5, true⟩
theorem rule_07c036b9f43e_5 (e : Evidence) :
    review check_07c036b9f43e_5 e = .met ↔ e.scope check_07c036b9f43e_5.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_07c036b9f43e_5 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_07c036b9f43e_5.minimum e.total e.uniqueSigners = true :=
  met_iff check_07c036b9f43e_5 e
example : tests check_07c036b9f43e_5 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十九条（节选）　调查委员会由主任会议提议组织的，直接提请常务委员会审议；由五分之一以上的常务委员会组成人员书面联名提议组织的，由主任会议决定提请常务委员会审议，或者先交有关委员会提出意见再决定提请常务委员会审议。
联名路径比例下限
-/
def check_3bc990566fe4_59 : Rule :=
  ⟨"调查委员会由主任会议提议组织的，直接提请常务委员会审议；由五分之一以上的常务委员会组成人员书面联名提议组织的，由主任会议决定提请常务委员会审议，或者先交有关委员会提出意见再决定提请常务委员会审议。", .ratio 1 5, true⟩
theorem rule_3bc990566fe4_59 (e : Evidence) :
    review check_3bc990566fe4_59 e = .met ↔ e.scope check_3bc990566fe4_59.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_3bc990566fe4_59 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_3bc990566fe4_59.minimum e.total e.uniqueSigners = true :=
  met_iff check_3bc990566fe4_59 e
example : tests check_3bc990566fe4_59 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
