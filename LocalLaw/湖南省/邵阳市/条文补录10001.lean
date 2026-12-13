import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十二条（节选）　提请市人民代表大会常务委员会会议审议的地方性法规案，提案人一般应当在会议举行的三十日前向常务委员会提出。
义务限定核对·时间地点或场合
-/
def check_75fba41cc3e6_22 : Rule :=
  ⟨"提请市人民代表大会常务委员会会议审议的地方性法规案，提案人一般应当", .occasion, "在会议举行的三十日前向常务委员会提出"⟩
theorem rule_75fba41cc3e6_22 (e : Evidence) :
    (review check_75fba41cc3e6_22 e = .matched ↔
      e.scope check_75fba41cc3e6_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_75fba41cc3e6_22.conduct = .yes ∧ e.qualification check_75fba41cc3e6_22.aspect check_75fba41cc3e6_22.conduct = .yes) ∧
    (review check_75fba41cc3e6_22 e = .wrongQualification ↔
      e.scope check_75fba41cc3e6_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_75fba41cc3e6_22.conduct = .yes ∧ e.qualification check_75fba41cc3e6_22.aspect check_75fba41cc3e6_22.conduct = .no) :=
  outcomes check_75fba41cc3e6_22 e
example : tests check_75fba41cc3e6_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
