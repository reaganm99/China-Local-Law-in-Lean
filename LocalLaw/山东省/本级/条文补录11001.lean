import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十六条（节选）　代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会在省人民代表大会闭会后审议。
联名路径人数下限
-/
def check_54d1c01650ec_36 : Rule :=
  ⟨"代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会在省人民代表大会闭会后审议。", .count 10, false⟩
theorem rule_54d1c01650ec_36 (e : Evidence) :
    review check_54d1c01650ec_36 e = .met ↔ e.scope check_54d1c01650ec_36.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_54d1c01650ec_36 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_54d1c01650ec_36.minimum e.total e.uniqueSigners = true :=
  met_iff check_54d1c01650ec_36 e
example : tests check_54d1c01650ec_36 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十二条（节选）　代表五分之一以上联名，有权依照法定程序提议临时召集本级人民代表大会会议。
联名路径比例下限
-/
def check_23bea56af515_32 : Rule :=
  ⟨"代表五分之一以上联名，有权依照法定程序提议临时召集本级人民代表大会会议。", .ratio 1 5, false⟩
theorem rule_23bea56af515_32 (e : Evidence) :
    review check_23bea56af515_32 e = .met ↔ e.scope check_23bea56af515_32.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_23bea56af515_32 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_23bea56af515_32.minimum e.total e.uniqueSigners = true :=
  met_iff check_23bea56af515_32 e
example : tests check_23bea56af515_32 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第八条（节选）　除本条例第七条规定的事项外，经十分之一以上村民或者五分之一以上村民代表联名要求公开的其他事项，也应当纳入村务公开的内容。
联名路径比例下限
-/
def check_73c4da83116c_8 : Rule :=
  ⟨"除本条例第七条规定的事项外，经十分之一以上村民或者五分之一以上村民代表联名要求公开的其他事项，也应当纳入村务公开的内容。", .ratio 1 5, false⟩
theorem rule_73c4da83116c_8 (e : Evidence) :
    review check_73c4da83116c_8 e = .met ↔ e.scope check_73c4da83116c_8.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_73c4da83116c_8 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_73c4da83116c_8.minimum e.total e.uniqueSigners = true :=
  met_iff check_73c4da83116c_8 e
example : tests check_73c4da83116c_8 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
