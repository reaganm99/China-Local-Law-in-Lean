import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前将法规草案以及有关资料报送省人民代表大会常务委员会征求意见。
义务限定核对·时间地点或场合
-/
def check_87603b381bc0_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，一般应当", .occasion, "在拟提请审议通过的两个月前将法规草案以及有关资料报送省人民代表大会常务委员会征求意见"⟩
theorem rule_87603b381bc0_50 (e : Evidence) :
    (review check_87603b381bc0_50 e = .matched ↔
      e.scope check_87603b381bc0_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_87603b381bc0_50.conduct = .yes ∧ e.qualification check_87603b381bc0_50.aspect check_87603b381bc0_50.conduct = .yes) ∧
    (review check_87603b381bc0_50 e = .wrongQualification ↔
      e.scope check_87603b381bc0_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_87603b381bc0_50.conduct = .yes ∧ e.qualification check_87603b381bc0_50.aspect check_87603b381bc0_50.conduct = .no) :=
  outcomes check_87603b381bc0_50 e
example : tests check_87603b381bc0_50 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十条（节选）　机动车应当在规定地点停放。
义务限定核对·时间地点或场合
-/
def check_ce0b4a0c23b1_50 : Rule :=
  ⟨"机动车应当", .occasion, "在规定地点停放"⟩
theorem rule_ce0b4a0c23b1_50 (e : Evidence) :
    (review check_ce0b4a0c23b1_50 e = .matched ↔
      e.scope check_ce0b4a0c23b1_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce0b4a0c23b1_50.conduct = .yes ∧ e.qualification check_ce0b4a0c23b1_50.aspect check_ce0b4a0c23b1_50.conduct = .yes) ∧
    (review check_ce0b4a0c23b1_50 e = .wrongQualification ↔
      e.scope check_ce0b4a0c23b1_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce0b4a0c23b1_50.conduct = .yes ∧ e.qualification check_ce0b4a0c23b1_50.aspect check_ce0b4a0c23b1_50.conduct = .no) :=
  outcomes check_ce0b4a0c23b1_50 e
example : tests check_ce0b4a0c23b1_50 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
