import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第九条（节选）　供水、供电、供气等企业应当支持和配合市容环境卫生主管部门履行城市道路、市政设施和城市绿地管理职责，所需用水、用电、用气等费用应当据实结算。
同句分段核对义务与义务
-/
def check_8af785fc3947_9 : Rule :=
  ⟨⟨"供水、供电、供气等企业", .duty, "支持和配合市容环境卫生主管部门履行城市道路、市政设施和城市绿地管理职责"⟩, ⟨"所需用水、用电、用气等费用", .duty, "据实结算"⟩⟩
theorem rule_8af785fc3947_9 (a b : Evidence) :
    review check_8af785fc3947_9 a b =
      (interpret check_8af785fc3947_9.first.mode .yes, interpret check_8af785fc3947_9.second.mode .yes) ↔
      (a.applies check_8af785fc3947_9.first = .yes ∧ a.occurrence check_8af785fc3947_9.first = .yes) ∧
      (b.applies check_8af785fc3947_9.second = .yes ∧ b.occurrence check_8af785fc3947_9.second = .yes) :=
  review_iff check_8af785fc3947_9 a b
example : tests check_8af785fc3947_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
