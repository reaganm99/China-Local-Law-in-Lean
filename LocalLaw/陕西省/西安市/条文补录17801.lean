import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十一条（节选）　城乡规划区内已建成或者规划的公园、绿地、广场、道路、体育场馆、影剧院、停车场、供电、供水、供气及市容环卫设施等公共用地，必须按规划予以保留，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9ea1e6622f2_31 : Rule :=
  ⟨"城乡规划区内已建成或者规划的公园、绿地、广场、道路、体育场馆、影剧院、停车场、供电、供水、供气及市容环卫设施等公共用地，", "本分句依上下文确定的适用主体", "", "按规划予以保留", .duty⟩
theorem rule_c9ea1e6622f2_31 (e : Evidence) :
    review check_c9ea1e6622f2_31 e = outcome check_c9ea1e6622f2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9ea1e6622f2_31.context = .yes ∧ e.party check_c9ea1e6622f2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9ea1e6622f2_31.action = .yes ∧ qualification check_c9ea1e6622f2_31 e = .yes :=
  review_iff check_c9ea1e6622f2_31 e
example : tests check_c9ea1e6622f2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第五十七条（节选）　依照本条例第五十条第一项、第九项规定进行处罚后，当事人仍不改正违法行为，城市管理部门可以没收违法活动的物品和工具。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ea097c8c981_57 : Rule :=
  ⟨"依照本条例第五十条第一项、第九项规定进行处罚后，当事人仍不改正违法行为", "城市管理部门", "", "没收违法活动的物品和工具", .choice⟩
theorem rule_1ea097c8c981_57 (e : Evidence) :
    review check_1ea097c8c981_57 e = outcome check_1ea097c8c981_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea097c8c981_57.context = .yes ∧ e.party check_1ea097c8c981_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea097c8c981_57.action = .yes ∧ qualification check_1ea097c8c981_57 e = .yes :=
  review_iff check_1ea097c8c981_57 e
example : tests check_1ea097c8c981_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十六条（节选）　配套设立专用烟道的居民住宅楼、商住综合楼，居民家庭和有关单位应当通过专用烟道排放油烟，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb6296618fdc_56 : Rule :=
  ⟨"配套设立专用烟道的居民住宅楼、商住综合楼", "居民家庭和有关单位", "", "通过专用烟道排放油烟", .duty⟩
theorem rule_cb6296618fdc_56 (e : Evidence) :
    review check_cb6296618fdc_56 e = outcome check_cb6296618fdc_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6296618fdc_56.context = .yes ∧ e.party check_cb6296618fdc_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6296618fdc_56.action = .yes ∧ qualification check_cb6296618fdc_56 e = .yes :=
  review_iff check_cb6296618fdc_56 e
example : tests check_cb6296618fdc_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十条（节选）　本市城市建成区内的建设工程应当使用预拌混凝土和预拌砂浆，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dda4074896c1_10 : Rule :=
  ⟨"本市城市建成区内的建设工程", "本分句依上下文确定的适用主体", "", "使用预拌混凝土和预拌砂浆", .duty⟩
theorem rule_dda4074896c1_10 (e : Evidence) :
    review check_dda4074896c1_10 e = outcome check_dda4074896c1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dda4074896c1_10.context = .yes ∧ e.party check_dda4074896c1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dda4074896c1_10.action = .yes ∧ qualification check_dda4074896c1_10 e = .yes :=
  review_iff check_dda4074896c1_10 e
example : tests check_dda4074896c1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
