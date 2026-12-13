import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三十一条（节选）　燃气用户及相关单位和个人不得擅自安装、改装、拆卸户内燃气设施和燃气计量装置；不得损坏燃气计量装置的计量准确度和检定标识。
同句分段核对禁止与禁止
-/
def check_d2e797ab5d2c_31 : Rule :=
  ⟨⟨"燃气用户及相关单位和个人", .ban, "擅自安装、改装、拆卸户内燃气设施和燃气计量装置"⟩, ⟨"", .ban, "损坏燃气计量装置的计量准确度和检定标识"⟩⟩
theorem rule_d2e797ab5d2c_31 (a b : Evidence) :
    review check_d2e797ab5d2c_31 a b =
      (interpret check_d2e797ab5d2c_31.first.mode .yes, interpret check_d2e797ab5d2c_31.second.mode .yes) ↔
      (a.applies check_d2e797ab5d2c_31.first = .yes ∧ a.occurrence check_d2e797ab5d2c_31.first = .yes) ∧
      (b.applies check_d2e797ab5d2c_31.second = .yes ∧ b.occurrence check_d2e797ab5d2c_31.second = .yes) :=
  review_iff check_d2e797ab5d2c_31 a b
example : tests check_d2e797ab5d2c_31 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
