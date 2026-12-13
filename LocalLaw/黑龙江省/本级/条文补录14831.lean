import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十四条（节选）　主席团、常务委员会或者十分之一以上的代表联名可以提出对省人民代表大会常务委员会组成人员，省人民政府组成人员，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的罢免案。
联名路径比例下限
-/
def check_812790524f39_54 : Rule :=
  ⟨"主席团、常务委员会或者十分之一以上的代表联名可以提出对省人民代表大会常务委员会组成人员，省人民政府组成人员，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的罢免案。", .ratio 1 10, false⟩
theorem rule_812790524f39_54 (e : Evidence) :
    review check_812790524f39_54 e = .met ↔ e.scope check_812790524f39_54.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_812790524f39_54 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_812790524f39_54.minimum e.total e.uniqueSigners = true :=
  met_iff check_812790524f39_54 e
example : tests check_812790524f39_54 10 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
