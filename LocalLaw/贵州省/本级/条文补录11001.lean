import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十八条（节选）　地方各级人民代表大会代表五分之一以上联名，可以书面向本级人民代表大会常务委员会或者主席团提议临时召集本级人民代表大会会议，由主任会议或者乡、民族乡、镇的人民代表大会主席、副主席提请本级人民代表大会常务委员会或者主席团全体会议审议决定。
联名路径比例下限
-/
def check_e614d2d8eabb_28 : Rule :=
  ⟨"地方各级人民代表大会代表五分之一以上联名，可以书面向本级人民代表大会常务委员会或者主席团提议临时召集本级人民代表大会会议，由主任会议或者乡、民族乡、镇的人民代表大会主席、副主席提请本级人民代表大会常务委员会或者主席团全体会议审议决定。", .ratio 1 5, false⟩
theorem rule_e614d2d8eabb_28 (e : Evidence) :
    review check_e614d2d8eabb_28 e = .met ↔ e.scope check_e614d2d8eabb_28.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_e614d2d8eabb_28 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_e614d2d8eabb_28.minimum e.total e.uniqueSigners = true :=
  met_iff check_e614d2d8eabb_28 e
example : tests check_e614d2d8eabb_28 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
