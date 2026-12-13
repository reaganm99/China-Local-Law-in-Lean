import LocalLaw.JointSignatures

/- 仅核对紧接“联名”的一条人数或比例路径，保留同一提案与名册资格前提。
核实名册后按资格去重计数。总人数必须为正，比例用交叉相乘检验，等于门槛时允许通过。
只有联名短语内的“书面”记入形式核对。句中其他形式、程序、例外与主体资格由外部先核。
其他路径仍可能成立。联名条件的满足不表示提案已获受理或通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSignatures
open LocalLaw.Conditional (Fact)

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十七条（节选）　常委会会议期间，常委会组成人员五人以上联名，可以向常委会书面提出对市人民政府及其工作部门，市监察委员会，市高级人民法院及中级人民法院、成渝金融法院、重庆两江新区人民法院（重庆自由贸易试验区人民法院）、重庆铁路运输法院，市人民检察院及其分院、重庆市两江地区人民检察院（重庆铁路运输检察院）的质询案。
联名路径人数下限
-/
def check_e4757f3902c2_37 : Rule :=
  ⟨"常委会会议期间，常委会组成人员五人以上联名，可以向常委会书面提出对市人民政府及其工作部门，市监察委员会，市高级人民法院及中级人民法院、成渝金融法院、重庆两江新区人民法院（重庆自由贸易试验区人民法院）、重庆铁路运输法院，市人民检察院及其分院、重庆市两江地区人民检察院（重庆铁路运输检察院）的质询案。", .count 5, false⟩
theorem rule_e4757f3902c2_37 (e : Evidence) :
    review check_e4757f3902c2_37 e = .met ↔ e.scope check_e4757f3902c2_37.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_e4757f3902c2_37 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_e4757f3902c2_37.minimum e.total e.uniqueSigners = true :=
  met_iff check_e4757f3902c2_37 e
example : tests check_e4757f3902c2_37 6 5 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .met, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .met, .met] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十二条（节选）　人大常委会五分之一以上的组成人员书面联名提出的撤职案，先由人大常委会人事任免工作机构进行初步审查，向本级人大常委会主任会议提出初步审查报告，再由主任会议决定是否提请常委会会议审议；或者由主任会议提议，经常委会会议决定，组织调查委员会进行调查，由常委会会议根据调查委员会的调查报告审议决定。
联名路径比例下限
-/
def check_d247b3f1c772_32 : Rule :=
  ⟨"人大常委会五分之一以上的组成人员书面联名提出的撤职案，先由人大常委会人事任免工作机构进行初步审查，向本级人大常委会主任会议提出初步审查报告，再由主任会议决定是否提请常委会会议审议；或者由主任会议提议，经常委会会议决定，组织调查委员会进行调查，由常委会会议根据调查委员会的调查报告审议决定。", .ratio 1 5, true⟩
theorem rule_d247b3f1c772_32 (e : Evidence) :
    review check_d247b3f1c772_32 e = .met ↔ e.scope check_d247b3f1c772_32.passage = .yes ∧ e.sameProposal = .yes ∧
      e.rosterChecked = .yes ∧ form check_d247b3f1c772_32 e = .yes ∧ e.total ≠ 0 ∧
      e.uniqueSigners ≤ e.total ∧ meets check_d247b3f1c772_32.minimum e.total e.uniqueSigners = true :=
  met_iff check_d247b3f1c772_32 e
example : tests check_d247b3f1c772_32 5 1 =
    [.met, .below, .met, .invalidRoster, .invalidRoster, .below, .met, .outside, .pending,
     .unrelated, .pending, .invalidRoster, .pending, .wrongForm, .pending] := by rfl

end LocalLaw.Supplement
