import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第三条（节选）　矿山生态修复应当坚持科学规划、系统修复，因地制宜、分类施策，谁开发谁保护、谁破坏谁治理、边开采边修复的原则，实现生态、经济、社会效益相统一。
义务限定核对·原则要求
-/
def check_36ecfb962fd3_3 : Rule :=
  ⟨"矿山生态修复应当", .principle, "坚持科学规划、系统修复，因地制宜、分类施策，谁开发谁保护、谁破坏谁治理、边开采边修复的原则，实现生态、经济、社会效益相统一"⟩
theorem rule_36ecfb962fd3_3 (e : Evidence) :
    (review check_36ecfb962fd3_3 e = .matched ↔
      e.scope check_36ecfb962fd3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_36ecfb962fd3_3.conduct = .yes ∧ e.qualification check_36ecfb962fd3_3.aspect check_36ecfb962fd3_3.conduct = .yes) ∧
    (review check_36ecfb962fd3_3 e = .wrongQualification ↔
      e.scope check_36ecfb962fd3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_36ecfb962fd3_3.conduct = .yes ∧ e.qualification check_36ecfb962fd3_3.aspect check_36ecfb962fd3_3.conduct = .no) :=
  outcomes check_36ecfb962fd3_3 e
example : tests check_36ecfb962fd3_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
