import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第九条（节选）　下列机关或者人员有权向代表大会提出法规案：（一）州人民代表大会常务委员会；（二）州人民政府；（三）州人民代表大会专门委员会；（四）州人民代表大会代表十人以上联名。
联名路径人数下限
-/
def check_820c4fada633_9 : Rule :=
  ⟨"下列机关或者人员有权向代表大会提出法规案：（一）州人民代表大会常务委员会；（二）州人民政府；（三）州人民代表大会专门委员会；（四）州人民代表大会代表十人以上联名。", .count 10, false⟩
theorem rule_820c4fada633_9 (e : Evidence) :
    review check_820c4fada633_9 e = .met ↔ e.scope check_820c4fada633_9.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_820c4fada633_9 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_820c4fada633_9.minimum e.total e.uniqueSigners = true :=
  met_iff check_820c4fada633_9 e
example : tests check_820c4fada633_9 11 10 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十条（节选）　下列机关或者人员有权向常务委员会提出地方性法规案：（一）州人民代表大会常务委员会主任会议；（二）州人民政府；（三）州人民代表大会专门委员会；（四）州人民代表大会常务委员会组成人员五人以上联名。
联名路径人数下限
-/
def check_820c4fada633_10 : Rule :=
  ⟨"下列机关或者人员有权向常务委员会提出地方性法规案：（一）州人民代表大会常务委员会主任会议；（二）州人民政府；（三）州人民代表大会专门委员会；（四）州人民代表大会常务委员会组成人员五人以上联名。", .count 5, false⟩
theorem rule_820c4fada633_10 (e : Evidence) :
    review check_820c4fada633_10 e = .met ↔ e.scope check_820c4fada633_10.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_820c4fada633_10 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_820c4fada633_10.minimum e.total e.uniqueSigners = true :=
  met_iff check_820c4fada633_10 e
example : tests check_820c4fada633_10 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
