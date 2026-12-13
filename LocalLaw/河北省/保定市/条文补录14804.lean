import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十四条（节选）　经营快递业务的企业应当配置统一规范的快递车辆，其配置的快递车辆应当符合法律、行政法规以及国家有关部门的规定。
同句分段核对义务与义务
-/
def check_21a3c99fbc5d_14 : Rule :=
  ⟨⟨"经营快递业务的企业", .duty, "配置统一规范的快递车辆"⟩, ⟨"其配置的快递车辆", .duty, "符合法律、行政法规以及国家有关部门的规定"⟩⟩
theorem rule_21a3c99fbc5d_14 (a b : Evidence) :
    review check_21a3c99fbc5d_14 a b =
      (interpret check_21a3c99fbc5d_14.first.mode .yes, interpret check_21a3c99fbc5d_14.second.mode .yes) ↔
      (a.applies check_21a3c99fbc5d_14.first = .yes ∧ a.occurrence check_21a3c99fbc5d_14.first = .yes) ∧
      (b.applies check_21a3c99fbc5d_14.second = .yes ∧ b.occurrence check_21a3c99fbc5d_14.second = .yes) :=
  review_iff check_21a3c99fbc5d_14 a b
example : tests check_21a3c99fbc5d_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
