import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四十一条（节选）　对重要的不同意见应当在审议修改报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_5839faa4836e_41 : Rule :=
  ⟨"对重要的不同意见应当", .occasion, "在审议修改报告中予以说明"⟩
theorem rule_5839faa4836e_41 (e : Evidence) :
    (review check_5839faa4836e_41 e = .matched ↔
      e.scope check_5839faa4836e_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_5839faa4836e_41.conduct = .yes ∧ e.qualification check_5839faa4836e_41.aspect check_5839faa4836e_41.conduct = .yes) ∧
    (review check_5839faa4836e_41 e = .wrongQualification ↔
      e.scope check_5839faa4836e_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_5839faa4836e_41.conduct = .yes ∧ e.qualification check_5839faa4836e_41.aspect check_5839faa4836e_41.conduct = .no) :=
  outcomes check_5839faa4836e_41 e
example : tests check_5839faa4836e_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第七条（节选）　国家公职人员、教育工作者、社会公众人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_7ba15b4c85b7_7 : Rule :=
  ⟨"国家公职人员、教育工作者、社会公众人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_7ba15b4c85b7_7 (e : Evidence) :
    (review check_7ba15b4c85b7_7 e = .matched ↔
      e.scope check_7ba15b4c85b7_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ba15b4c85b7_7.conduct = .yes ∧ e.qualification check_7ba15b4c85b7_7.aspect check_7ba15b4c85b7_7.conduct = .yes) ∧
    (review check_7ba15b4c85b7_7 e = .wrongQualification ↔
      e.scope check_7ba15b4c85b7_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_7ba15b4c85b7_7.conduct = .yes ∧ e.qualification check_7ba15b4c85b7_7.aspect check_7ba15b4c85b7_7.conduct = .no) :=
  outcomes check_7ba15b4c85b7_7 e
example : tests check_7ba15b4c85b7_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
