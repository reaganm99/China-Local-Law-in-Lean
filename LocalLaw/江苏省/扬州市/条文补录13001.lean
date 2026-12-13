import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十二条（节选）　推行市场主体年度报告“多报合一”制度，市场监管、社会保障、税务、海关等有关部门应当共享市场主体年度报告有关信息，不得要求市场主体重复提交能够共享的有关信息。
同句分段核对义务与禁止
-/
def check_e58a39aaac9d_12 : Rule :=
  ⟨⟨"推行市场主体年度报告“多报合一”制度，市场监管、社会保障、税务、海关等有关部门", .duty, "共享市场主体年度报告有关信息"⟩, ⟨"", .ban, "要求市场主体重复提交能够共享的有关信息"⟩⟩
theorem rule_e58a39aaac9d_12 (a b : Evidence) :
    review check_e58a39aaac9d_12 a b =
      (interpret check_e58a39aaac9d_12.first.mode .yes, interpret check_e58a39aaac9d_12.second.mode .yes) ↔
      (a.applies check_e58a39aaac9d_12.first = .yes ∧ a.occurrence check_e58a39aaac9d_12.first = .yes) ∧
      (b.applies check_e58a39aaac9d_12.second = .yes ∧ b.occurrence check_e58a39aaac9d_12.second = .yes) :=
  review_iff check_e58a39aaac9d_12 a b
example : tests check_e58a39aaac9d_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
