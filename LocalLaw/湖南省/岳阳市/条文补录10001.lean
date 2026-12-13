import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四条（节选）　制定地方性法规应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性作用，增强立法的系统性、整体性、协同性、时效性。
义务限定核对·原则要求
-/
def check_0cdb35d78054_4 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性作用，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_0cdb35d78054_4 (e : Evidence) :
    (review check_0cdb35d78054_4 e = .matched ↔
      e.scope check_0cdb35d78054_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb35d78054_4.conduct = .yes ∧ e.qualification check_0cdb35d78054_4.aspect check_0cdb35d78054_4.conduct = .yes) ∧
    (review check_0cdb35d78054_4 e = .wrongQualification ↔
      e.scope check_0cdb35d78054_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_0cdb35d78054_4.conduct = .yes ∧ e.qualification check_0cdb35d78054_4.aspect check_0cdb35d78054_4.conduct = .no) :=
  outcomes check_0cdb35d78054_4 e
example : tests check_0cdb35d78054_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十六条（节选）　城市公共停车场应当按照标准配建停车诱导设施，实时公布停车场使用状况、泊位数量等信息。
义务限定核对·依据或标准
-/
def check_32942594e3c1_26 : Rule :=
  ⟨"城市公共停车场应当", .basis, "按照标准配建停车诱导设施，实时公布停车场使用状况、泊位数量等信息"⟩
theorem rule_32942594e3c1_26 (e : Evidence) :
    (review check_32942594e3c1_26 e = .matched ↔
      e.scope check_32942594e3c1_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_32942594e3c1_26.conduct = .yes ∧ e.qualification check_32942594e3c1_26.aspect check_32942594e3c1_26.conduct = .yes) ∧
    (review check_32942594e3c1_26 e = .wrongQualification ↔
      e.scope check_32942594e3c1_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_32942594e3c1_26.conduct = .yes ∧ e.qualification check_32942594e3c1_26.aspect check_32942594e3c1_26.conduct = .no) :=
  outcomes check_32942594e3c1_26 e
example : tests check_32942594e3c1_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
