import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十九条（节选）　下列机关和人员可以向市人大常委会提出地方性法规案：（一）市人大常委会主任会议；（二）市人民政府；（三）市人民代表大会专门委员会；（四）市人大常委会组成人员五人以上联名。
联名路径人数下限
-/
def check_739ad2d3b121_29 : Rule :=
  ⟨"下列机关和人员可以向市人大常委会提出地方性法规案：（一）市人大常委会主任会议；（二）市人民政府；（三）市人民代表大会专门委员会；（四）市人大常委会组成人员五人以上联名。", .count 5, false⟩
theorem rule_739ad2d3b121_29 (e : Evidence) :
    review check_739ad2d3b121_29 e = .met ↔ e.scope check_739ad2d3b121_29.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_739ad2d3b121_29 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_739ad2d3b121_29.minimum e.total e.uniqueSigners = true :=
  met_iff check_739ad2d3b121_29 e
example : tests check_739ad2d3b121_29 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
