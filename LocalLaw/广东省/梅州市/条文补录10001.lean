import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十二条（节选）　农村生活垃圾收集、转运和处理设施应当根据人口聚集程度、自然地理条件、经济发展水平，结合生活垃圾收集、转运和处理需要，并按照国家和省有关法律法规、标准和规范，因地制宜进行建设。
义务限定核对·依据或标准
-/
def check_cf4c0f4f1741_22 : Rule :=
  ⟨"农村生活垃圾收集、转运和处理设施应当", .basis, "根据人口聚集程度、自然地理条件、经济发展水平，结合生活垃圾收集、转运和处理需要，并按照国家和省有关法律法规、标准和规范，因地制宜进行建设"⟩
theorem rule_cf4c0f4f1741_22 (e : Evidence) :
    (review check_cf4c0f4f1741_22 e = .matched ↔
      e.scope check_cf4c0f4f1741_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_cf4c0f4f1741_22.conduct = .yes ∧ e.qualification check_cf4c0f4f1741_22.aspect check_cf4c0f4f1741_22.conduct = .yes) ∧
    (review check_cf4c0f4f1741_22 e = .wrongQualification ↔
      e.scope check_cf4c0f4f1741_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_cf4c0f4f1741_22.conduct = .yes ∧ e.qualification check_cf4c0f4f1741_22.aspect check_cf4c0f4f1741_22.conduct = .no) :=
  outcomes check_cf4c0f4f1741_22 e
example : tests check_cf4c0f4f1741_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
