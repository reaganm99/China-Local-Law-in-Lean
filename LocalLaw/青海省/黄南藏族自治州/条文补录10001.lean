import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十七条（节选）　驻城乡社区单位、宗教活动场所等应当利用自身条件，发挥各自特点和优势，支持配合所在城乡社区开展工作并主动接受监督，教育、引导所属人员积极参与城乡社区治理。
义务限定核对·行为方式
-/
def check_d296dc6e4d52_47 : Rule :=
  ⟨"驻城乡社区单位、宗教活动场所等应当", .means, "利用自身条件，发挥各自特点和优势，支持配合所在城乡社区开展工作并主动接受监督，教育、引导所属人员积极参与城乡社区治理"⟩
theorem rule_d296dc6e4d52_47 (e : Evidence) :
    (review check_d296dc6e4d52_47 e = .matched ↔
      e.scope check_d296dc6e4d52_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_d296dc6e4d52_47.conduct = .yes ∧ e.qualification check_d296dc6e4d52_47.aspect check_d296dc6e4d52_47.conduct = .yes) ∧
    (review check_d296dc6e4d52_47 e = .wrongQualification ↔
      e.scope check_d296dc6e4d52_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_d296dc6e4d52_47.conduct = .yes ∧ e.qualification check_d296dc6e4d52_47.aspect check_d296dc6e4d52_47.conduct = .no) :=
  outcomes check_d296dc6e4d52_47 e
example : tests check_d296dc6e4d52_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
