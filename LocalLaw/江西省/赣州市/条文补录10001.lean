import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十三条（节选）　县级以上人民政府有关管理部门应当根据城市总体规划，组织编制综合交通、环境卫生、户外广告、景观亮化、绿地系统、地下综合管廊、停车场所等专项规划，经依法批准后公布实施。
义务限定核对·依据或标准
-/
def check_cbe634df6daf_13 : Rule :=
  ⟨"县级以上人民政府有关管理部门应当", .basis, "根据城市总体规划，组织编制综合交通、环境卫生、户外广告、景观亮化、绿地系统、地下综合管廊、停车场所等专项规划，经依法批准后公布实施"⟩
theorem rule_cbe634df6daf_13 (e : Evidence) :
    (review check_cbe634df6daf_13 e = .matched ↔
      e.scope check_cbe634df6daf_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbe634df6daf_13.conduct = .yes ∧ e.qualification check_cbe634df6daf_13.aspect check_cbe634df6daf_13.conduct = .yes) ∧
    (review check_cbe634df6daf_13 e = .wrongQualification ↔
      e.scope check_cbe634df6daf_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbe634df6daf_13.conduct = .yes ∧ e.qualification check_cbe634df6daf_13.aspect check_cbe634df6daf_13.conduct = .no) :=
  outcomes check_cbe634df6daf_13 e
example : tests check_cbe634df6daf_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
