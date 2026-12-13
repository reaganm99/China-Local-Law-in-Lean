import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第十二条（节选）　居住小区边界三百米半径内应当规划建设五百平方米以上的公园绿地，居住小区边界五百米半径内应当规划建设两千平方米以上的公园绿地。
同句分段核对义务与义务
-/
def check_7d6264079e64_12 : Rule :=
  ⟨⟨"居住小区边界三百米半径内", .duty, "规划建设五百平方米以上的公园绿地"⟩, ⟨"居住小区边界五百米半径内", .duty, "规划建设两千平方米以上的公园绿地"⟩⟩
theorem rule_7d6264079e64_12 (a b : Evidence) :
    review check_7d6264079e64_12 a b =
      (interpret check_7d6264079e64_12.first.mode .yes, interpret check_7d6264079e64_12.second.mode .yes) ↔
      (a.applies check_7d6264079e64_12.first = .yes ∧ a.occurrence check_7d6264079e64_12.first = .yes) ∧
      (b.applies check_7d6264079e64_12.second = .yes ∧ b.occurrence check_7d6264079e64_12.second = .yes) :=
  review_iff check_7d6264079e64_12 a b
example : tests check_7d6264079e64_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
