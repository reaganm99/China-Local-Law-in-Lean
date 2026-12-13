import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第九条（节选）　雨水年径流总量控制率应当作为详细规划的控制指标。
义务限定核对·用途限定
-/
def check_e854c666f069_9 : Rule :=
  ⟨"雨水年径流总量控制率应当", .purpose, "作为详细规划的控制指标"⟩
theorem rule_e854c666f069_9 (e : Evidence) :
    (review check_e854c666f069_9 e = .matched ↔
      e.scope check_e854c666f069_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_e854c666f069_9.conduct = .yes ∧ e.qualification check_e854c666f069_9.aspect check_e854c666f069_9.conduct = .yes) ∧
    (review check_e854c666f069_9 e = .wrongQualification ↔
      e.scope check_e854c666f069_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_e854c666f069_9.conduct = .yes ∧ e.qualification check_e854c666f069_9.aspect check_e854c666f069_9.conduct = .no) :=
  outcomes check_e854c666f069_9 e
example : tests check_e854c666f069_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
