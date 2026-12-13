import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第八条（节选）　除本条例规定的用途外，任何单位和个人不得挪用。
禁止分支的明文例外
-/
def check_f9e05c0efb2a_8 : Rule :=
  ⟨"除本条例规定的用途外，任何单位和个人不得挪用。", "任何单位和个人不得挪用", "本条例规定的用途", .ban⟩
theorem rule_f9e05c0efb2a_8 (e : Evidence) :
    (review check_f9e05c0efb2a_8 e = .setAside ↔ e.generalCase check_f9e05c0efb2a_8.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f9e05c0efb2a_8.exception = .yes) ∧
    (e.generalCase check_f9e05c0efb2a_8.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f9e05c0efb2a_8.exception = .no → review check_f9e05c0efb2a_8 e = active check_f9e05c0efb2a_8 e) :=
  ⟨exception_iff check_f9e05c0efb2a_8 e, ordinary check_f9e05c0efb2a_8 e⟩
example : tests check_f9e05c0efb2a_8 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十九条（节选）　承担文明行为促进工作职责的有关部门应当依法记录受到县级以上精神文明建设指导委员会或者人民政府表彰的文明行为，但是受表彰人员自愿放弃的除外。
义务分支的明文例外
-/
def check_ba6bf778f9ca_39 : Rule :=
  ⟨"承担文明行为促进工作职责的有关部门应当依法记录受到县级以上精神文明建设指导委员会或者人民政府表彰的文明行为，但是受表彰人员自愿放弃的除外。", "承担文明行为促进工作职责的有关部门应当依法记录受到县级以上精神文明建设指导委员会或者人民政府表彰的文明行为", "受表彰人员自愿放弃的", .duty⟩
theorem rule_ba6bf778f9ca_39 (e : Evidence) :
    (review check_ba6bf778f9ca_39 e = .setAside ↔ e.generalCase check_ba6bf778f9ca_39.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ba6bf778f9ca_39.exception = .yes) ∧
    (e.generalCase check_ba6bf778f9ca_39.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ba6bf778f9ca_39.exception = .no → review check_ba6bf778f9ca_39 e = active check_ba6bf778f9ca_39 e) :=
  ⟨exception_iff check_ba6bf778f9ca_39 e, ordinary check_ba6bf778f9ca_39 e⟩
example : tests check_ba6bf778f9ca_39 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
