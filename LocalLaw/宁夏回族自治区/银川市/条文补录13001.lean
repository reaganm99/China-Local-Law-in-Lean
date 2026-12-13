import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十七条（节选）　新建、扩建、改建的城市道路交付使用后五年内不得挖掘；大修的城市道路竣工后三年内不得挖掘。
同句分段核对禁止与禁止
-/
def check_bf4c1a855f11_17 : Rule :=
  ⟨⟨"新建、扩建、改建的城市道路交付使用后五年内", .ban, "挖掘"⟩, ⟨"大修的城市道路竣工后三年内", .ban, "挖掘"⟩⟩
theorem rule_bf4c1a855f11_17 (a b : Evidence) :
    review check_bf4c1a855f11_17 a b =
      (interpret check_bf4c1a855f11_17.first.mode .yes, interpret check_bf4c1a855f11_17.second.mode .yes) ↔
      (a.applies check_bf4c1a855f11_17.first = .yes ∧ a.occurrence check_bf4c1a855f11_17.first = .yes) ∧
      (b.applies check_bf4c1a855f11_17.second = .yes ∧ b.occurrence check_bf4c1a855f11_17.second = .yes) :=
  review_iff check_bf4c1a855f11_17 a b
example : tests check_bf4c1a855f11_17 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第三条（节选）　城市发展应当融入海绵城市建设理念，海绵城市建设管理应当遵循生态为本、自然循环、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则。
同句分段核对义务与义务
-/
def check_3d73bede9706_3 : Rule :=
  ⟨⟨"城市发展", .duty, "融入海绵城市建设理念"⟩, ⟨"海绵城市建设管理", .duty, "遵循生态为本、自然循环、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则"⟩⟩
theorem rule_3d73bede9706_3 (a b : Evidence) :
    review check_3d73bede9706_3 a b =
      (interpret check_3d73bede9706_3.first.mode .yes, interpret check_3d73bede9706_3.second.mode .yes) ↔
      (a.applies check_3d73bede9706_3.first = .yes ∧ a.occurrence check_3d73bede9706_3.first = .yes) ∧
      (b.applies check_3d73bede9706_3.second = .yes ∧ b.occurrence check_3d73bede9706_3.second = .yes) :=
  review_iff check_3d73bede9706_3 a b
example : tests check_3d73bede9706_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
