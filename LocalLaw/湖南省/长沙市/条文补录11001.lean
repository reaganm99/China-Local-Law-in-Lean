import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第七条（节选）　常务委员会组成人员三人以上联名向常务委员会提出听证建议的，由主任会议决定是否举行听证；决定举行的，应当确定听证机构。
联名路径人数下限
-/
def check_159bd244cdb1_7 : Rule :=
  ⟨"常务委员会组成人员三人以上联名向常务委员会提出听证建议的，由主任会议决定是否举行听证；决定举行的，应当确定听证机构。", .count 3, false⟩
theorem rule_159bd244cdb1_7 (e : Evidence) :
    review check_159bd244cdb1_7 e = .met ↔ e.scope check_159bd244cdb1_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_159bd244cdb1_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_159bd244cdb1_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_159bd244cdb1_7 e
example : tests check_159bd244cdb1_7 4 3 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
