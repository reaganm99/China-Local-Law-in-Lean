import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十三条（节选）　提请市人民代表大会常务委员会会议初次审议的法规案，提案人应当在会议举行的三十日前向常务委员会提交法规草案、说明和有关资料。
义务限定核对·时间地点或场合
-/
def check_a7ab5fc4ae73_23 : Rule :=
  ⟨"提请市人民代表大会常务委员会会议初次审议的法规案，提案人应当", .occasion, "在会议举行的三十日前向常务委员会提交法规草案、说明和有关资料"⟩
theorem rule_a7ab5fc4ae73_23 (e : Evidence) :
    (review check_a7ab5fc4ae73_23 e = .matched ↔
      e.scope check_a7ab5fc4ae73_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_a7ab5fc4ae73_23.conduct = .yes ∧ e.qualification check_a7ab5fc4ae73_23.aspect check_a7ab5fc4ae73_23.conduct = .yes) ∧
    (review check_a7ab5fc4ae73_23 e = .wrongQualification ↔
      e.scope check_a7ab5fc4ae73_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_a7ab5fc4ae73_23.conduct = .yes ∧ e.qualification check_a7ab5fc4ae73_23.aspect check_a7ab5fc4ae73_23.conduct = .no) :=
  outcomes check_a7ab5fc4ae73_23 e
example : tests check_a7ab5fc4ae73_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
