import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十五条（节选）　运输矿石、煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒，依法安装电子定位装置，按照规定的路线行驶。
义务限定核对·行为方式
-/
def check_31de57e66cc9_15 : Rule :=
  ⟨"运输矿石、煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", .means, "采取密闭或者其他有效措施防止物料遗撒，依法安装电子定位装置，按照规定的路线行驶"⟩
theorem rule_31de57e66cc9_15 (e : Evidence) :
    (review check_31de57e66cc9_15 e = .matched ↔
      e.scope check_31de57e66cc9_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_31de57e66cc9_15.conduct = .yes ∧ e.qualification check_31de57e66cc9_15.aspect check_31de57e66cc9_15.conduct = .yes) ∧
    (review check_31de57e66cc9_15 e = .wrongQualification ↔
      e.scope check_31de57e66cc9_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_31de57e66cc9_15.conduct = .yes ∧ e.qualification check_31de57e66cc9_15.aspect check_31de57e66cc9_15.conduct = .no) :=
  outcomes check_31de57e66cc9_15 e
example : tests check_31de57e66cc9_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
