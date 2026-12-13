import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十条（节选）　县（市、区）人民政府古树名木主管部门应当为古树名木设置并悬挂保护标牌，保护标牌应当标明古树名木中文名称、学名、科属、树龄、保护级别、编号、挂牌单位、挂牌时间等内容。
同句分段核对义务与义务
-/
def check_2933b2590f2b_10 : Rule :=
  ⟨⟨"县（市、区）人民政府古树名木主管部门", .duty, "为古树名木设置并悬挂保护标牌"⟩, ⟨"保护标牌", .duty, "标明古树名木中文名称、学名、科属、树龄、保护级别、编号、挂牌单位、挂牌时间等内容"⟩⟩
theorem rule_2933b2590f2b_10 (a b : Evidence) :
    review check_2933b2590f2b_10 a b =
      (interpret check_2933b2590f2b_10.first.mode .yes, interpret check_2933b2590f2b_10.second.mode .yes) ↔
      (a.applies check_2933b2590f2b_10.first = .yes ∧ a.occurrence check_2933b2590f2b_10.first = .yes) ∧
      (b.applies check_2933b2590f2b_10.second = .yes ∧ b.occurrence check_2933b2590f2b_10.second = .yes) :=
  review_iff check_2933b2590f2b_10 a b
example : tests check_2933b2590f2b_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
