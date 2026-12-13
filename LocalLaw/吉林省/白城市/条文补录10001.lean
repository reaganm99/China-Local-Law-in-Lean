import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第十八条（节选）　化粪池应当由产权人或者管理人定期清掏，防止污染周边卫生环境。
义务限定核对·实施方
-/
def check_0a0afbdea6a5_18 : Rule :=
  ⟨"化粪池应当", .executor, "由产权人或者管理人定期清掏，防止污染周边卫生环境"⟩
theorem rule_0a0afbdea6a5_18 (e : Evidence) :
    (review check_0a0afbdea6a5_18 e = .matched ↔
      e.scope check_0a0afbdea6a5_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a0afbdea6a5_18.conduct = .yes ∧ e.qualification check_0a0afbdea6a5_18.aspect check_0a0afbdea6a5_18.conduct = .yes) ∧
    (review check_0a0afbdea6a5_18 e = .wrongQualification ↔
      e.scope check_0a0afbdea6a5_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a0afbdea6a5_18.conduct = .yes ∧ e.qualification check_0a0afbdea6a5_18.aspect check_0a0afbdea6a5_18.conduct = .no) :=
  outcomes check_0a0afbdea6a5_18 e
example : tests check_0a0afbdea6a5_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十八条（节选）　其他养护、维修、抢修作业应当按照规定期限完成。
义务限定核对·依据或标准
-/
def check_6e6f0c4a01d3_18 : Rule :=
  ⟨"其他养护、维修、抢修作业应当", .basis, "按照规定期限完成"⟩
theorem rule_6e6f0c4a01d3_18 (e : Evidence) :
    (review check_6e6f0c4a01d3_18 e = .matched ↔
      e.scope check_6e6f0c4a01d3_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6e6f0c4a01d3_18.conduct = .yes ∧ e.qualification check_6e6f0c4a01d3_18.aspect check_6e6f0c4a01d3_18.conduct = .yes) ∧
    (review check_6e6f0c4a01d3_18 e = .wrongQualification ↔
      e.scope check_6e6f0c4a01d3_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6e6f0c4a01d3_18.conduct = .yes ∧ e.qualification check_6e6f0c4a01d3_18.aspect check_6e6f0c4a01d3_18.conduct = .no) :=
  outcomes check_6e6f0c4a01d3_18 e
example : tests check_6e6f0c4a01d3_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
