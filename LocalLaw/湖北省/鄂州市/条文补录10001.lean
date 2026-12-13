import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第二十五条（节选）　户外广告拆除后，审批部门应当依法注销该户外广告设置许可。
义务限定核对·依据或标准
-/
def check_4cf09c1a358b_25 : Rule :=
  ⟨"户外广告拆除后，审批部门应当", .basis, "依法注销该户外广告设置许可"⟩
theorem rule_4cf09c1a358b_25 (e : Evidence) :
    (review check_4cf09c1a358b_25 e = .matched ↔
      e.scope check_4cf09c1a358b_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4cf09c1a358b_25.conduct = .yes ∧ e.qualification check_4cf09c1a358b_25.aspect check_4cf09c1a358b_25.conduct = .yes) ∧
    (review check_4cf09c1a358b_25 e = .wrongQualification ↔
      e.scope check_4cf09c1a358b_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4cf09c1a358b_25.conduct = .yes ∧ e.qualification check_4cf09c1a358b_25.aspect check_4cf09c1a358b_25.conduct = .no) :=
  outcomes check_4cf09c1a358b_25 e
example : tests check_4cf09c1a358b_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
