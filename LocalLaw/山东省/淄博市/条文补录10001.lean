import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十六条（节选）　11至60岁的男性公民、11至55岁的女性公民,除丧失劳动能力者外,应当依法履行植树义务，每人每年义务植树3至5棵。
义务限定核对·依据或标准
-/
def check_4eb250060ce2_26 : Rule :=
  ⟨"11至60岁的男性公民、11至55岁的女性公民,除丧失劳动能力者外,应当", .basis, "依法履行植树义务，每人每年义务植树3至5棵"⟩
theorem rule_4eb250060ce2_26 (e : Evidence) :
    (review check_4eb250060ce2_26 e = .matched ↔
      e.scope check_4eb250060ce2_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_4eb250060ce2_26.conduct = .yes ∧ e.qualification check_4eb250060ce2_26.aspect check_4eb250060ce2_26.conduct = .yes) ∧
    (review check_4eb250060ce2_26 e = .wrongQualification ↔
      e.scope check_4eb250060ce2_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_4eb250060ce2_26.conduct = .yes ∧ e.qualification check_4eb250060ce2_26.aspect check_4eb250060ce2_26.conduct = .no) :=
  outcomes check_4eb250060ce2_26 e
example : tests check_4eb250060ce2_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十七条（节选）　化粪池应当及时清理，防止阻塞、外溢。
义务限定核对·时机与频次
-/
def check_a8d377d02356_27 : Rule :=
  ⟨"化粪池应当", .timing, "及时清理，防止阻塞、外溢"⟩
theorem rule_a8d377d02356_27 (e : Evidence) :
    (review check_a8d377d02356_27 e = .matched ↔
      e.scope check_a8d377d02356_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_a8d377d02356_27.conduct = .yes ∧ e.qualification check_a8d377d02356_27.aspect check_a8d377d02356_27.conduct = .yes) ∧
    (review check_a8d377d02356_27 e = .wrongQualification ↔
      e.scope check_a8d377d02356_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_a8d377d02356_27.conduct = .yes ∧ e.qualification check_a8d377d02356_27.aspect check_a8d377d02356_27.conduct = .no) :=
  outcomes check_a8d377d02356_27 e
example : tests check_a8d377d02356_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
