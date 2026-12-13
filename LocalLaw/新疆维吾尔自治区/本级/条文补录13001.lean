import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第二条（节选）　少数民族公民的结婚年龄，男不得早于二十周岁，女不得早于十八周岁。
同句分段核对禁止与禁止
-/
def check_886bbaeca13d_2 : Rule :=
  ⟨⟨"少数民族公民的结婚年龄，男", .ban, "早于二十周岁"⟩, ⟨"女", .ban, "早于十八周岁"⟩⟩
theorem rule_886bbaeca13d_2 (a b : Evidence) :
    review check_886bbaeca13d_2 a b =
      (interpret check_886bbaeca13d_2.first.mode .yes, interpret check_886bbaeca13d_2.second.mode .yes) ↔
      (a.applies check_886bbaeca13d_2.first = .yes ∧ a.occurrence check_886bbaeca13d_2.first = .yes) ∧
      (b.applies check_886bbaeca13d_2.second = .yes ∧ b.occurrence check_886bbaeca13d_2.second = .yes) :=
  review_iff check_886bbaeca13d_2 a b
example : tests check_886bbaeca13d_2 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
