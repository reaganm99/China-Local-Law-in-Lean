import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十六条（节选）　可回收物和有害垃圾应当定期或者预约收集、运输。
义务限定核对·时机与频次
-/
def check_4bf8addc7eae_26 : Rule :=
  ⟨"可回收物和有害垃圾应当", .timing, "定期或者预约收集、运输"⟩
theorem rule_4bf8addc7eae_26 (e : Evidence) :
    (review check_4bf8addc7eae_26 e = .matched ↔
      e.scope check_4bf8addc7eae_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf8addc7eae_26.conduct = .yes ∧ e.qualification check_4bf8addc7eae_26.aspect check_4bf8addc7eae_26.conduct = .yes) ∧
    (review check_4bf8addc7eae_26 e = .wrongQualification ↔
      e.scope check_4bf8addc7eae_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bf8addc7eae_26.conduct = .yes ∧ e.qualification check_4bf8addc7eae_26.aspect check_4bf8addc7eae_26.conduct = .no) :=
  outcomes check_4bf8addc7eae_26 e
example : tests check_4bf8addc7eae_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第十三条（节选）　电梯的安装、改造、修理，必须由电梯制造单位或者其委托的依法取得相应许可的单位进行。
义务限定核对·实施方
-/
def check_65c545c4f346_13 : Rule :=
  ⟨"电梯的安装、改造、修理，必须", .executor, "由电梯制造单位或者其委托的依法取得相应许可的单位进行"⟩
theorem rule_65c545c4f346_13 (e : Evidence) :
    (review check_65c545c4f346_13 e = .matched ↔
      e.scope check_65c545c4f346_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_65c545c4f346_13.conduct = .yes ∧ e.qualification check_65c545c4f346_13.aspect check_65c545c4f346_13.conduct = .yes) ∧
    (review check_65c545c4f346_13 e = .wrongQualification ↔
      e.scope check_65c545c4f346_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_65c545c4f346_13.conduct = .yes ∧ e.qualification check_65c545c4f346_13.aspect check_65c545c4f346_13.conduct = .no) :=
  outcomes check_65c545c4f346_13 e
example : tests check_65c545c4f346_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
