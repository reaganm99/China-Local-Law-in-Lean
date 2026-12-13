import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第七条（节选）　除市人民代表大会交付审议的外，市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院以及市人大常委会组成人员五人以上联名，可以向市人大常委会提出属于市人大常委会职权范围内的有关重大事项的议案。
联名路径人数下限
-/
def check_99d4e1d7223e_7 : Rule :=
  ⟨"除市人民代表大会交付审议的外，市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院以及市人大常委会组成人员五人以上联名，可以向市人大常委会提出属于市人大常委会职权范围内的有关重大事项的议案。", .count 5, false⟩
theorem rule_99d4e1d7223e_7 (e : Evidence) :
    review check_99d4e1d7223e_7 e = .met ↔ e.scope check_99d4e1d7223e_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_99d4e1d7223e_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_99d4e1d7223e_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_99d4e1d7223e_7 e
example : tests check_99d4e1d7223e_7 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十六条（节选）　代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在市人民代表大会闭会后审议。
联名路径人数下限
-/
def check_212099df0f53_36 : Rule :=
  ⟨"代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在市人民代表大会闭会后审议。", .count 10, false⟩
theorem rule_212099df0f53_36 (e : Evidence) :
    review check_212099df0f53_36 e = .met ↔ e.scope check_212099df0f53_36.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_212099df0f53_36 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_212099df0f53_36.minimum e.total e.uniqueSigners = true :=
  met_iff check_212099df0f53_36 e
example : tests check_212099df0f53_36 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
