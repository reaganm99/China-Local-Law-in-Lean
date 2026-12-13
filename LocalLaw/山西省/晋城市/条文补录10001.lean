import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十九条（节选）　表决稿应当在交付全体会议表决前印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_a4984693d1e8_59 : Rule :=
  ⟨"表决稿应当", .occasion, "在交付全体会议表决前印发常务委员会组成人员"⟩
theorem rule_a4984693d1e8_59 (e : Evidence) :
    (review check_a4984693d1e8_59 e = .matched ↔
      e.scope check_a4984693d1e8_59.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4984693d1e8_59.conduct = .yes ∧ e.qualification check_a4984693d1e8_59.aspect check_a4984693d1e8_59.conduct = .yes) ∧
    (review check_a4984693d1e8_59 e = .wrongQualification ↔
      e.scope check_a4984693d1e8_59.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4984693d1e8_59.conduct = .yes ∧ e.qualification check_a4984693d1e8_59.aspect check_a4984693d1e8_59.conduct = .no) :=
  outcomes check_a4984693d1e8_59 e
example : tests check_a4984693d1e8_59 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十九条（节选）　建设单位、物业服务人应当将公共收益单独列账，其用途、使用办法由业主共同决定。
义务限定核对·处置对象
-/
def check_c1de956f4ed7_39 : Rule :=
  ⟨"建设单位、物业服务人应当", .subjectMatter, "将公共收益单独列账，其用途、使用办法由业主共同决定"⟩
theorem rule_c1de956f4ed7_39 (e : Evidence) :
    (review check_c1de956f4ed7_39 e = .matched ↔
      e.scope check_c1de956f4ed7_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1de956f4ed7_39.conduct = .yes ∧ e.qualification check_c1de956f4ed7_39.aspect check_c1de956f4ed7_39.conduct = .yes) ∧
    (review check_c1de956f4ed7_39 e = .wrongQualification ↔
      e.scope check_c1de956f4ed7_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1de956f4ed7_39.conduct = .yes ∧ e.qualification check_c1de956f4ed7_39.aspect check_c1de956f4ed7_39.conduct = .no) :=
  outcomes check_c1de956f4ed7_39 e
example : tests check_c1de956f4ed7_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
