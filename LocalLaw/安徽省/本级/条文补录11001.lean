import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十三条（节选）　县级以上的地方各级人民代表大会十分之一以上代表书面联名，可以提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
联名路径比例下限
-/
def check_18ed021294cb_13 : Rule :=
  ⟨"县级以上的地方各级人民代表大会十分之一以上代表书面联名，可以提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。", .ratio 1 10, true⟩
theorem rule_18ed021294cb_13 (e : Evidence) :
    review check_18ed021294cb_13 e = .met ↔ e.scope check_18ed021294cb_13.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_18ed021294cb_13 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_18ed021294cb_13.minimum e.total e.uniqueSigners = true :=
  met_iff check_18ed021294cb_13 e
example : tests check_18ed021294cb_13 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
