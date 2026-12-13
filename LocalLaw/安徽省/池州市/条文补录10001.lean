import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第十九条（节选）　业主委员会主任代表业主委员会每年应当向业主大会书面述职。
义务限定核对·接收方
-/
def check_d5f2004d02a6_19 : Rule :=
  ⟨"业主委员会主任代表业主委员会每年应当", .recipient, "向业主大会书面述职"⟩
theorem rule_d5f2004d02a6_19 (e : Evidence) :
    (review check_d5f2004d02a6_19 e = .matched ↔
      e.scope check_d5f2004d02a6_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d5f2004d02a6_19.conduct = .yes ∧ e.qualification check_d5f2004d02a6_19.aspect check_d5f2004d02a6_19.conduct = .yes) ∧
    (review check_d5f2004d02a6_19 e = .wrongQualification ↔
      e.scope check_d5f2004d02a6_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d5f2004d02a6_19.conduct = .yes ∧ e.qualification check_d5f2004d02a6_19.aspect check_d5f2004d02a6_19.conduct = .no) :=
  outcomes check_d5f2004d02a6_19 e
example : tests check_d5f2004d02a6_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
