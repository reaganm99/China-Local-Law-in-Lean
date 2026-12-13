import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十三条（节选）　代表联名提出议案，领衔代表应当向参加联名附议的代表分别提供议案文本，
首项明确行为的履行义务
-/
def check_d7a4c312e6e7_13 : Rule :=
  ⟨"代表联名提出议案", "领衔代表", "", "向参加联名附议的代表分别提供议案文本", .duty⟩
theorem rule_d7a4c312e6e7_13 (e : Evidence) :
    review check_d7a4c312e6e7_13 e = outcome check_d7a4c312e6e7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7a4c312e6e7_13.context = .yes ∧ e.party check_d7a4c312e6e7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7a4c312e6e7_13.action = .yes ∧ qualification check_d7a4c312e6e7_13 e = .yes :=
  review_iff check_d7a4c312e6e7_13 e
example : tests check_d7a4c312e6e7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十三条（节选）　编制修建性详细规划应当符合详细规划，
首项明确行为的履行义务
-/
def check_d8950c058a24_13 : Rule :=
  ⟨"本条适用范围与共同条件", "编制修建性详细规划", "", "符合详细规划", .duty⟩
theorem rule_d8950c058a24_13 (e : Evidence) :
    review check_d8950c058a24_13 e = outcome check_d8950c058a24_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8950c058a24_13.context = .yes ∧ e.party check_d8950c058a24_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8950c058a24_13.action = .yes ∧ qualification check_d8950c058a24_13 e = .yes :=
  review_iff check_d8950c058a24_13 e
example : tests check_d8950c058a24_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十八条（节选）　市、县（区）人民政府应当按照实际需要设立犬只收容留检机构，
首项明确行为的履行义务
-/
def check_5432534a8641_38 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "按照实际需要设立犬只收容留检机构", .duty⟩
theorem rule_5432534a8641_38 (e : Evidence) :
    review check_5432534a8641_38 e = outcome check_5432534a8641_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5432534a8641_38.context = .yes ∧ e.party check_5432534a8641_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5432534a8641_38.action = .yes ∧ qualification check_5432534a8641_38 e = .yes :=
  review_iff check_5432534a8641_38 e
example : tests check_5432534a8641_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十条（节选）　无障碍通行设施应当规范建设，
首项明确行为的履行义务
-/
def check_c4f271ab3711_10 : Rule :=
  ⟨"本条适用范围与共同条件", "无障碍通行设施", "", "规范建设", .duty⟩
theorem rule_c4f271ab3711_10 (e : Evidence) :
    review check_c4f271ab3711_10 e = outcome check_c4f271ab3711_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f271ab3711_10.context = .yes ∧ e.party check_c4f271ab3711_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f271ab3711_10.action = .yes ∧ qualification check_c4f271ab3711_10 e = .yes :=
  review_iff check_c4f271ab3711_10 e
example : tests check_c4f271ab3711_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十五条（节选）　旅游者进行旅游活动，应当遵守法律、法规规定，
首项明确行为的履行义务
-/
def check_6749ea80942f_15 : Rule :=
  ⟨"旅游者进行旅游活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规规定", .duty⟩
theorem rule_6749ea80942f_15 (e : Evidence) :
    review check_6749ea80942f_15 e = outcome check_6749ea80942f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6749ea80942f_15.context = .yes ∧ e.party check_6749ea80942f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6749ea80942f_15.action = .yes ∧ qualification check_6749ea80942f_15 e = .yes :=
  review_iff check_6749ea80942f_15 e
example : tests check_6749ea80942f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十五条（节选）　市、县（区）人民政府应当采用新技术、新产品、新措施，
首项明确行为的履行义务
-/
def check_e5835f755be7_15 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "采用新技术、新产品、新措施", .duty⟩
theorem rule_e5835f755be7_15 (e : Evidence) :
    review check_e5835f755be7_15 e = outcome check_e5835f755be7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5835f755be7_15.context = .yes ∧ e.party check_e5835f755be7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5835f755be7_15.action = .yes ∧ qualification check_e5835f755be7_15 e = .yes :=
  review_iff check_e5835f755be7_15 e
example : tests check_e5835f755be7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十条（节选）　新闻媒体应当发挥新闻舆论的宣传、教育、引导作用，
首项明确行为的履行义务
-/
def check_2efcf87bd8c9_10 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "发挥新闻舆论的宣传、教育、引导作用", .duty⟩
theorem rule_2efcf87bd8c9_10 (e : Evidence) :
    review check_2efcf87bd8c9_10 e = outcome check_2efcf87bd8c9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2efcf87bd8c9_10.context = .yes ∧ e.party check_2efcf87bd8c9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2efcf87bd8c9_10.action = .yes ∧ qualification check_2efcf87bd8c9_10 e = .yes :=
  review_iff check_2efcf87bd8c9_10 e
example : tests check_2efcf87bd8c9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
