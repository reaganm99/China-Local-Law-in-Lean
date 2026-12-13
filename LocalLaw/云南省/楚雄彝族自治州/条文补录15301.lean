import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第十五条（节选）　规模化畜禽养殖场、养殖小区应当配套建设粪便、污水处理设施，确保设施正常运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d36481cb91_15 : Rule :=
  ⟨"规模化畜禽养殖场、养殖小区", "本分句依上下文确定的适用主体", "", "配套建设粪便、污水处理设施，确保设施正常运行", .duty⟩
theorem rule_d0d36481cb91_15 (e : Evidence) :
    review check_d0d36481cb91_15 e = outcome check_d0d36481cb91_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d36481cb91_15.context = .yes ∧ e.party check_d0d36481cb91_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d36481cb91_15.action = .yes ∧ qualification check_d0d36481cb91_15 e = .yes :=
  review_iff check_d0d36481cb91_15 e
example : tests check_d0d36481cb91_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第十七条（节选）　农药、化肥等农用化学物品的包装物以及农用薄膜、育苗器具等农业废弃物应当安全及时处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d36481cb91_17 : Rule :=
  ⟨"农药、化肥等农用化学物品的包装物以及农用薄膜、育苗器具等农业废弃物", "本分句依上下文确定的适用主体", "", "安全及时处置", .duty⟩
theorem rule_d0d36481cb91_17 (e : Evidence) :
    review check_d0d36481cb91_17 e = outcome check_d0d36481cb91_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d36481cb91_17.context = .yes ∧ e.party check_d0d36481cb91_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d36481cb91_17.action = .yes ∧ qualification check_d0d36481cb91_17 e = .yes :=
  review_iff check_d0d36481cb91_17 e
example : tests check_d0d36481cb91_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十六条（节选）　经土林管理机构批准，一级保护区可以设置必要的科学考察路线、观察监测点、标识标牌，按照经批准的规划建设人行步道和必要的保护设施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bbf0491bf909_16 : Rule :=
  ⟨"经土林管理机构批准，一级保护区", "本分句依上下文确定的适用主体", "", "设置必要的科学考察路线、观察监测点、标识标牌，按照经批准的规划建设人行步道和必要的保护设施", .choice⟩
theorem rule_bbf0491bf909_16 (e : Evidence) :
    review check_bbf0491bf909_16 e = outcome check_bbf0491bf909_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf0491bf909_16.context = .yes ∧ e.party check_bbf0491bf909_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf0491bf909_16.action = .yes ∧ qualification check_bbf0491bf909_16 e = .yes :=
  review_iff check_bbf0491bf909_16 e
example : tests check_bbf0491bf909_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第三十六条（节选）　携带大型犬、烈性犬以外的其它犬只出户应当牵系，及时清除粪便。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64ed5c446ae3_36 : Rule :=
  ⟨"携带大型犬、烈性犬以外的其它犬只出户", "本分句依上下文确定的适用主体", "", "牵系，及时清除粪便", .duty⟩
theorem rule_64ed5c446ae3_36 (e : Evidence) :
    review check_64ed5c446ae3_36 e = outcome check_64ed5c446ae3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_36.context = .yes ∧ e.party check_64ed5c446ae3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_36.action = .yes ∧ qualification check_64ed5c446ae3_36 e = .yes :=
  review_iff check_64ed5c446ae3_36 e
example : tests check_64ed5c446ae3_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
