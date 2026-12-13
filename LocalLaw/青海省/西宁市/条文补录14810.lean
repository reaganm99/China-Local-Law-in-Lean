import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第三十四条（节选）　机动车所有者或者使用者应当配合抽测，不得拒绝、阻挠。
同句分段核对义务与禁止
-/
def check_28e72d5853b2_34 : Rule :=
  ⟨⟨"机动车所有者或者使用者", .duty, "配合抽测"⟩, ⟨"", .ban, "拒绝、阻挠"⟩⟩
theorem rule_28e72d5853b2_34 (a b : Evidence) :
    review check_28e72d5853b2_34 a b =
      (interpret check_28e72d5853b2_34.first.mode .yes, interpret check_28e72d5853b2_34.second.mode .yes) ↔
      (a.applies check_28e72d5853b2_34.first = .yes ∧ a.occurrence check_28e72d5853b2_34.first = .yes) ∧
      (b.applies check_28e72d5853b2_34.second = .yes ∧ b.occurrence check_28e72d5853b2_34.second = .yes) :=
  review_iff check_28e72d5853b2_34 a b
example : tests check_28e72d5853b2_34 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
