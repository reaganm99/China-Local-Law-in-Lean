import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第九条（节选）　在弘扬社会正气方面，倡导下列行为规范：（一）参与扶贫、济困、救灾等慈善公益活动；（二）参与无偿献血；（三）参与同自身能力相适应的见义勇为；（四）参加志愿服务活动；（五）孝敬父母，尊敬长辈；（六）夫妻平等，互相忠诚，相互扶持，互敬互爱；（七）关爱老年人、未成年人和残疾人，加强心理辅导；（八）其他弘扬社会正气的行为规范。
按项核对政策支持
-/
def check_14bbec03dc81_9 : Rule :=
  ⟨"在弘扬社会正气方面，倡导下列行为规范：", .support, ["参与扶贫、济困、救灾等慈善公益活动", "参与无偿献血", "参与同自身能力相适应的见义勇为", "参加志愿服务活动", "孝敬父母，尊敬长辈", "夫妻平等，互相忠诚，相互扶持，互敬互爱", "关爱老年人、未成年人和残疾人，加强心理辅导", "其他弘扬社会正气的行为规范"]⟩
theorem rule_14bbec03dc81_9 (i : Nat) (e : Evidence) :
    review check_14bbec03dc81_9 i e = positive check_14bbec03dc81_9.mode ↔
    e.scope check_14bbec03dc81_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14bbec03dc81_9 i e
example : tests check_14bbec03dc81_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十一条（节选）　在文明出行方面，遵守下列行为规范：（一）按照交通信号灯指示通行，不得在道路上兜售、发送物品或者乞讨；（二）公共交通驾驶员用语文明、规范服务，保持车内整洁和卫生；（三）公交车、出租车、网约车不得甩客、欺客和拒载；（四）驾驶机动车行经积水路段减速通行；（五）乘坐公共交通工具，主动让座，不外放电子设备声音，不妨碍驾驶人驾驶；（六）其他文明出行行为规范。
按项核对办理规定
-/
def check_14bbec03dc81_11 : Rule :=
  ⟨"在文明出行方面，遵守下列行为规范：", .standard, ["按照交通信号灯指示通行，不得在道路上兜售、发送物品或者乞讨", "公共交通驾驶员用语文明、规范服务，保持车内整洁和卫生", "公交车、出租车、网约车不得甩客、欺客和拒载", "驾驶机动车行经积水路段减速通行", "乘坐公共交通工具，主动让座，不外放电子设备声音，不妨碍驾驶人驾驶", "其他文明出行行为规范"]⟩
theorem rule_14bbec03dc81_11 (i : Nat) (e : Evidence) :
    review check_14bbec03dc81_11 i e = positive check_14bbec03dc81_11.mode ↔
    e.scope check_14bbec03dc81_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14bbec03dc81_11 i e
example : tests check_14bbec03dc81_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十二条（节选）　在移风易俗方面，遵守下列行为规范：（一）邻里和睦相处，协商解决矛盾，不用污言秽语谩骂争吵；（二）节俭文明操办红白事，诵经、祈福的人数、时间适度；（三）文明祭祀，不在禁止的区域燃酥油灯、点香烧蜡、焚烧冥纸、投放祭品；（四）其他移风易俗的行为规范。
按项核对办理规定
-/
def check_14bbec03dc81_12 : Rule :=
  ⟨"在移风易俗方面，遵守下列行为规范：", .standard, ["邻里和睦相处，协商解决矛盾，不用污言秽语谩骂争吵", "节俭文明操办红白事，诵经、祈福的人数、时间适度", "文明祭祀，不在禁止的区域燃酥油灯、点香烧蜡、焚烧冥纸、投放祭品", "其他移风易俗的行为规范"]⟩
theorem rule_14bbec03dc81_12 (i : Nat) (e : Evidence) :
    review check_14bbec03dc81_12 i e = positive check_14bbec03dc81_12.mode ↔
    e.scope check_14bbec03dc81_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14bbec03dc81_12 i e
example : tests check_14bbec03dc81_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十五条（节选）　在文明旅游方面，遵守下列行为规范：（一）保护文物古迹、风景名胜、旅游设施，遵守景区、景点规定；（二）商品经营者和服务提供者不得向旅游者提供有违社会公德的商品和服务项目，诚信经营，公平竞争，明码标价，不欺骗欺诈消费者；（三）旅行社和导游应当遵守职业道德、文明诚信服务；（四）其他文明旅游的行为规范。
按项核对办理规定
-/
def check_14bbec03dc81_15 : Rule :=
  ⟨"在文明旅游方面，遵守下列行为规范：", .standard, ["保护文物古迹、风景名胜、旅游设施，遵守景区、景点规定", "商品经营者和服务提供者不得向旅游者提供有违社会公德的商品和服务项目，诚信经营，公平竞争，明码标价，不欺骗欺诈消费者", "旅行社和导游应当遵守职业道德、文明诚信服务", "其他文明旅游的行为规范"]⟩
theorem rule_14bbec03dc81_15 (i : Nat) (e : Evidence) :
    review check_14bbec03dc81_15 i e = positive check_14bbec03dc81_15.mode ↔
    e.scope check_14bbec03dc81_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14bbec03dc81_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14bbec03dc81_15 i e
example : tests check_14bbec03dc81_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
