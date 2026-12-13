import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十条（节选）　辖市（区）人民政府应当规范农村公路项目审批和资金管理，涉及政府财政出资项目应当纳入政府投资计划，加强项目管理。
同句分段核对义务与义务
-/
def check_55469f52a95f_10 : Rule :=
  ⟨⟨"辖市（区）人民政府", .duty, "规范农村公路项目审批和资金管理"⟩, ⟨"涉及政府财政出资项目", .duty, "纳入政府投资计划，加强项目管理"⟩⟩
theorem rule_55469f52a95f_10 (a b : Evidence) :
    review check_55469f52a95f_10 a b =
      (interpret check_55469f52a95f_10.first.mode .yes, interpret check_55469f52a95f_10.second.mode .yes) ↔
      (a.applies check_55469f52a95f_10.first = .yes ∧ a.occurrence check_55469f52a95f_10.first = .yes) ∧
      (b.applies check_55469f52a95f_10.second = .yes ∧ b.occurrence check_55469f52a95f_10.second = .yes) :=
  review_iff check_55469f52a95f_10 a b
example : tests check_55469f52a95f_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
