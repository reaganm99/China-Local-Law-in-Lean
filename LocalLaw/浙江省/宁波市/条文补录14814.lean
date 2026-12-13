import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第五条（节选）　台湾同胞投资者可以委托亲友作为其投资的代理人，代理人应当持有具有法律效力的授权委托书。
同句分段核对可选行为与义务
-/
def check_3009c9eba3c9_5 : Rule :=
  ⟨⟨"台湾同胞投资者", .option, "委托亲友作为其投资的代理人"⟩, ⟨"代理人", .duty, "持有具有法律效力的授权委托书"⟩⟩
theorem rule_3009c9eba3c9_5 (a b : Evidence) :
    review check_3009c9eba3c9_5 a b =
      (interpret check_3009c9eba3c9_5.first.mode .yes, interpret check_3009c9eba3c9_5.second.mode .yes) ↔
      (a.applies check_3009c9eba3c9_5.first = .yes ∧ a.occurrence check_3009c9eba3c9_5.first = .yes) ∧
      (b.applies check_3009c9eba3c9_5.second = .yes ∧ b.occurrence check_3009c9eba3c9_5.second = .yes) :=
  review_iff check_3009c9eba3c9_5 a b
example : tests check_3009c9eba3c9_5 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第六条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业），也可以采取法律、行政法规或者国务院规定的其他投资形式。
同句分段核对可选行为与可选行为
-/
def check_3009c9eba3c9_6 : Rule :=
  ⟨⟨"台湾同胞投资，", .option, "举办全部或者部分由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业）"⟩, ⟨"也", .option, "采取法律、行政法规或者国务院规定的其他投资形式"⟩⟩
theorem rule_3009c9eba3c9_6 (a b : Evidence) :
    review check_3009c9eba3c9_6 a b =
      (interpret check_3009c9eba3c9_6.first.mode .yes, interpret check_3009c9eba3c9_6.second.mode .yes) ↔
      (a.applies check_3009c9eba3c9_6.first = .yes ∧ a.occurrence check_3009c9eba3c9_6.first = .yes) ∧
      (b.applies check_3009c9eba3c9_6.second = .yes ∧ b.occurrence check_3009c9eba3c9_6.second = .yes) :=
  review_iff check_3009c9eba3c9_6 a b
example : tests check_3009c9eba3c9_6 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
