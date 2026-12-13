import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十七条（节选）　用集体资产参股、联营、合资经营，应当清查资产，清查债权债务，由会计事务所或者审计事务所进行资产评估。
分句前提与独立义务核查
-/
def check_e89f1cef2b5d_17 : Rule :=
  ⟨"用集体资产参股、联营、合资经营，", "本分句依上下文确定的适用主体", "", "清查资产", .duty⟩
theorem rule_e89f1cef2b5d_17 (e : Evidence) :
    review check_e89f1cef2b5d_17 e = outcome check_e89f1cef2b5d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89f1cef2b5d_17.context = .yes ∧ e.party check_e89f1cef2b5d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89f1cef2b5d_17.action = .yes ∧ qualification check_e89f1cef2b5d_17 e = .yes :=
  review_iff check_e89f1cef2b5d_17 e
example : tests check_e89f1cef2b5d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十八条（节选）　选区可以按照便于召开会议和讨论协商问题的原则，划分若干选民小组，由本组选民推选正、副组长，主持选民小组会议。
分句前提与独立选择许可核查
-/
def check_ca5e1d356da0_18 : Rule :=
  ⟨"选区", "本分句依上下文确定的适用主体", "", "按照便于召开会议和讨论协商问题的原则", .choice⟩
theorem rule_ca5e1d356da0_18 (e : Evidence) :
    review check_ca5e1d356da0_18 e = outcome check_ca5e1d356da0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5e1d356da0_18.context = .yes ∧ e.party check_ca5e1d356da0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5e1d356da0_18.action = .yes ∧ qualification check_ca5e1d356da0_18 e = .yes :=
  review_iff check_ca5e1d356da0_18 e
example : tests check_ca5e1d356da0_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第二十四条（节选）　经营丧葬用品应当明码标价，由市和区民政局会同物价、工商行政管理部门予以监督。
分句前提与独立义务核查
-/
def check_fcc798a40ffb_24 : Rule :=
  ⟨"经营丧葬用品", "本分句依上下文确定的适用主体", "", "明码标价", .duty⟩
theorem rule_fcc798a40ffb_24 (e : Evidence) :
    review check_fcc798a40ffb_24 e = outcome check_fcc798a40ffb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcc798a40ffb_24.context = .yes ∧ e.party check_fcc798a40ffb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcc798a40ffb_24.action = .yes ∧ qualification check_fcc798a40ffb_24 e = .yes :=
  review_iff check_fcc798a40ffb_24 e
example : tests check_fcc798a40ffb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十二条（节选）　河湖治理及保护管理规划应当包括河湖现状分析，防洪标准及除涝、排水要求，河湖开发利用原则、水功能区划及水质保护目标，河湖治理及保护管理任务、措施和实施方案，限制或者禁止开发、利用的项目等内容。
分句前提与独立义务核查
-/
def check_67ba9cb96090_12 : Rule :=
  ⟨"本条适用范围与共同条件", "河湖治理及保护管理规划", "", "包括河湖现状分析", .duty⟩
theorem rule_67ba9cb96090_12 (e : Evidence) :
    review check_67ba9cb96090_12 e = outcome check_67ba9cb96090_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_67ba9cb96090_12.context = .yes ∧ e.party check_67ba9cb96090_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67ba9cb96090_12.action = .yes ∧ qualification check_67ba9cb96090_12 e = .yes :=
  review_iff check_67ba9cb96090_12 e
example : tests check_67ba9cb96090_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第五条（节选）　司法行政、新闻、文化等部门和工会、共青团、妇女联合会等人民团体，应当进行禁止赌博的社会宣传教育工作。
分句前提与独立义务核查
-/
def check_2b21dabd7d8d_5 : Rule :=
  ⟨"司法行政、新闻、文化等部门和工会、共青团、妇女联合会等人民团体，", "本分句依上下文确定的适用主体", "", "进行禁止赌博的社会宣传教育工作", .duty⟩
theorem rule_2b21dabd7d8d_5 (e : Evidence) :
    review check_2b21dabd7d8d_5 e = outcome check_2b21dabd7d8d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b21dabd7d8d_5.context = .yes ∧ e.party check_2b21dabd7d8d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b21dabd7d8d_5.action = .yes ∧ qualification check_2b21dabd7d8d_5 e = .yes :=
  review_iff check_2b21dabd7d8d_5 e
example : tests check_2b21dabd7d8d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第六条（节选）　居民委员会、村民委员会应当把禁止赌博列入居民公约、村规民约，进行宣传教育，防止赌博发生。
分句前提与独立义务核查
-/
def check_2b21dabd7d8d_6 : Rule :=
  ⟨"本条适用范围与共同条件", "居民委员会、村民委员会", "", "把禁止赌博列入居民公约、村规民约", .duty⟩
theorem rule_2b21dabd7d8d_6 (e : Evidence) :
    review check_2b21dabd7d8d_6 e = outcome check_2b21dabd7d8d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b21dabd7d8d_6.context = .yes ∧ e.party check_2b21dabd7d8d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b21dabd7d8d_6.action = .yes ∧ qualification check_2b21dabd7d8d_6 e = .yes :=
  review_iff check_2b21dabd7d8d_6 e
example : tests check_2b21dabd7d8d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第七条（节选）　机关、团体、企业事业单位主管负责人应当对本单位人员进行禁止赌博的教育，发现赌博活动应当立即制止，并报告和协助公安机关查处。
分句前提与独立义务核查
-/
def check_2b21dabd7d8d_7 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位主管负责人", "", "对本单位人员进行禁止赌博的教育", .duty⟩
theorem rule_2b21dabd7d8d_7 (e : Evidence) :
    review check_2b21dabd7d8d_7 e = outcome check_2b21dabd7d8d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b21dabd7d8d_7.context = .yes ∧ e.party check_2b21dabd7d8d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b21dabd7d8d_7.action = .yes ∧ qualification check_2b21dabd7d8d_7 e = .yes :=
  review_iff check_2b21dabd7d8d_7 e
example : tests check_2b21dabd7d8d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
