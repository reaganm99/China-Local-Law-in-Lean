import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十九条（节选）　规划车位、车库应当按照国家、省有关规定配建电动汽车充电设施或者预留建设安装条件。
义务限定核对·依据或标准
-/
def check_9d30557dfcb1_39 : Rule :=
  ⟨"规划车位、车库应当", .basis, "按照国家、省有关规定配建电动汽车充电设施或者预留建设安装条件"⟩
theorem rule_9d30557dfcb1_39 (e : Evidence) :
    (review check_9d30557dfcb1_39 e = .matched ↔
      e.scope check_9d30557dfcb1_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d30557dfcb1_39.conduct = .yes ∧ e.qualification check_9d30557dfcb1_39.aspect check_9d30557dfcb1_39.conduct = .yes) ∧
    (review check_9d30557dfcb1_39 e = .wrongQualification ↔
      e.scope check_9d30557dfcb1_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_9d30557dfcb1_39.conduct = .yes ∧ e.qualification check_9d30557dfcb1_39.aspect check_9d30557dfcb1_39.conduct = .no) :=
  outcomes check_9d30557dfcb1_39 e
example : tests check_9d30557dfcb1_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
