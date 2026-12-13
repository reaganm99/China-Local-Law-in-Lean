import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十条（节选）　旗县区人民政府应当根据自治区公布的适宜载畜量，结合当地实际情况，按照增草增畜、减草减畜的原则核定本旗县区、苏木乡镇、嘎查村和草原使用者、草原承包经营者可以放牧的牲畜数量，签订草畜平衡责任书，采取分步实施、逐渐平衡的方式，限期达到放牧的草畜平衡。
并列分句核对义务与可选行为
-/
def check_eb9d6bd10dd5_10 : Rule :=
  ⟨⟨"旗县区人民政府", .duty, "根据自治区公布的适宜载畜量，结合当地实际情况"⟩, ⟨"按照增草增畜、减草减畜的原则核定本旗县区、苏木乡镇、嘎查村和草原使用者、草原承包经营者", .option, "放牧的牲畜数量，签订草畜平衡责任书，采取分步实施、逐渐平衡的方式，限期达到放牧的草畜平衡"⟩⟩
theorem rule_eb9d6bd10dd5_10 (a b : Evidence) :
    review check_eb9d6bd10dd5_10 a b =
      (interpret check_eb9d6bd10dd5_10.first.mode .yes, interpret check_eb9d6bd10dd5_10.second.mode .yes) ↔
      (a.applies check_eb9d6bd10dd5_10.first = .yes ∧ a.occurrence check_eb9d6bd10dd5_10.first = .yes) ∧
      (b.applies check_eb9d6bd10dd5_10.second = .yes ∧ b.occurrence check_eb9d6bd10dd5_10.second = .yes) :=
  review_iff check_eb9d6bd10dd5_10 a b
example : tests check_eb9d6bd10dd5_10 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
