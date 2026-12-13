import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二十二条（节选）　城市行道树影响管线的安全使用，影响交通信号灯、路灯和指示牌的使用或者妨碍道路交通安全，相关单位告知的，城市管理部门应当及时组织修剪。
义务限定核对·时机与频次
-/
def check_b51ae05c5074_22 : Rule :=
  ⟨"城市行道树影响管线的安全使用，影响交通信号灯、路灯和指示牌的使用或者妨碍道路交通安全，相关单位告知的，城市管理部门应当", .timing, "及时组织修剪"⟩
theorem rule_b51ae05c5074_22 (e : Evidence) :
    (review check_b51ae05c5074_22 e = .matched ↔
      e.scope check_b51ae05c5074_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_b51ae05c5074_22.conduct = .yes ∧ e.qualification check_b51ae05c5074_22.aspect check_b51ae05c5074_22.conduct = .yes) ∧
    (review check_b51ae05c5074_22 e = .wrongQualification ↔
      e.scope check_b51ae05c5074_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_b51ae05c5074_22.conduct = .yes ∧ e.qualification check_b51ae05c5074_22.aspect check_b51ae05c5074_22.conduct = .no) :=
  outcomes check_b51ae05c5074_22 e
example : tests check_b51ae05c5074_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

end LocalLaw.Supplement
