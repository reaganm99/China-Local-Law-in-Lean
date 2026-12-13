import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十一条（节选）　通过种植和养殖相结合的方式对畜禽养殖废弃物进行消纳利用的，可以自行配套耕地、林地等对畜禽养殖粪污就近就地进行消纳利用，也可以通过与养殖、种植经营组织和个人签订消纳协议进行异地消纳利用。
相邻行为分别核对可选行为与可选行为
-/
def check_212ff0d5ddb7_21 : Rule :=
  ⟨⟨"通过种植和养殖相结合的方式对畜禽养殖废弃物进行消纳利用的，", .option, "自行配套耕地、林地等对畜禽养殖粪污就近就地进行消纳利用"⟩, ⟨"也", .option, "通过与养殖、种植经营组织和个人签订消纳协议进行异地消纳利用"⟩⟩
theorem rule_212ff0d5ddb7_21 (a b : Evidence) :
    review check_212ff0d5ddb7_21 a b =
      (interpret check_212ff0d5ddb7_21.first.mode .yes, interpret check_212ff0d5ddb7_21.second.mode .yes) ↔
      (a.applies check_212ff0d5ddb7_21.first = .yes ∧ a.occurrence check_212ff0d5ddb7_21.first = .yes) ∧
      (b.applies check_212ff0d5ddb7_21.second = .yes ∧ b.occurrence check_212ff0d5ddb7_21.second = .yes) :=
  review_iff check_212ff0d5ddb7_21 a b
example : tests check_212ff0d5ddb7_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
