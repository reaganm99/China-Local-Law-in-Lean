import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十三条（节选）　作出决定的部门和单位应当建立完善申诉渠道，及时受理申诉并核查；核查通过的，应当即时解除有关措施。
同句分段核对义务与义务
-/
def check_45d0e196758b_33 : Rule :=
  ⟨⟨"作出决定的部门和单位", .duty, "建立完善申诉渠道，及时受理申诉并核查"⟩, ⟨"核查通过的，", .duty, "即时解除有关措施"⟩⟩
theorem rule_45d0e196758b_33 (a b : Evidence) :
    review check_45d0e196758b_33 a b =
      (interpret check_45d0e196758b_33.first.mode .yes, interpret check_45d0e196758b_33.second.mode .yes) ↔
      (a.applies check_45d0e196758b_33.first = .yes ∧ a.occurrence check_45d0e196758b_33.first = .yes) ∧
      (b.applies check_45d0e196758b_33.second = .yes ∧ b.occurrence check_45d0e196758b_33.second = .yes) :=
  review_iff check_45d0e196758b_33 a b
example : tests check_45d0e196758b_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
