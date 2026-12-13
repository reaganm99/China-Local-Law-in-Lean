import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第七条（节选）　国家工作人员、人大代表、政协委员、先进模范人物、社会公众人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_c5c7a528b6c9_7 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、先进模范人物、社会公众人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_c5c7a528b6c9_7 (e : Evidence) :
    (review check_c5c7a528b6c9_7 e = .matched ↔
      e.scope check_c5c7a528b6c9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5c7a528b6c9_7.conduct = .yes ∧ e.qualification check_c5c7a528b6c9_7.aspect check_c5c7a528b6c9_7.conduct = .yes) ∧
    (review check_c5c7a528b6c9_7 e = .wrongQualification ↔
      e.scope check_c5c7a528b6c9_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5c7a528b6c9_7.conduct = .yes ∧ e.qualification check_c5c7a528b6c9_7.aspect check_c5c7a528b6c9_7.conduct = .no) :=
  outcomes check_c5c7a528b6c9_7 e
example : tests check_c5c7a528b6c9_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第三条（节选）　矿山生态修复应当坚持科学规划、系统修复、因地制宜、分类施策、防治结合，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则。
义务限定核对·原则要求
-/
def check_8b5312fe23c7_3 : Rule :=
  ⟨"矿山生态修复应当", .principle, "坚持科学规划、系统修复、因地制宜、分类施策、防治结合，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则"⟩
theorem rule_8b5312fe23c7_3 (e : Evidence) :
    (review check_8b5312fe23c7_3 e = .matched ↔
      e.scope check_8b5312fe23c7_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b5312fe23c7_3.conduct = .yes ∧ e.qualification check_8b5312fe23c7_3.aspect check_8b5312fe23c7_3.conduct = .yes) ∧
    (review check_8b5312fe23c7_3 e = .wrongQualification ↔
      e.scope check_8b5312fe23c7_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_8b5312fe23c7_3.conduct = .yes ∧ e.qualification check_8b5312fe23c7_3.aspect check_8b5312fe23c7_3.conduct = .no) :=
  outcomes check_8b5312fe23c7_3 e
example : tests check_8b5312fe23c7_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
