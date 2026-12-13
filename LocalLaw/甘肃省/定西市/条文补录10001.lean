import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十三条（节选）　提请市人民代表大会常务委员会会议审议的法规案，提案人应当在会议举行的三十日前提交法规草案及有关资料。
义务限定核对·时间地点或场合
-/
def check_fe4c05c628f2_33 : Rule :=
  ⟨"提请市人民代表大会常务委员会会议审议的法规案，提案人应当", .occasion, "在会议举行的三十日前提交法规草案及有关资料"⟩
theorem rule_fe4c05c628f2_33 (e : Evidence) :
    (review check_fe4c05c628f2_33 e = .matched ↔
      e.scope check_fe4c05c628f2_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe4c05c628f2_33.conduct = .yes ∧ e.qualification check_fe4c05c628f2_33.aspect check_fe4c05c628f2_33.conduct = .yes) ∧
    (review check_fe4c05c628f2_33 e = .wrongQualification ↔
      e.scope check_fe4c05c628f2_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe4c05c628f2_33.conduct = .yes ∧ e.qualification check_fe4c05c628f2_33.aspect check_fe4c05c628f2_33.conduct = .no) :=
  outcomes check_fe4c05c628f2_33 e
example : tests check_fe4c05c628f2_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十三条（节选）　马家窑遗址、辛店遗址和寺洼遗址保护范围内危及遗址安全、破坏遗址历史风貌的建筑物、构筑物应当依法调查处理。
义务限定核对·依据或标准
-/
def check_d193f1f3c781_13 : Rule :=
  ⟨"马家窑遗址、辛店遗址和寺洼遗址保护范围内危及遗址安全、破坏遗址历史风貌的建筑物、构筑物应当", .basis, "依法调查处理"⟩
theorem rule_d193f1f3c781_13 (e : Evidence) :
    (review check_d193f1f3c781_13 e = .matched ↔
      e.scope check_d193f1f3c781_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_d193f1f3c781_13.conduct = .yes ∧ e.qualification check_d193f1f3c781_13.aspect check_d193f1f3c781_13.conduct = .yes) ∧
    (review check_d193f1f3c781_13 e = .wrongQualification ↔
      e.scope check_d193f1f3c781_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_d193f1f3c781_13.conduct = .yes ∧ e.qualification check_d193f1f3c781_13.aspect check_d193f1f3c781_13.conduct = .no) :=
  outcomes check_d193f1f3c781_13 e
example : tests check_d193f1f3c781_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
