import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第二十二条（节选）　利用古树名木资源应当采取有效保护措施，不得影响古树名木正常生长，并接受古树名木主管部门指导监督。
同句分段核对义务与禁止
-/
def check_c7ab1e3d7b23_22 : Rule :=
  ⟨⟨"利用古树名木资源", .duty, "采取有效保护措施"⟩, ⟨"", .ban, "影响古树名木正常生长，并接受古树名木主管部门指导监督"⟩⟩
theorem rule_c7ab1e3d7b23_22 (a b : Evidence) :
    review check_c7ab1e3d7b23_22 a b =
      (interpret check_c7ab1e3d7b23_22.first.mode .yes, interpret check_c7ab1e3d7b23_22.second.mode .yes) ↔
      (a.applies check_c7ab1e3d7b23_22.first = .yes ∧ a.occurrence check_c7ab1e3d7b23_22.first = .yes) ∧
      (b.applies check_c7ab1e3d7b23_22.second = .yes ∧ b.occurrence check_c7ab1e3d7b23_22.second = .yes) :=
  review_iff check_c7ab1e3d7b23_22 a b
example : tests check_c7ab1e3d7b23_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
