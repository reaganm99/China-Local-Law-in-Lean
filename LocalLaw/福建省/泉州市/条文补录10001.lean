import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第二十四条（节选）　运输渣土、砂石、土方、垃圾、灰浆、煤炭等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
义务限定核对·行为方式
-/
def check_b6387b71898a_24 : Rule :=
  ⟨"运输渣土、砂石、土方、垃圾、灰浆、煤炭等散装、流体物料的车辆应当", .means, "采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶"⟩
theorem rule_b6387b71898a_24 (e : Evidence) :
    (review check_b6387b71898a_24 e = .matched ↔
      e.scope check_b6387b71898a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6387b71898a_24.conduct = .yes ∧ e.qualification check_b6387b71898a_24.aspect check_b6387b71898a_24.conduct = .yes) ∧
    (review check_b6387b71898a_24 e = .wrongQualification ↔
      e.scope check_b6387b71898a_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_b6387b71898a_24.conduct = .yes ∧ e.qualification check_b6387b71898a_24.aspect check_b6387b71898a_24.conduct = .no) :=
  outcomes check_b6387b71898a_24 e
example : tests check_b6387b71898a_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
