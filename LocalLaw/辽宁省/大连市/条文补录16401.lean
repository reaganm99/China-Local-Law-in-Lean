import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第二十条（节选）　在不可移动文物上安装消防、报警、雷电灾害防御等装置或者设施，应当符合相关法律、法规和技术标准、规范的规定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6d93b3acc809_20 : Rule :=
  ⟨"在不可移动文物上安装消防、报警、雷电灾害防御等装置或者设施，", "本分句依上下文确定的适用主体", "", "符合相关法律、法规和技术标准、规范的规定", .duty⟩
theorem rule_6d93b3acc809_20 (e : Evidence) :
    review check_6d93b3acc809_20 e = outcome check_6d93b3acc809_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d93b3acc809_20.context = .yes ∧ e.party check_6d93b3acc809_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d93b3acc809_20.action = .yes ∧ qualification check_6d93b3acc809_20 e = .yes :=
  review_iff check_6d93b3acc809_20 e
example : tests check_6d93b3acc809_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十三条（节选）　向常务委员会提出地方性法规案，应当在常务委员会会议举行的三十日前提出；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36c6976a8d08_43 : Rule :=
  ⟨"向常务委员会提出地方性法规案，", "本分句依上下文确定的适用主体", "", "在常务委员会会议举行的三十日前提出", .duty⟩
theorem rule_36c6976a8d08_43 (e : Evidence) :
    review check_36c6976a8d08_43 e = outcome check_36c6976a8d08_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_36c6976a8d08_43.context = .yes ∧ e.party check_36c6976a8d08_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36c6976a8d08_43.action = .yes ∧ qualification check_36c6976a8d08_43 e = .yes :=
  review_iff check_36c6976a8d08_43 e
example : tests check_36c6976a8d08_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第六十九条（节选）　解释地方性法规应当坚持法制统一原则，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36c6976a8d08_69 : Rule :=
  ⟨"解释地方性法规", "本分句依上下文确定的适用主体", "", "坚持法制统一原则", .duty⟩
theorem rule_36c6976a8d08_69 (e : Evidence) :
    review check_36c6976a8d08_69 e = outcome check_36c6976a8d08_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_36c6976a8d08_69.context = .yes ∧ e.party check_36c6976a8d08_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36c6976a8d08_69.action = .yes ∧ qualification check_36c6976a8d08_69 e = .yes :=
  review_iff check_36c6976a8d08_69 e
example : tests check_36c6976a8d08_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十二条（节选）　干燥少雨季节，应当洒水，防止和减少扬尘。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9298c057eda6_12 : Rule :=
  ⟨"干燥少雨季节，", "本分句依上下文确定的适用主体", "", "洒水，防止和减少扬尘", .duty⟩
theorem rule_9298c057eda6_12 (e : Evidence) :
    review check_9298c057eda6_12 e = outcome check_9298c057eda6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9298c057eda6_12.context = .yes ∧ e.party check_9298c057eda6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9298c057eda6_12.action = .yes ∧ qualification check_9298c057eda6_12 e = .yes :=
  review_iff check_9298c057eda6_12 e
example : tests check_9298c057eda6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十六条（节选）　罚款应当使用财政部门统一制发的专用票据，罚款全部上缴国库。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3e1d093d421_26 : Rule :=
  ⟨"罚款", "本分句依上下文确定的适用主体", "", "使用财政部门统一制发的专用票据，罚款全部上缴国库", .duty⟩
theorem rule_a3e1d093d421_26 (e : Evidence) :
    review check_a3e1d093d421_26 e = outcome check_a3e1d093d421_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3e1d093d421_26.context = .yes ∧ e.party check_a3e1d093d421_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3e1d093d421_26.action = .yes ∧ qualification check_a3e1d093d421_26 e = .yes :=
  review_iff check_a3e1d093d421_26 e
example : tests check_a3e1d093d421_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十六条（节选）　特种海产品的增养殖生产，应当坚持管养采相结合，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dd30426d3c99_16 : Rule :=
  ⟨"特种海产品的增养殖生产，", "本分句依上下文确定的适用主体", "", "坚持管养采相结合", .duty⟩
theorem rule_dd30426d3c99_16 (e : Evidence) :
    review check_dd30426d3c99_16 e = outcome check_dd30426d3c99_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd30426d3c99_16.context = .yes ∧ e.party check_dd30426d3c99_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd30426d3c99_16.action = .yes ∧ qualification check_dd30426d3c99_16 e = .yes :=
  review_iff check_dd30426d3c99_16 e
example : tests check_dd30426d3c99_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十二条（节选）　禁止销售低于现行车用汽柴油标准的燃油，船舶、特殊工艺可按照国家有关规定执行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_320925f3caed_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "销售低于现行车用汽柴油标准的燃油，船舶、特殊工艺可按照国家有关规定执行", .ban⟩
theorem rule_320925f3caed_42 (e : Evidence) :
    review check_320925f3caed_42 e = outcome check_320925f3caed_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_320925f3caed_42.context = .yes ∧ e.party check_320925f3caed_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_320925f3caed_42.action = .yes ∧ qualification check_320925f3caed_42 e = .yes :=
  review_iff check_320925f3caed_42 e
example : tests check_320925f3caed_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第五十条（节选）　其他垃圾焚烧产生的热能应当通过发电、供热等方式进行利用。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f9a76a581cd_50 : Rule :=
  ⟨"其他垃圾焚烧产生的热能", "本分句依上下文确定的适用主体", "", "通过发电、供热等方式进行利用", .duty⟩
theorem rule_4f9a76a581cd_50 (e : Evidence) :
    review check_4f9a76a581cd_50 e = outcome check_4f9a76a581cd_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f9a76a581cd_50.context = .yes ∧ e.party check_4f9a76a581cd_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f9a76a581cd_50.action = .yes ∧ qualification check_4f9a76a581cd_50 e = .yes :=
  review_iff check_4f9a76a581cd_50 e
example : tests check_4f9a76a581cd_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十五条（节选）　经营种子的单位和个人，必须执行物价部门核定的价格标准，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11720c215635_15 : Rule :=
  ⟨"经营种子的单位和个人，", "本分句依上下文确定的适用主体", "", "执行物价部门核定的价格标准", .duty⟩
theorem rule_11720c215635_15 (e : Evidence) :
    review check_11720c215635_15 e = outcome check_11720c215635_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_11720c215635_15.context = .yes ∧ e.party check_11720c215635_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11720c215635_15.action = .yes ∧ qualification check_11720c215635_15 e = .yes :=
  review_iff check_11720c215635_15 e
example : tests check_11720c215635_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
