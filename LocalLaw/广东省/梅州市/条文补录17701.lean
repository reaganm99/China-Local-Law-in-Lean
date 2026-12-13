import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与省、设区的市人民代表大会及其常务委员会等协同制定地方性法规，在本市行政区域或者有关区域内实施，并可以建立区域协同立法工作机制。
相邻行为分别核对可选行为与可选行为
-/
def check_91a94061c1d1_62 : Rule :=
  ⟨⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", .option, "与省、设区的市人民代表大会及其常务委员会等协同制定地方性法规，在本市行政区域或者有关区域内实施"⟩, ⟨"并", .option, "建立区域协同立法工作机制"⟩⟩
theorem rule_91a94061c1d1_62 (a b : Evidence) :
    review check_91a94061c1d1_62 a b =
      (interpret check_91a94061c1d1_62.first.mode .yes, interpret check_91a94061c1d1_62.second.mode .yes) ↔
      (a.applies check_91a94061c1d1_62.first = .yes ∧ a.occurrence check_91a94061c1d1_62.first = .yes) ∧
      (b.applies check_91a94061c1d1_62.second = .yes ∧ b.occurrence check_91a94061c1d1_62.second = .yes) :=
  review_iff check_91a94061c1d1_62 a b
example : tests check_91a94061c1d1_62 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
