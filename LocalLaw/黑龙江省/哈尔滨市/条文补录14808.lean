import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第二十七条（节选）　公交企业应当对安全员、驾驶员发现的问题及时进行整改，整改不合格的不得营运。
同句分段核对义务与禁止
-/
def check_b5fb1aad4ce3_27 : Rule :=
  ⟨⟨"公交企业", .duty, "对安全员、驾驶员发现的问题及时进行整改"⟩, ⟨"整改不合格的", .ban, "营运"⟩⟩
theorem rule_b5fb1aad4ce3_27 (a b : Evidence) :
    review check_b5fb1aad4ce3_27 a b =
      (interpret check_b5fb1aad4ce3_27.first.mode .yes, interpret check_b5fb1aad4ce3_27.second.mode .yes) ↔
      (a.applies check_b5fb1aad4ce3_27.first = .yes ∧ a.occurrence check_b5fb1aad4ce3_27.first = .yes) ∧
      (b.applies check_b5fb1aad4ce3_27.second = .yes ∧ b.occurrence check_b5fb1aad4ce3_27.second = .yes) :=
  review_iff check_b5fb1aad4ce3_27 a b
example : tests check_b5fb1aad4ce3_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
