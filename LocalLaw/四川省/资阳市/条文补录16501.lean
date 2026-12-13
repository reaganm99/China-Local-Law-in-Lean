import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三十八条（节选）　公共收益管理应当单独列账，物业服务人或者业主委员会每半年至少公示一次业主共有部分收益的情况，任何人不得挪用、侵占业主共有部分收益。
并列分句核对义务与禁止
-/
def check_8a1feecfd901_38 : Rule :=
  ⟨⟨"公共收益管理", .duty, "单独列账，物业服务人或者业主委员会每半年至少公示一次业主共有部分收益的情况"⟩, ⟨"任何人", .ban, "挪用、侵占业主共有部分收益"⟩⟩
theorem rule_8a1feecfd901_38 (a b : Evidence) :
    review check_8a1feecfd901_38 a b =
      (interpret check_8a1feecfd901_38.first.mode .yes, interpret check_8a1feecfd901_38.second.mode .yes) ↔
      (a.applies check_8a1feecfd901_38.first = .yes ∧ a.occurrence check_8a1feecfd901_38.first = .yes) ∧
      (b.applies check_8a1feecfd901_38.second = .yes ∧ b.occurrence check_8a1feecfd901_38.second = .yes) :=
  review_iff check_8a1feecfd901_38 a b
example : tests check_8a1feecfd901_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
