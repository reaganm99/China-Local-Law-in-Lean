import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十六条（节选）　新闻媒体应当及时、准确宣传优化营商环境的措施和成效，推广先进经验做法，为优化营商环境营造良好的舆论氛围。
义务限定核对·时机与频次
-/
def check_b18b82cdcd80_36 : Rule :=
  ⟨"新闻媒体应当", .timing, "及时、准确宣传优化营商环境的措施和成效，推广先进经验做法，为优化营商环境营造良好的舆论氛围"⟩
theorem rule_b18b82cdcd80_36 (e : Evidence) :
    (review check_b18b82cdcd80_36 e = .matched ↔
      e.scope check_b18b82cdcd80_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b18b82cdcd80_36.conduct = .yes ∧ e.qualification check_b18b82cdcd80_36.aspect check_b18b82cdcd80_36.conduct = .yes) ∧
    (review check_b18b82cdcd80_36 e = .wrongQualification ↔
      e.scope check_b18b82cdcd80_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b18b82cdcd80_36.conduct = .yes ∧ e.qualification check_b18b82cdcd80_36.aspect check_b18b82cdcd80_36.conduct = .no) :=
  outcomes check_b18b82cdcd80_36 e
example : tests check_b18b82cdcd80_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
