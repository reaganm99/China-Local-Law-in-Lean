import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭、苫盖或者其他措施，保持车体整洁，防止物料遗撒，并按照规定路线行驶。
义务限定核对·行为方式
-/
def check_73e2ce57868f_17 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", .means, "采取密闭、苫盖或者其他措施，保持车体整洁，防止物料遗撒，并按照规定路线行驶"⟩
theorem rule_73e2ce57868f_17 (e : Evidence) :
    (review check_73e2ce57868f_17 e = .matched ↔
      e.scope check_73e2ce57868f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_73e2ce57868f_17.conduct = .yes ∧ e.qualification check_73e2ce57868f_17.aspect check_73e2ce57868f_17.conduct = .yes) ∧
    (review check_73e2ce57868f_17 e = .wrongQualification ↔
      e.scope check_73e2ce57868f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_73e2ce57868f_17.conduct = .yes ∧ e.qualification check_73e2ce57868f_17.aspect check_73e2ce57868f_17.conduct = .no) :=
  outcomes check_73e2ce57868f_17 e
example : tests check_73e2ce57868f_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十五条（节选）　住宅小区内的供水、供电、供气、供暖、通讯等应当由专业经营单位向最终用户提供服务，收取有关费用，并做好相关设施的日常维护和管理。
义务限定核对·实施方
-/
def check_a9ee6ca36ba4_25 : Rule :=
  ⟨"住宅小区内的供水、供电、供气、供暖、通讯等应当", .executor, "由专业经营单位向最终用户提供服务，收取有关费用，并做好相关设施的日常维护和管理"⟩
theorem rule_a9ee6ca36ba4_25 (e : Evidence) :
    (review check_a9ee6ca36ba4_25 e = .matched ↔
      e.scope check_a9ee6ca36ba4_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_a9ee6ca36ba4_25.conduct = .yes ∧ e.qualification check_a9ee6ca36ba4_25.aspect check_a9ee6ca36ba4_25.conduct = .yes) ∧
    (review check_a9ee6ca36ba4_25 e = .wrongQualification ↔
      e.scope check_a9ee6ca36ba4_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_a9ee6ca36ba4_25.conduct = .yes ∧ e.qualification check_a9ee6ca36ba4_25.aspect check_a9ee6ca36ba4_25.conduct = .no) :=
  outcomes check_a9ee6ca36ba4_25 e
example : tests check_a9ee6ca36ba4_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
