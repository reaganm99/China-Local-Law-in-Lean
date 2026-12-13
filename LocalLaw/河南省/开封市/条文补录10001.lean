import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十三条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘的散装、流体物料的车辆应当采取密闭或者其他措施，防止物料散落、飞扬，并按照规定路线、时段行驶。
义务限定核对·行为方式
-/
def check_c89daa6b24a1_23 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘的散装、流体物料的车辆应当", .means, "采取密闭或者其他措施，防止物料散落、飞扬，并按照规定路线、时段行驶"⟩
theorem rule_c89daa6b24a1_23 (e : Evidence) :
    (review check_c89daa6b24a1_23 e = .matched ↔
      e.scope check_c89daa6b24a1_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_c89daa6b24a1_23.conduct = .yes ∧ e.qualification check_c89daa6b24a1_23.aspect check_c89daa6b24a1_23.conduct = .yes) ∧
    (review check_c89daa6b24a1_23 e = .wrongQualification ↔
      e.scope check_c89daa6b24a1_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_c89daa6b24a1_23.conduct = .yes ∧ e.qualification check_c89daa6b24a1_23.aspect check_c89daa6b24a1_23.conduct = .no) :=
  outcomes check_c89daa6b24a1_23 e
example : tests check_c89daa6b24a1_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
