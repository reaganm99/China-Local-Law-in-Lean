import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十七条（节选）　犬只交易应当在依法设立的交易场所进行。
义务限定核对·时间地点或场合
-/
def check_b8e19ce71264_27 : Rule :=
  ⟨"犬只交易应当", .occasion, "在依法设立的交易场所进行"⟩
theorem rule_b8e19ce71264_27 (e : Evidence) :
    (review check_b8e19ce71264_27 e = .matched ↔
      e.scope check_b8e19ce71264_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8e19ce71264_27.conduct = .yes ∧ e.qualification check_b8e19ce71264_27.aspect check_b8e19ce71264_27.conduct = .yes) ∧
    (review check_b8e19ce71264_27 e = .wrongQualification ↔
      e.scope check_b8e19ce71264_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8e19ce71264_27.conduct = .yes ∧ e.qualification check_b8e19ce71264_27.aspect check_b8e19ce71264_27.conduct = .no) :=
  outcomes check_b8e19ce71264_27 e
example : tests check_b8e19ce71264_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
