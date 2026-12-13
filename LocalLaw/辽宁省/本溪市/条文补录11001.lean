import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第七条（节选）　下列国家机关、机构和人员可以依法向市人大常委会提出有关重大事项的议案、报告：（一）市人大常委会主任会议；（二）市人民政府，市监察委员会，市中级人民法院，市人民检察院；（三）市人大专门委员会；（四）市人大常委会组成人员五人以上联名。
联名路径人数下限
-/
def check_e38eebb4a9e8_7 : Rule :=
  ⟨"下列国家机关、机构和人员可以依法向市人大常委会提出有关重大事项的议案、报告：（一）市人大常委会主任会议；（二）市人民政府，市监察委员会，市中级人民法院，市人民检察院；（三）市人大专门委员会；（四）市人大常委会组成人员五人以上联名。", .count 5, false⟩
theorem rule_e38eebb4a9e8_7 (e : Evidence) :
    review check_e38eebb4a9e8_7 e = .met ↔ e.scope check_e38eebb4a9e8_7.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_e38eebb4a9e8_7 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_e38eebb4a9e8_7.minimum e.total e.uniqueSigners = true :=
  met_iff check_e38eebb4a9e8_7 e
example : tests check_e38eebb4a9e8_7 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

end LocalLaw.Supplement
