import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第十三条（节选）　受移送部门认为不属于本部门管辖的，应当报请同级人民政府指定管辖，不得再自行移送。
同句分段核对义务与禁止
-/
def check_8915c30b0427_13 : Rule :=
  ⟨⟨"受移送部门认为不属于本部门管辖的，", .duty, "报请同级人民政府指定管辖"⟩, ⟨"", .ban, "再自行移送"⟩⟩
theorem rule_8915c30b0427_13 (a b : Evidence) :
    review check_8915c30b0427_13 a b =
      (interpret check_8915c30b0427_13.first.mode .yes, interpret check_8915c30b0427_13.second.mode .yes) ↔
      (a.applies check_8915c30b0427_13.first = .yes ∧ a.occurrence check_8915c30b0427_13.first = .yes) ∧
      (b.applies check_8915c30b0427_13.second = .yes ∧ b.occurrence check_8915c30b0427_13.second = .yes) :=
  review_iff check_8915c30b0427_13 a b
example : tests check_8915c30b0427_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
