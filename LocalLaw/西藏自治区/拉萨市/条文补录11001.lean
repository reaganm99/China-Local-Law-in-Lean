import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十一条（节选）　常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府、市监察委员会、市中级人民法院、市人民检察院的质询案，质询案应当写明质询对象、质询的问题和内容。
联名路径人数下限
-/
def check_53f650789672_31 : Rule :=
  ⟨"常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对市人民政府、市监察委员会、市中级人民法院、市人民检察院的质询案，质询案应当写明质询对象、质询的问题和内容。", .count 5, false⟩
theorem rule_53f650789672_31 (e : Evidence) :
    review check_53f650789672_31 e = .met ↔ e.scope check_53f650789672_31.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_53f650789672_31 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_53f650789672_31.minimum e.total e.uniqueSigners = true :=
  met_iff check_53f650789672_31 e
example : tests check_53f650789672_31 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
