import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十五条（节选）　五分之一以上代表联名，可以向本级人民代表大会常务委员会或者乡、镇人民代表大会主席团提议临时召集本级人民代表大会会议。
联名路径比例下限
-/
def check_862463fa6200_35 : Rule :=
  ⟨"五分之一以上代表联名，可以向本级人民代表大会常务委员会或者乡、镇人民代表大会主席团提议临时召集本级人民代表大会会议。", .ratio 1 5, false⟩
theorem rule_862463fa6200_35 (e : Evidence) :
    review check_862463fa6200_35 e = .met ↔ e.scope check_862463fa6200_35.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_862463fa6200_35 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_862463fa6200_35.minimum e.total e.uniqueSigners = true :=
  met_iff check_862463fa6200_35 e
example : tests check_862463fa6200_35 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
