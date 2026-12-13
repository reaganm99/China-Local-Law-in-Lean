import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十条（节选）　编制立法规划和立法计划，按以下程序办理：（一）国家机关、社会团体、企业事业单位和其他组织以及公民可以向常务委员会提出立法项目建议；（二）常务委员会法制工作委员会广泛收集社会各界提出的立法项目建议，进行论证评估、科学编制，形成立法规划和立法计划草案；（三）立法规划和立法计划由主任会议通过，印发常务委员会组成人员，向社会公布。
按项核对办理规定
-/
def check_0230585ca992_10 : Rule :=
  ⟨"编制立法规划和立法计划，按以下程序办理：", .standard, ["国家机关、社会团体、企业事业单位和其他组织以及公民可以向常务委员会提出立法项目建议", "常务委员会法制工作委员会广泛收集社会各界提出的立法项目建议，进行论证评估、科学编制，形成立法规划和立法计划草案", "立法规划和立法计划由主任会议通过，印发常务委员会组成人员，向社会公布"]⟩
theorem rule_0230585ca992_10 (i : Nat) (e : Evidence) :
    review check_0230585ca992_10 i e = positive check_0230585ca992_10.mode ↔
    e.scope check_0230585ca992_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0230585ca992_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0230585ca992_10 i e
example : tests check_0230585ca992_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十九条（节选）　拆除、改建、装饰装修下列建（构）筑物，应当通过听证会、讨论会等形式广泛听取公众、有关部门和专家的意见：（一）具有代表性风格的建（构）筑物；（二）具有地方文化特色的建（构）筑物；（三）历史保护和其他具有历史价值的建（构）筑物。
按项核对办理要求
-/
def check_049b5ff1637b_19 : Rule :=
  ⟨"拆除、改建、装饰装修下列建（构）筑物，应当通过听证会、讨论会等形式广泛听取公众、有关部门和专家的意见：", .duty, ["具有代表性风格的建（构）筑物", "具有地方文化特色的建（构）筑物", "历史保护和其他具有历史价值的建（构）筑物"]⟩
theorem rule_049b5ff1637b_19 (i : Nat) (e : Evidence) :
    review check_049b5ff1637b_19 i e = positive check_049b5ff1637b_19.mode ↔
    e.scope check_049b5ff1637b_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_049b5ff1637b_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_049b5ff1637b_19 i e
example : tests check_049b5ff1637b_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
