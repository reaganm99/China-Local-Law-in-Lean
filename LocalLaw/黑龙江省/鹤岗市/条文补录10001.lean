import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十四条（节选）　农村居民日常生活中的燃料、杂物等应当在庭院内有序存放。
义务限定核对·时间地点或场合
-/
def check_82cd2ca53bbc_14 : Rule :=
  ⟨"农村居民日常生活中的燃料、杂物等应当", .occasion, "在庭院内有序存放"⟩
theorem rule_82cd2ca53bbc_14 (e : Evidence) :
    (review check_82cd2ca53bbc_14 e = .matched ↔
      e.scope check_82cd2ca53bbc_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_82cd2ca53bbc_14.conduct = .yes ∧ e.qualification check_82cd2ca53bbc_14.aspect check_82cd2ca53bbc_14.conduct = .yes) ∧
    (review check_82cd2ca53bbc_14 e = .wrongQualification ↔
      e.scope check_82cd2ca53bbc_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_82cd2ca53bbc_14.conduct = .yes ∧ e.qualification check_82cd2ca53bbc_14.aspect check_82cd2ca53bbc_14.conduct = .no) :=
  outcomes check_82cd2ca53bbc_14 e
example : tests check_82cd2ca53bbc_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
