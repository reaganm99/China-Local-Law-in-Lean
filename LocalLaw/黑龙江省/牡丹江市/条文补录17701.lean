import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第二十一条（节选）　产生、收集、贮存、运输、利用、处置废弃食用菌菌包的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧废弃食用菌菌包。
相邻行为分别核对义务与禁止
-/
def check_afcd06292221_21 : Rule :=
  ⟨⟨"产生、收集、贮存、运输、利用、处置废弃食用菌菌包的单位和其他生产经营者，", .duty, "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施"⟩, ⟨"", .ban, "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧废弃食用菌菌包"⟩⟩
theorem rule_afcd06292221_21 (a b : Evidence) :
    review check_afcd06292221_21 a b =
      (interpret check_afcd06292221_21.first.mode .yes, interpret check_afcd06292221_21.second.mode .yes) ↔
      (a.applies check_afcd06292221_21.first = .yes ∧ a.occurrence check_afcd06292221_21.first = .yes) ∧
      (b.applies check_afcd06292221_21.second = .yes ∧ b.occurrence check_afcd06292221_21.second = .yes) :=
  review_iff check_afcd06292221_21 a b
example : tests check_afcd06292221_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
