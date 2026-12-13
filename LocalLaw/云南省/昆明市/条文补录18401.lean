import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十九条（节选）　经主席团决定不列入本次会议议程的议案，交付市人民代表大会有关的专门委员会审议或者常务委员会有关的工作委员会研究，有关的委员会应当于本次市人民代表大会会议闭会后六个月内审议完毕，
首项明确行为的履行义务
-/
def check_2a43a59234a9_39 : Rule :=
  ⟨"经主席团决定不列入本次会议议程的议案，交付市人民代表大会有关的专门委员会审议或者常务委员会有关的工作委员会研究", "有关的委员会", "", "于本次市人民代表大会会议闭会后六个月内审议完毕", .duty⟩
theorem rule_2a43a59234a9_39 (e : Evidence) :
    review check_2a43a59234a9_39 e = outcome check_2a43a59234a9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a43a59234a9_39.context = .yes ∧ e.party check_2a43a59234a9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a43a59234a9_39.action = .yes ∧ qualification check_2a43a59234a9_39 e = .yes :=
  review_iff check_2a43a59234a9_39 e
example : tests check_2a43a59234a9_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十二条（节选）　公园内的游乐设施应当执行安全运营管理制度，
首项明确行为的履行义务
-/
def check_e033b96895f6_12 : Rule :=
  ⟨"本条适用范围与共同条件", "公园内的游乐设施", "", "执行安全运营管理制度", .duty⟩
theorem rule_e033b96895f6_12 (e : Evidence) :
    review check_e033b96895f6_12 e = outcome check_e033b96895f6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e033b96895f6_12.context = .yes ∧ e.party check_e033b96895f6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e033b96895f6_12.action = .yes ∧ qualification check_e033b96895f6_12 e = .yes :=
  review_iff check_e033b96895f6_12 e
example : tests check_e033b96895f6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十五条（节选）　举办犬只展览、比赛等活动应当到昆明市公安局办理相关手续，
首项明确行为的履行义务
-/
def check_989a2c6474d8_25 : Rule :=
  ⟨"本条适用范围与共同条件", "举办犬只展览、比赛等活动", "", "到昆明市公安局办理相关手续", .duty⟩
theorem rule_989a2c6474d8_25 (e : Evidence) :
    review check_989a2c6474d8_25 e = outcome check_989a2c6474d8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_989a2c6474d8_25.context = .yes ∧ e.party check_989a2c6474d8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_989a2c6474d8_25.action = .yes ∧ qualification check_989a2c6474d8_25 e = .yes :=
  review_iff check_989a2c6474d8_25 e
example : tests check_989a2c6474d8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十五条（节选）　城市供水用水、卫生健康、市场监管和住房城乡建设等行政管理部门应当加强对利用城市公共供水从事现制现售饮用水经营活动的管理，
首项明确行为的履行义务
-/
def check_bc9b53592022_25 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供水用水、卫生健康、市场监管和住房城乡建设等行政管理部门", "", "加强对利用城市公共供水从事现制现售饮用水经营活动的管理", .duty⟩
theorem rule_bc9b53592022_25 (e : Evidence) :
    review check_bc9b53592022_25 e = outcome check_bc9b53592022_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc9b53592022_25.context = .yes ∧ e.party check_bc9b53592022_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc9b53592022_25.action = .yes ∧ qualification check_bc9b53592022_25 e = .yes :=
  review_iff check_bc9b53592022_25 e
example : tests check_bc9b53592022_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第四十二条（节选）　出租汽车管理机构应当严格按照法定权限和程序实施监督检查，
首项明确行为的履行义务
-/
def check_b8e5cba23f30_42 : Rule :=
  ⟨"本条适用范围与共同条件", "出租汽车管理机构", "严格", "按照法定权限和程序实施监督检查", .duty⟩
theorem rule_b8e5cba23f30_42 (e : Evidence) :
    review check_b8e5cba23f30_42 e = outcome check_b8e5cba23f30_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e5cba23f30_42.context = .yes ∧ e.party check_b8e5cba23f30_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e5cba23f30_42.action = .yes ∧ qualification check_b8e5cba23f30_42 e = .yes :=
  review_iff check_b8e5cba23f30_42 e
example : tests check_b8e5cba23f30_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十一条（节选）　本市应当促进现代信息技术与城市管理服务、社会治理深度融合，
首项明确行为的履行义务
-/
def check_fde551179e24_11 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "促进现代信息技术与城市管理服务、社会治理深度融合", .duty⟩
theorem rule_fde551179e24_11 (e : Evidence) :
    review check_fde551179e24_11 e = outcome check_fde551179e24_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fde551179e24_11.context = .yes ∧ e.party check_fde551179e24_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fde551179e24_11.action = .yes ∧ qualification check_fde551179e24_11 e = .yes :=
  review_iff check_fde551179e24_11 e
example : tests check_fde551179e24_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十条（节选）　使用民宅从事生产加工和餐饮、住宿服务等生产经营活动的，应当落实消防安全措施，
首项明确行为的履行义务
-/
def check_30b2145e9465_30 : Rule :=
  ⟨"使用民宅从事生产加工和餐饮、住宿服务等生产经营活动的，", "本分句依上下文确定的适用主体", "", "落实消防安全措施", .duty⟩
theorem rule_30b2145e9465_30 (e : Evidence) :
    review check_30b2145e9465_30 e = outcome check_30b2145e9465_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_30b2145e9465_30.context = .yes ∧ e.party check_30b2145e9465_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30b2145e9465_30.action = .yes ∧ qualification check_30b2145e9465_30 e = .yes :=
  review_iff check_30b2145e9465_30 e
example : tests check_30b2145e9465_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十七条（节选）　在本市行政区域从事病媒生物预防控制有偿服务的机构应当依法取得营业执照，
首项明确行为的履行义务
-/
def check_52a38d29d67c_37 : Rule :=
  ⟨"本条适用范围与共同条件", "在本市行政区域从事病媒生物预防控制有偿服务的机构", "依法", "取得营业执照", .duty⟩
theorem rule_52a38d29d67c_37 (e : Evidence) :
    review check_52a38d29d67c_37 e = outcome check_52a38d29d67c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_52a38d29d67c_37.context = .yes ∧ e.party check_52a38d29d67c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52a38d29d67c_37.action = .yes ∧ qualification check_52a38d29d67c_37 e = .yes :=
  review_iff check_52a38d29d67c_37 e
example : tests check_52a38d29d67c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三十一条（节选）　生活垃圾收集、运输和处置单位发现交付的生活垃圾不符合分类标准的，可以要求管理责任人改正，
首项明确行为的选择办理
-/
def check_8e05d4791ce3_31 : Rule :=
  ⟨"生活垃圾收集、运输和处置单位发现交付的生活垃圾不符合分类标准的，", "本分句依上下文确定的适用主体", "", "要求管理责任人改正", .choice⟩
theorem rule_8e05d4791ce3_31 (e : Evidence) :
    review check_8e05d4791ce3_31 e = outcome check_8e05d4791ce3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e05d4791ce3_31.context = .yes ∧ e.party check_8e05d4791ce3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e05d4791ce3_31.action = .yes ∧ qualification check_8e05d4791ce3_31 e = .yes :=
  review_iff check_8e05d4791ce3_31 e
example : tests check_8e05d4791ce3_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十条（节选）　参保人员发生的医药费用中应当由社会医疗保险基金支付的部分，
首项明确行为的履行义务
-/
def check_b32455d340b4_30 : Rule :=
  ⟨"参保人员发生的医药费用中", "本分句依上下文确定的适用主体", "", "由社会医疗保险基金支付的部分", .duty⟩
theorem rule_b32455d340b4_30 (e : Evidence) :
    review check_b32455d340b4_30 e = outcome check_b32455d340b4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_30.context = .yes ∧ e.party check_b32455d340b4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_30.action = .yes ∧ qualification check_b32455d340b4_30 e = .yes :=
  review_iff check_b32455d340b4_30 e
example : tests check_b32455d340b4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十八条（节选）　医疗保障行政部门依法实施监督检查时，被检查对象应当予以配合，
首项明确行为的履行义务
-/
def check_b32455d340b4_38 : Rule :=
  ⟨"医疗保障行政部门依法实施监督检查时，被检查对象", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_b32455d340b4_38 (e : Evidence) :
    review check_b32455d340b4_38 e = outcome check_b32455d340b4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_38.context = .yes ∧ e.party check_b32455d340b4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_38.action = .yes ∧ qualification check_b32455d340b4_38 e = .yes :=
  review_iff check_b32455d340b4_38 e
example : tests check_b32455d340b4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第五条（节选）　市人民政府应当落实新型举国体制，
首项明确行为的履行义务
-/
def check_9a320f1e1525_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "落实新型举国体制", .duty⟩
theorem rule_9a320f1e1525_5 (e : Evidence) :
    review check_9a320f1e1525_5 e = outcome check_9a320f1e1525_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a320f1e1525_5.context = .yes ∧ e.party check_9a320f1e1525_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a320f1e1525_5.action = .yes ∧ qualification check_9a320f1e1525_5 e = .yes :=
  review_iff check_9a320f1e1525_5 e
example : tests check_9a320f1e1525_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十九条（节选）　公安机关交通管理部门因交通事故调查需要，可以收集与交通事故有关的车辆、证件等相关证据，
首项明确行为的选择办理
-/
def check_fbea430a187b_59 : Rule :=
  ⟨"公安机关交通管理部门因交通事故调查需要，", "本分句依上下文确定的适用主体", "", "收集与交通事故有关的车辆、证件等相关证据", .choice⟩
theorem rule_fbea430a187b_59 (e : Evidence) :
    review check_fbea430a187b_59 e = outcome check_fbea430a187b_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbea430a187b_59.context = .yes ∧ e.party check_fbea430a187b_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbea430a187b_59.action = .yes ∧ qualification check_fbea430a187b_59 e = .yes :=
  review_iff check_fbea430a187b_59 e
example : tests check_fbea430a187b_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
