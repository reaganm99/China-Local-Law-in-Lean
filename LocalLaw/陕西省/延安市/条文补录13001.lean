import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十三条（节选）　宝塔保护区和环境风貌控制区内，建设项目的选址、布局和建筑物的规模、造型、色调、高度，以及雕塑造型、标志标牌等设施，应当与宝塔山自然景观、历史文化风貌相协调，建设工程方案应当依法履行报批手续。
同句分段核对义务与义务
-/
def check_f598022aefb8_13 : Rule :=
  ⟨⟨"宝塔保护区和环境风貌控制区内，建设项目的选址、布局和建筑物的规模、造型、色调、高度，以及雕塑造型、标志标牌等设施，", .duty, "与宝塔山自然景观、历史文化风貌相协调"⟩, ⟨"建设工程方案", .duty, "依法履行报批手续"⟩⟩
theorem rule_f598022aefb8_13 (a b : Evidence) :
    review check_f598022aefb8_13 a b =
      (interpret check_f598022aefb8_13.first.mode .yes, interpret check_f598022aefb8_13.second.mode .yes) ↔
      (a.applies check_f598022aefb8_13.first = .yes ∧ a.occurrence check_f598022aefb8_13.first = .yes) ∧
      (b.applies check_f598022aefb8_13.second = .yes ∧ b.occurrence check_f598022aefb8_13.second = .yes) :=
  review_iff check_f598022aefb8_13 a b
example : tests check_f598022aefb8_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第七条（节选）　委托人有权自主选择符合条件的中介服务机构为其提供服务，审批部门对依法设立的中介服务机构出具的结论应当同等对待。
同句分段核对权利与义务
-/
def check_46148f3ee559_7 : Rule :=
  ⟨⟨"委托人", .right, "自主选择符合条件的中介服务机构为其提供服务"⟩, ⟨"审批部门对依法设立的中介服务机构出具的结论", .duty, "同等对待"⟩⟩
theorem rule_46148f3ee559_7 (a b : Evidence) :
    review check_46148f3ee559_7 a b =
      (interpret check_46148f3ee559_7.first.mode .yes, interpret check_46148f3ee559_7.second.mode .yes) ↔
      (a.applies check_46148f3ee559_7.first = .yes ∧ a.occurrence check_46148f3ee559_7.first = .yes) ∧
      (b.applies check_46148f3ee559_7.second = .yes ∧ b.occurrence check_46148f3ee559_7.second = .yes) :=
  review_iff check_46148f3ee559_7 a b
example : tests check_46148f3ee559_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
