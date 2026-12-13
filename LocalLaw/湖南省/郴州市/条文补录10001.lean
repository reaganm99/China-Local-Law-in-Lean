import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十八条（节选）　苏仙岭―万华岩风景名胜区内坦山河、四清湖等河流、湖泊应当按照苏仙岭―万华岩风景名胜区规划要求进行保护或者整修。
义务限定核对·依据或标准
-/
def check_2e11101802d3_18 : Rule :=
  ⟨"苏仙岭―万华岩风景名胜区内坦山河、四清湖等河流、湖泊应当", .basis, "按照苏仙岭―万华岩风景名胜区规划要求进行保护或者整修"⟩
theorem rule_2e11101802d3_18 (e : Evidence) :
    (review check_2e11101802d3_18 e = .matched ↔
      e.scope check_2e11101802d3_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e11101802d3_18.conduct = .yes ∧ e.qualification check_2e11101802d3_18.aspect check_2e11101802d3_18.conduct = .yes) ∧
    (review check_2e11101802d3_18 e = .wrongQualification ↔
      e.scope check_2e11101802d3_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_2e11101802d3_18.conduct = .yes ∧ e.qualification check_2e11101802d3_18.aspect check_2e11101802d3_18.conduct = .no) :=
  outcomes check_2e11101802d3_18 e
example : tests check_2e11101802d3_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
