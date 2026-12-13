import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十二条（节选）　新开发建设的住宅项目、一个物业管理区域内物业服务用房的位置和建筑面积应当在建设工程规划许可证附件中载明。
义务限定核对·时间地点或场合
-/
def check_60b93c32470a_12 : Rule :=
  ⟨"新开发建设的住宅项目、一个物业管理区域内物业服务用房的位置和建筑面积应当", .occasion, "在建设工程规划许可证附件中载明"⟩
theorem rule_60b93c32470a_12 (e : Evidence) :
    (review check_60b93c32470a_12 e = .matched ↔
      e.scope check_60b93c32470a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_60b93c32470a_12.conduct = .yes ∧ e.qualification check_60b93c32470a_12.aspect check_60b93c32470a_12.conduct = .yes) ∧
    (review check_60b93c32470a_12 e = .wrongQualification ↔
      e.scope check_60b93c32470a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_60b93c32470a_12.conduct = .yes ∧ e.qualification check_60b93c32470a_12.aspect check_60b93c32470a_12.conduct = .no) :=
  outcomes check_60b93c32470a_12 e
example : tests check_60b93c32470a_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
