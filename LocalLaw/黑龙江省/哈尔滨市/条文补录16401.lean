import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第二十五条（节选）　确需进入的环卫等作业车辆、拉运货物车辆，应当服从街区管理机构的管理，按照指定时间和路线行驶，在指定位置停放。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e068ee31c40a_25 : Rule :=
  ⟨"确需进入的环卫等作业车辆、拉运货物车辆，", "本分句依上下文确定的适用主体", "", "服从街区管理机构的管理，按照指定时间和路线行驶，在指定位置停放", .duty⟩
theorem rule_e068ee31c40a_25 (e : Evidence) :
    review check_e068ee31c40a_25 e = outcome check_e068ee31c40a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e068ee31c40a_25.context = .yes ∧ e.party check_e068ee31c40a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e068ee31c40a_25.action = .yes ∧ qualification check_e068ee31c40a_25 e = .yes :=
  review_iff check_e068ee31c40a_25 e
example : tests check_e068ee31c40a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十一条（节选）　鼓励和支持单位和个人在符合结构、消防等专业管理要求和保护规划要求的前提下，可以通过开办博物馆、陈列馆，开展传统文化研究，从事民俗经营活动等方式保护性利用历史建筑，并享有经营收益。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_826390397154_61 : Rule :=
  ⟨"鼓励和支持单位和个人在符合结构、消防等专业管理要求和保护规划要求的前提下，", "本分句依上下文确定的适用主体", "", "通过开办博物馆、陈列馆，开展传统文化研究，从事民俗经营活动等方式保护性利用历史建筑，并享有经营收益", .choice⟩
theorem rule_826390397154_61 (e : Evidence) :
    review check_826390397154_61 e = outcome check_826390397154_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_826390397154_61.context = .yes ∧ e.party check_826390397154_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_826390397154_61.action = .yes ∧ qualification check_826390397154_61 e = .yes :=
  review_iff check_826390397154_61 e
example : tests check_826390397154_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第四十二条（节选）　禁止在滩涂、湿地范围内进行开垦耕种、挖掘地表植被以及擅自修建建筑物、构筑物等破坏行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89070957948b_42 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在滩涂、湿地范围内进行开垦耕种、挖掘地表植被以及擅自修建建筑物、构筑物等破坏行为", .ban⟩
theorem rule_89070957948b_42 (e : Evidence) :
    review check_89070957948b_42 e = outcome check_89070957948b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_89070957948b_42.context = .yes ∧ e.party check_89070957948b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89070957948b_42.action = .yes ∧ qualification check_89070957948b_42 e = .yes :=
  review_iff check_89070957948b_42 e
example : tests check_89070957948b_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第七条（节选）　居家养老服务设施应当设置在建筑低层，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e8c88a4fc02_7 : Rule :=
  ⟨"本条适用范围与共同条件", "居家养老服务设施", "", "设置在建筑低层", .duty⟩
theorem rule_4e8c88a4fc02_7 (e : Evidence) :
    review check_4e8c88a4fc02_7 e = outcome check_4e8c88a4fc02_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e8c88a4fc02_7.context = .yes ∧ e.party check_4e8c88a4fc02_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e8c88a4fc02_7.action = .yes ∧ qualification check_4e8c88a4fc02_7 e = .yes :=
  review_iff check_4e8c88a4fc02_7 e
example : tests check_4e8c88a4fc02_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十八条（节选）　市生态环境、水务、住房建设、卫生健康、农业农村、林业和草原、自然资源和规划、公安等部门应当与道里区、双城区、五常市人民政府建立联席会议、联合执法、应急联动、信息共享等相关制度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56d712278cb2_18 : Rule :=
  ⟨"本条适用范围与共同条件", "市生态环境、水务、住房建设、卫生健康、农业农村、林业和草原、自然资源和规划、公安等部门", "", "与道里区、双城区、五常市人民政府建立联席会议、联合执法、应急联动、信息共享等相关制度", .duty⟩
theorem rule_56d712278cb2_18 (e : Evidence) :
    review check_56d712278cb2_18 e = outcome check_56d712278cb2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_56d712278cb2_18.context = .yes ∧ e.party check_56d712278cb2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56d712278cb2_18.action = .yes ∧ qualification check_56d712278cb2_18 e = .yes :=
  review_iff check_56d712278cb2_18 e
example : tests check_56d712278cb2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十七条（节选）　从事丧葬用品生产、经营的单位和个人，应当严格按照审批范围生产、经营;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b7ca53c8619_27 : Rule :=
  ⟨"从事丧葬用品生产、经营的单位和个人，", "本分句依上下文确定的适用主体", "", "严格按照审批范围生产、经营", .duty⟩
theorem rule_1b7ca53c8619_27 (e : Evidence) :
    review check_1b7ca53c8619_27 e = outcome check_1b7ca53c8619_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b7ca53c8619_27.context = .yes ∧ e.party check_1b7ca53c8619_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b7ca53c8619_27.action = .yes ∧ qualification check_1b7ca53c8619_27 e = .yes :=
  review_iff check_1b7ca53c8619_27 e
example : tests check_1b7ca53c8619_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十一条（节选）　在政府工程建设项目招标投标、政府采购、国有土地和矿业权出让、国有产权交易等过程中，除国家另有规定外，不得设置限制或者排斥民营企业的条件。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_afde33c0db01_11 : Rule :=
  ⟨"在政府工程建设项目招标投标、政府采购、国有土地和矿业权出让、国有产权交易等过程中，除国家另有规定外，", "本分句依上下文确定的适用主体", "", "设置限制或者排斥民营企业的条件", .ban⟩
theorem rule_afde33c0db01_11 (e : Evidence) :
    review check_afde33c0db01_11 e = outcome check_afde33c0db01_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_afde33c0db01_11.context = .yes ∧ e.party check_afde33c0db01_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afde33c0db01_11.action = .yes ∧ qualification check_afde33c0db01_11 e = .yes :=
  review_iff check_afde33c0db01_11 e
example : tests check_afde33c0db01_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十五条（节选）　禁止任何单位和个人毁坏或者擅自采伐林木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11efe21df3fe_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人毁坏或者擅自采伐林木", .ban⟩
theorem rule_11efe21df3fe_15 (e : Evidence) :
    review check_11efe21df3fe_15 e = outcome check_11efe21df3fe_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_11efe21df3fe_15.context = .yes ∧ e.party check_11efe21df3fe_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11efe21df3fe_15.action = .yes ∧ qualification check_11efe21df3fe_15 e = .yes :=
  review_iff check_11efe21df3fe_15 e
example : tests check_11efe21df3fe_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
