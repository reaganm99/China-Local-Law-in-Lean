import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十四条（节选）　市人民代表大会常务委员会的组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长的人选，由主席团或者二十人以上代表书面联名。
联名路径人数下限
-/
def check_c55ad1cb84af_44 : Rule :=
  ⟨"市人民代表大会常务委员会的组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长的人选，由主席团或者二十人以上代表书面联名。", .count 20, true⟩
theorem rule_c55ad1cb84af_44 (e : Evidence) :
    review check_c55ad1cb84af_44 e = .met ↔ e.scope check_c55ad1cb84af_44.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_c55ad1cb84af_44 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_c55ad1cb84af_44.minimum e.total e.uniqueSigners = true :=
  met_iff check_c55ad1cb84af_44 e
example : tests check_c55ad1cb84af_44 21 20 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
