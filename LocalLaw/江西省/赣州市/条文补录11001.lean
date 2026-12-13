import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十二条（节选）　对不列入会议议程的代表十人以上联名提出的议案，交由市人民代表大会有关专门委员会在市人民代表大会闭会后审议。
联名路径人数下限
-/
def check_f0f6c9e5c15a_32 : Rule :=
  ⟨"对不列入会议议程的代表十人以上联名提出的议案，交由市人民代表大会有关专门委员会在市人民代表大会闭会后审议。", .count 10, false⟩
theorem rule_f0f6c9e5c15a_32 (e : Evidence) :
    review check_f0f6c9e5c15a_32 e = .met ↔ e.scope check_f0f6c9e5c15a_32.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f0f6c9e5c15a_32 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f0f6c9e5c15a_32.minimum e.total e.uniqueSigners = true :=
  met_iff check_f0f6c9e5c15a_32 e
example : tests check_f0f6c9e5c15a_32 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十条（节选）　市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的人选，由主席团或者代表二十人以上书面联名提出。
联名路径人数下限
-/
def check_f0f6c9e5c15a_40 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的人选，由主席团或者代表二十人以上书面联名提出。", .count 20, true⟩
theorem rule_f0f6c9e5c15a_40 (e : Evidence) :
    review check_f0f6c9e5c15a_40 e = .met ↔ e.scope check_f0f6c9e5c15a_40.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_f0f6c9e5c15a_40 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_f0f6c9e5c15a_40.minimum e.total e.uniqueSigners = true :=
  met_iff check_f0f6c9e5c15a_40 e
example : tests check_f0f6c9e5c15a_40 21 20 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
