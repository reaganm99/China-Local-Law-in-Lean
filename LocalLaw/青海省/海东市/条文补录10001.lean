import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十六条（节选）　城市管理主管部门和有关部门城市管理执法应当遵循合法、公正、公平原则，坚持执法和教育、疏导、服务相结合，文明执法、规范执法。
义务限定核对·依据或标准
-/
def check_acc75c4018f7_46 : Rule :=
  ⟨"城市管理主管部门和有关部门城市管理执法应当", .basis, "遵循合法、公正、公平原则，坚持执法和教育、疏导、服务相结合，文明执法、规范执法"⟩
theorem rule_acc75c4018f7_46 (e : Evidence) :
    (review check_acc75c4018f7_46 e = .matched ↔
      e.scope check_acc75c4018f7_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_acc75c4018f7_46.conduct = .yes ∧ e.qualification check_acc75c4018f7_46.aspect check_acc75c4018f7_46.conduct = .yes) ∧
    (review check_acc75c4018f7_46 e = .wrongQualification ↔
      e.scope check_acc75c4018f7_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_acc75c4018f7_46.conduct = .yes ∧ e.qualification check_acc75c4018f7_46.aspect check_acc75c4018f7_46.conduct = .no) :=
  outcomes check_acc75c4018f7_46 e
example : tests check_acc75c4018f7_46 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十一条（节选）　国家工作人员、社会公众人物、先进模范人物等应当在移风易俗促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_80f7b6d93112_11 : Rule :=
  ⟨"国家工作人员、社会公众人物、先进模范人物等应当", .occasion, "在移风易俗促进工作中发挥表率作用"⟩
theorem rule_80f7b6d93112_11 (e : Evidence) :
    (review check_80f7b6d93112_11 e = .matched ↔
      e.scope check_80f7b6d93112_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_80f7b6d93112_11.conduct = .yes ∧ e.qualification check_80f7b6d93112_11.aspect check_80f7b6d93112_11.conduct = .yes) ∧
    (review check_80f7b6d93112_11 e = .wrongQualification ↔
      e.scope check_80f7b6d93112_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_80f7b6d93112_11.conduct = .yes ∧ e.qualification check_80f7b6d93112_11.aspect check_80f7b6d93112_11.conduct = .no) :=
  outcomes check_80f7b6d93112_11 e
example : tests check_80f7b6d93112_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
