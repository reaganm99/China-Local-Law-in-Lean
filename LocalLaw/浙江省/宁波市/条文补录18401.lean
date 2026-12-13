import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十七条（节选）　物业服务企业应当建立健全物业共用部位、共用设施设备运行状况的检查维护制度，
首项明确行为的履行义务
-/
def check_b4d71d310d83_67 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业", "", "建立健全物业共用部位、共用设施设备运行状况的检查维护制度", .duty⟩
theorem rule_b4d71d310d83_67 (e : Evidence) :
    review check_b4d71d310d83_67 e = outcome check_b4d71d310d83_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d71d310d83_67.context = .yes ∧ e.party check_b4d71d310d83_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d71d310d83_67.action = .yes ∧ qualification check_b4d71d310d83_67 e = .yes :=
  review_iff check_b4d71d310d83_67 e
example : tests check_b4d71d310d83_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当做好养犬管理的相关工作，
首项明确行为的履行义务
-/
def check_7b35da58f37a_7 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "做好养犬管理的相关工作", .duty⟩
theorem rule_7b35da58f37a_7 (e : Evidence) :
    review check_7b35da58f37a_7 e = outcome check_7b35da58f37a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b35da58f37a_7.context = .yes ∧ e.party check_7b35da58f37a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b35da58f37a_7.action = .yes ∧ qualification check_7b35da58f37a_7 e = .yes :=
  review_iff check_7b35da58f37a_7 e
example : tests check_7b35da58f37a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第七条（节选）　出租人、承租人是出租房安全管理责任主体，应当遵守出租房安全管理规定，
首项明确行为的履行义务
-/
def check_51ede8742c23_7 : Rule :=
  ⟨"出租人、承租人是出租房安全管理责任主体，", "本分句依上下文确定的适用主体", "", "遵守出租房安全管理规定", .duty⟩
theorem rule_51ede8742c23_7 (e : Evidence) :
    review check_51ede8742c23_7 e = outcome check_51ede8742c23_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_51ede8742c23_7.context = .yes ∧ e.party check_51ede8742c23_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51ede8742c23_7.action = .yes ∧ qualification check_51ede8742c23_7 e = .yes :=
  review_iff check_51ede8742c23_7 e
example : tests check_51ede8742c23_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十七条（节选）　工业园区、产业园区和商业综合体的管理服务单位，应当统筹协调管理服务区域内的生产经营单位做好出租房的消防安全管理，
首项明确行为的履行义务
-/
def check_51ede8742c23_17 : Rule :=
  ⟨"工业园区、产业园区和商业综合体的管理服务单位，", "本分句依上下文确定的适用主体", "", "统筹协调管理服务区域内的生产经营单位做好出租房的消防安全管理", .duty⟩
theorem rule_51ede8742c23_17 (e : Evidence) :
    review check_51ede8742c23_17 e = outcome check_51ede8742c23_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_51ede8742c23_17.context = .yes ∧ e.party check_51ede8742c23_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51ede8742c23_17.action = .yes ∧ qualification check_51ede8742c23_17 e = .yes :=
  review_iff check_51ede8742c23_17 e
example : tests check_51ede8742c23_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十五条（节选）　宁波历史文化名城内的历史文化街区应当重点保护其传统格局和历史风貌，
首项明确行为的履行义务
-/
def check_584f3ba643b1_25 : Rule :=
  ⟨"宁波历史文化名城内的历史文化街区", "本分句依上下文确定的适用主体", "", "重点保护其传统格局和历史风貌", .duty⟩
theorem rule_584f3ba643b1_25 (e : Evidence) :
    review check_584f3ba643b1_25 e = outcome check_584f3ba643b1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_584f3ba643b1_25.context = .yes ∧ e.party check_584f3ba643b1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584f3ba643b1_25.action = .yes ∧ qualification check_584f3ba643b1_25 e = .yes :=
  review_iff check_584f3ba643b1_25 e
example : tests check_584f3ba643b1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十七条（节选）　余姚历史文化名城内的历史文化街区应当重点保护其传统格局、历史风貌、人文环境，
首项明确行为的履行义务
-/
def check_584f3ba643b1_27 : Rule :=
  ⟨"余姚历史文化名城内的历史文化街区", "本分句依上下文确定的适用主体", "", "重点保护其传统格局、历史风貌、人文环境", .duty⟩
theorem rule_584f3ba643b1_27 (e : Evidence) :
    review check_584f3ba643b1_27 e = outcome check_584f3ba643b1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_584f3ba643b1_27.context = .yes ∧ e.party check_584f3ba643b1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_584f3ba643b1_27.action = .yes ∧ qualification check_584f3ba643b1_27 e = .yes :=
  review_iff check_584f3ba643b1_27 e
example : tests check_584f3ba643b1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十一条（节选）　利用无居民海岛从事其他项目的，单位和个人应当向县（市）、区海洋行政主管部门提出申请，
首项明确行为的履行义务
-/
def check_f9bcf2b6665a_11 : Rule :=
  ⟨"利用无居民海岛从事其他项目的", "单位和个人", "", "向县（市）、区海洋行政主管部门提出申请", .duty⟩
theorem rule_f9bcf2b6665a_11 (e : Evidence) :
    review check_f9bcf2b6665a_11 e = outcome check_f9bcf2b6665a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9bcf2b6665a_11.context = .yes ∧ e.party check_f9bcf2b6665a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9bcf2b6665a_11.action = .yes ∧ qualification check_f9bcf2b6665a_11 e = .yes :=
  review_iff check_f9bcf2b6665a_11 e
example : tests check_f9bcf2b6665a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第五条（节选）　自愿实行火化的，应当予以支持和鼓励，
首项明确行为的履行义务
-/
def check_75aea8d96bfc_5 : Rule :=
  ⟨"自愿实行火化的，", "本分句依上下文确定的适用主体", "", "予以支持和鼓励", .duty⟩
theorem rule_75aea8d96bfc_5 (e : Evidence) :
    review check_75aea8d96bfc_5 e = outcome check_75aea8d96bfc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_75aea8d96bfc_5.context = .yes ∧ e.party check_75aea8d96bfc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75aea8d96bfc_5.action = .yes ∧ qualification check_75aea8d96bfc_5 e = .yes :=
  review_iff check_75aea8d96bfc_5 e
example : tests check_75aea8d96bfc_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第二十七条（节选）　电梯维护保养单位应当对维护保养质量负责，
首项明确行为的履行义务
-/
def check_9d4dc449bf19_27 : Rule :=
  ⟨"本条适用范围与共同条件", "电梯维护保养单位", "", "对维护保养质量负责", .duty⟩
theorem rule_9d4dc449bf19_27 (e : Evidence) :
    review check_9d4dc449bf19_27 e = outcome check_9d4dc449bf19_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d4dc449bf19_27.context = .yes ∧ e.party check_9d4dc449bf19_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d4dc449bf19_27.action = .yes ∧ qualification check_9d4dc449bf19_27 e = .yes :=
  review_iff check_9d4dc449bf19_27 e
example : tests check_9d4dc449bf19_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十条（节选）　市和区（县、市）人民政府应当统筹规划各类科技创新平台的建设和发展，
首项明确行为的履行义务
-/
def check_934c12544aa9_10 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区（县、市）人民政府", "", "统筹规划各类科技创新平台的建设和发展", .duty⟩
theorem rule_934c12544aa9_10 (e : Evidence) :
    review check_934c12544aa9_10 e = outcome check_934c12544aa9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_10.context = .yes ∧ e.party check_934c12544aa9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_10.action = .yes ∧ qualification check_934c12544aa9_10 e = .yes :=
  review_iff check_934c12544aa9_10 e
example : tests check_934c12544aa9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十八条（节选）　互联网租赁非机动车经营企业应当依法规范经营，
首项明确行为的履行义务
-/
def check_019cb12078a6_18 : Rule :=
  ⟨"本条适用范围与共同条件", "互联网租赁非机动车经营企业", "依法", "规范经营", .duty⟩
theorem rule_019cb12078a6_18 (e : Evidence) :
    review check_019cb12078a6_18 e = outcome check_019cb12078a6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_019cb12078a6_18.context = .yes ∧ e.party check_019cb12078a6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_019cb12078a6_18.action = .yes ∧ qualification check_019cb12078a6_18 e = .yes :=
  review_iff check_019cb12078a6_18 e
example : tests check_019cb12078a6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
