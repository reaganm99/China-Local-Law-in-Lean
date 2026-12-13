import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十三条（节选）　市场开办者应当在农贸市场划定一定区域，作为自产食用农产品销售区，免收摊位费，加强对自产食用农产品销售区的日常管理。
义务限定核对·时间地点或场合
-/
def check_28c996611771_13 : Rule :=
  ⟨"市场开办者应当", .occasion, "在农贸市场划定一定区域，作为自产食用农产品销售区，免收摊位费，加强对自产食用农产品销售区的日常管理"⟩
theorem rule_28c996611771_13 (e : Evidence) :
    (review check_28c996611771_13 e = .matched ↔
      e.scope check_28c996611771_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_28c996611771_13.conduct = .yes ∧ e.qualification check_28c996611771_13.aspect check_28c996611771_13.conduct = .yes) ∧
    (review check_28c996611771_13 e = .wrongQualification ↔
      e.scope check_28c996611771_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_28c996611771_13.conduct = .yes ∧ e.qualification check_28c996611771_13.aspect check_28c996611771_13.conduct = .no) :=
  outcomes check_28c996611771_13 e
example : tests check_28c996611771_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十条（节选）　城市新建区应当在三百米半径内规划建设五百平方米以上的公共绿地，五百米半径内规划建设三千平方米以上的公共绿地。
义务限定核对·时间地点或场合
-/
def check_01d02694f337_10 : Rule :=
  ⟨"城市新建区应当", .occasion, "在三百米半径内规划建设五百平方米以上的公共绿地，五百米半径内规划建设三千平方米以上的公共绿地"⟩
theorem rule_01d02694f337_10 (e : Evidence) :
    (review check_01d02694f337_10 e = .matched ↔
      e.scope check_01d02694f337_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_01d02694f337_10.conduct = .yes ∧ e.qualification check_01d02694f337_10.aspect check_01d02694f337_10.conduct = .yes) ∧
    (review check_01d02694f337_10 e = .wrongQualification ↔
      e.scope check_01d02694f337_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_01d02694f337_10.conduct = .yes ∧ e.qualification check_01d02694f337_10.aspect check_01d02694f337_10.conduct = .no) :=
  outcomes check_01d02694f337_10 e
example : tests check_01d02694f337_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十一条（节选）　国家机关工作人员、人大代表、政协委员、先进模范人物、教育工作者等应当在文明行为促进工作中发挥表率和示范作用，带头参加文明行为促进工作。
义务限定核对·时间地点或场合
-/
def check_7f85c67e7fd1_21 : Rule :=
  ⟨"国家机关工作人员、人大代表、政协委员、先进模范人物、教育工作者等应当", .occasion, "在文明行为促进工作中发挥表率和示范作用，带头参加文明行为促进工作"⟩
theorem rule_7f85c67e7fd1_21 (e : Evidence) :
    (review check_7f85c67e7fd1_21 e = .matched ↔
      e.scope check_7f85c67e7fd1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7f85c67e7fd1_21.conduct = .yes ∧ e.qualification check_7f85c67e7fd1_21.aspect check_7f85c67e7fd1_21.conduct = .yes) ∧
    (review check_7f85c67e7fd1_21 e = .wrongQualification ↔
      e.scope check_7f85c67e7fd1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7f85c67e7fd1_21.conduct = .yes ∧ e.qualification check_7f85c67e7fd1_21.aspect check_7f85c67e7fd1_21.conduct = .no) :=
  outcomes check_7f85c67e7fd1_21 e
example : tests check_7f85c67e7fd1_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
