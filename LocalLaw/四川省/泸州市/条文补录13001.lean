import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第三条（节选）　城市发展应当全面融入海绵城市建设理念，海绵城市建设管理应当坚持生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
同句分段核对义务与义务
-/
def check_23566d75acb0_3 : Rule :=
  ⟨⟨"城市发展", .duty, "全面融入海绵城市建设理念"⟩, ⟨"海绵城市建设管理", .duty, "坚持生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则"⟩⟩
theorem rule_23566d75acb0_3 (a b : Evidence) :
    review check_23566d75acb0_3 a b =
      (interpret check_23566d75acb0_3.first.mode .yes, interpret check_23566d75acb0_3.second.mode .yes) ↔
      (a.applies check_23566d75acb0_3.first = .yes ∧ a.occurrence check_23566d75acb0_3.first = .yes) ∧
      (b.applies check_23566d75acb0_3.second = .yes ∧ b.occurrence check_23566d75acb0_3.second = .yes) :=
  review_iff check_23566d75acb0_3 a b
example : tests check_23566d75acb0_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
