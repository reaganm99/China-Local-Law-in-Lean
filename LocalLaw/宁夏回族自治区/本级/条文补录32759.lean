import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十七条（节选）　自治区人民代表大会及其常务委员会制定的法规应当明确规定施行日期。
同一事项的主体范围与履行义务
-/
def check_0d2d23e4876d_47 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "自治区人民代表大会及其常务委员会制定的法规", "", "明确规定施行日期", .duty⟩
theorem rule_0d2d23e4876d_47 (e : Evidence) :
    review check_0d2d23e4876d_47 e = outcome check_0d2d23e4876d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_47.context = .yes ∧ e.party check_0d2d23e4876d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_47.action = .yes ∧ qualification check_0d2d23e4876d_47 e = .yes :=
  review_iff check_0d2d23e4876d_47 e
example : tests check_0d2d23e4876d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十八条（节选）　公布法规的公告应当载明法规的制定机关、通过和施行日期；
同一事项的主体范围与履行义务
-/
def check_0d2d23e4876d_48 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公布法规的公告", "", "载明法规的制定机关、通过和施行日期", .duty⟩
theorem rule_0d2d23e4876d_48 (e : Evidence) :
    review check_0d2d23e4876d_48 e = outcome check_0d2d23e4876d_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_48.context = .yes ∧ e.party check_0d2d23e4876d_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_48.action = .yes ∧ qualification check_0d2d23e4876d_48 e = .yes :=
  review_iff check_0d2d23e4876d_48 e
example : tests check_0d2d23e4876d_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十条（节选）　法制委员会、有关专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定的，应当提出处理意见。
同一事项的主体范围与履行义务
-/
def check_0d2d23e4876d_50 : Rule :=
  ⟨"法制委员会、有关专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定的", "依原条核实的行为主体或事项", "", "提出处理意见", .duty⟩
theorem rule_0d2d23e4876d_50 (e : Evidence) :
    review check_0d2d23e4876d_50 e = outcome check_0d2d23e4876d_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_50.context = .yes ∧ e.party check_0d2d23e4876d_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_50.action = .yes ∧ qualification check_0d2d23e4876d_50 e = .yes :=
  review_iff check_0d2d23e4876d_50 e
example : tests check_0d2d23e4876d_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
同一事项的主体范围与履行义务
-/
def check_0d2d23e4876d_52 : Rule :=
  ⟨"有关国家机关未能在期限内作出配套的具体规定的", "依原条核实的行为主体或事项", "", "向常务委员会说明情况", .duty⟩
theorem rule_0d2d23e4876d_52 (e : Evidence) :
    review check_0d2d23e4876d_52 e = outcome check_0d2d23e4876d_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d2d23e4876d_52.context = .yes ∧ e.party check_0d2d23e4876d_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d2d23e4876d_52.action = .yes ∧ qualification check_0d2d23e4876d_52 e = .yes :=
  review_iff check_0d2d23e4876d_52 e
example : tests check_0d2d23e4876d_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二十六条（节选）　地名标志的内容、样式、规格、材质以及设置应当符合国家标准或者行业标准。
同一事项的主体范围与履行义务
-/
def check_0397479e945d_26 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "地名标志的内容、样式、规格、材质以及设置", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_0397479e945d_26 (e : Evidence) :
    review check_0397479e945d_26 e = outcome check_0397479e945d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0397479e945d_26.context = .yes ∧ e.party check_0397479e945d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0397479e945d_26.action = .yes ∧ qualification check_0397479e945d_26 e = .yes :=
  review_iff check_0397479e945d_26 e
example : tests check_0397479e945d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十五条（节选）　国有旅游资源经营权经批准有偿出让的，应当遵循公平、公正、公开和诚实信用的原则，通过拍卖、招标等方式进行，有偿转让的收入按照国家相关规定管理。
同一事项的主体范围与履行义务
-/
def check_19da1a6ddcf5_25 : Rule :=
  ⟨"国有旅游资源经营权经批准有偿出让的", "依原条核实的行为主体或事项", "", "遵循公平、公正、公开和诚实信用的原则，通过拍卖、招标等方式进行，有偿转让的收入按照国家相关规定管理", .duty⟩
theorem rule_19da1a6ddcf5_25 (e : Evidence) :
    review check_19da1a6ddcf5_25 e = outcome check_19da1a6ddcf5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_19da1a6ddcf5_25.context = .yes ∧ e.party check_19da1a6ddcf5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19da1a6ddcf5_25.action = .yes ∧ qualification check_19da1a6ddcf5_25 e = .yes :=
  review_iff check_19da1a6ddcf5_25 e
example : tests check_19da1a6ddcf5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十七条（节选）　旅行社组织旅游活动应当对可能危及旅游者人身、财产安全的情况，向旅游者做出真实说明和明确警示，并采取措施，防止危害发生。
同一事项的主体范围与履行义务
-/
def check_19da1a6ddcf5_37 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "旅行社组织旅游活动", "", "对可能危及旅游者人身、财产安全的情况，向旅游者做出真实说明和明确警示，并采取措施，防止危害发生", .duty⟩
theorem rule_19da1a6ddcf5_37 (e : Evidence) :
    review check_19da1a6ddcf5_37 e = outcome check_19da1a6ddcf5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_19da1a6ddcf5_37.context = .yes ∧ e.party check_19da1a6ddcf5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19da1a6ddcf5_37.action = .yes ∧ qualification check_19da1a6ddcf5_37 e = .yes :=
  review_iff check_19da1a6ddcf5_37 e
example : tests check_19da1a6ddcf5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
