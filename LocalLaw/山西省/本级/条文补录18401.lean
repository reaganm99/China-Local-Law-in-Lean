import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十二条（节选）　五台县人民政府、繁峙县人民政府、五台山管委会应当依法保护野生动物栖息地和自然迁徙路线，
首项明确行为的履行义务
-/
def check_92055c2e7f47_22 : Rule :=
  ⟨"五台县人民政府、繁峙县人民政府、五台山管委会", "本分句依上下文确定的适用主体", "依法", "保护野生动物栖息地和自然迁徙路线", .duty⟩
theorem rule_92055c2e7f47_22 (e : Evidence) :
    review check_92055c2e7f47_22 e = outcome check_92055c2e7f47_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_92055c2e7f47_22.context = .yes ∧ e.party check_92055c2e7f47_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92055c2e7f47_22.action = .yes ∧ qualification check_92055c2e7f47_22 e = .yes :=
  review_iff check_92055c2e7f47_22 e
example : tests check_92055c2e7f47_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第二十九条（节选）　年检不合格的，应当立即进行检修，
首项明确行为的履行义务
-/
def check_996a88de39fe_29 : Rule :=
  ⟨"年检不合格的，", "本分句依上下文确定的适用主体", "立即", "进行检修", .duty⟩
theorem rule_996a88de39fe_29 (e : Evidence) :
    review check_996a88de39fe_29 e = outcome check_996a88de39fe_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_996a88de39fe_29.context = .yes ∧ e.party check_996a88de39fe_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_996a88de39fe_29.action = .yes ∧ qualification check_996a88de39fe_29 e = .yes :=
  review_iff check_996a88de39fe_29 e
example : tests check_996a88de39fe_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十条（节选）　主席团决定列入会议议程的代表议案，应当交各代表团审议，
首项明确行为的履行义务
-/
def check_fdab52b8d9b8_20 : Rule :=
  ⟨"主席团决定列入会议议程的代表议案，", "本分句依上下文确定的适用主体", "", "交各代表团审议", .duty⟩
theorem rule_fdab52b8d9b8_20 (e : Evidence) :
    review check_fdab52b8d9b8_20 e = outcome check_fdab52b8d9b8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdab52b8d9b8_20.context = .yes ∧ e.party check_fdab52b8d9b8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdab52b8d9b8_20.action = .yes ∧ qualification check_fdab52b8d9b8_20 e = .yes :=
  review_iff check_fdab52b8d9b8_20 e
example : tests check_fdab52b8d9b8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十四条（节选）　行政机关依法对企业生产经营的产品进行检验、检测的，应当按照国家规定的数量和方法向被检查者抽取样品，
首项明确行为的履行义务
-/
def check_375bd5577111_14 : Rule :=
  ⟨"行政机关依法对企业生产经营的产品进行检验、检测的，", "本分句依上下文确定的适用主体", "", "按照国家规定的数量和方法向被检查者抽取样品", .duty⟩
theorem rule_375bd5577111_14 (e : Evidence) :
    review check_375bd5577111_14 e = outcome check_375bd5577111_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_375bd5577111_14.context = .yes ∧ e.party check_375bd5577111_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375bd5577111_14.action = .yes ∧ qualification check_375bd5577111_14 e = .yes :=
  review_iff check_375bd5577111_14 e
example : tests check_375bd5577111_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十条（节选）　新建和改建公路的安全设施应当与主体工程同时设计、同时施工、同时投入使用，
首项明确行为的履行义务
-/
def check_42190a381f1e_10 : Rule :=
  ⟨"本条适用范围与共同条件", "新建和改建公路的安全设施", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_42190a381f1e_10 (e : Evidence) :
    review check_42190a381f1e_10 e = outcome check_42190a381f1e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_42190a381f1e_10.context = .yes ∧ e.party check_42190a381f1e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42190a381f1e_10.action = .yes ∧ qualification check_42190a381f1e_10 e = .yes :=
  review_iff check_42190a381f1e_10 e
example : tests check_42190a381f1e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十五条（节选）　农作物种子生产应当制定生产方案，
首项明确行为的履行义务
-/
def check_9b896986ddf7_25 : Rule :=
  ⟨"农作物种子生产", "本分句依上下文确定的适用主体", "", "制定生产方案", .duty⟩
theorem rule_9b896986ddf7_25 (e : Evidence) :
    review check_9b896986ddf7_25 e = outcome check_9b896986ddf7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b896986ddf7_25.context = .yes ∧ e.party check_9b896986ddf7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b896986ddf7_25.action = .yes ∧ qualification check_9b896986ddf7_25 e = .yes :=
  review_iff check_9b896986ddf7_25 e
example : tests check_9b896986ddf7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十三条（节选）　通过道路向本省运输动物的，应当经省人民政府设立的指定通道进入，
首项明确行为的履行义务
-/
def check_3a8f10ad27ae_23 : Rule :=
  ⟨"通过道路向本省运输动物的，", "本分句依上下文确定的适用主体", "", "经省人民政府设立的指定通道进入", .duty⟩
theorem rule_3a8f10ad27ae_23 (e : Evidence) :
    review check_3a8f10ad27ae_23 e = outcome check_3a8f10ad27ae_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8f10ad27ae_23.context = .yes ∧ e.party check_3a8f10ad27ae_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8f10ad27ae_23.action = .yes ∧ qualification check_3a8f10ad27ae_23 e = .yes :=
  review_iff check_3a8f10ad27ae_23 e
example : tests check_3a8f10ad27ae_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十三条（节选）　设区的市的人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的情况下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_5801dd930fe3_13 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的情况下，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_5801dd930fe3_13 (e : Evidence) :
    review check_5801dd930fe3_13 e = outcome check_5801dd930fe3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5801dd930fe3_13.context = .yes ∧ e.party check_5801dd930fe3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5801dd930fe3_13.action = .yes ∧ qualification check_5801dd930fe3_13 e = .yes :=
  review_iff check_5801dd930fe3_13 e
example : tests check_5801dd930fe3_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十八条（节选）　立法规划和年度立法计划在实施过程中需要调整的，有关机关或者组织应当提出报告，
首项明确行为的履行义务
-/
def check_5801dd930fe3_18 : Rule :=
  ⟨"立法规划和年度立法计划在实施过程中需要调整的", "有关机关或者组织", "", "提出报告", .duty⟩
theorem rule_5801dd930fe3_18 (e : Evidence) :
    review check_5801dd930fe3_18 e = outcome check_5801dd930fe3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5801dd930fe3_18.context = .yes ∧ e.party check_5801dd930fe3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5801dd930fe3_18.action = .yes ∧ qualification check_5801dd930fe3_18 e = .yes :=
  review_iff check_5801dd930fe3_18 e
example : tests check_5801dd930fe3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第二十一条（节选）　学校应当加强学生考勤管理，
首项明确行为的履行义务
-/
def check_e27fb7a7b4a1_21 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "加强学生考勤管理", .duty⟩
theorem rule_e27fb7a7b4a1_21 (e : Evidence) :
    review check_e27fb7a7b4a1_21 e = outcome check_e27fb7a7b4a1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27fb7a7b4a1_21.context = .yes ∧ e.party check_e27fb7a7b4a1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27fb7a7b4a1_21.action = .yes ∧ qualification check_e27fb7a7b4a1_21 e = .yes :=
  review_iff check_e27fb7a7b4a1_21 e
example : tests check_e27fb7a7b4a1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十四条（节选）　生产经营单位进行国家和行业部门认定的危险作业，应当执行危险作业管理制度，
首项明确行为的履行义务
-/
def check_d5ea0dcba52e_24 : Rule :=
  ⟨"生产经营单位进行国家和行业部门认定的危险作业，", "本分句依上下文确定的适用主体", "", "执行危险作业管理制度", .duty⟩
theorem rule_d5ea0dcba52e_24 (e : Evidence) :
    review check_d5ea0dcba52e_24 e = outcome check_d5ea0dcba52e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_24.context = .yes ∧ e.party check_d5ea0dcba52e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_24.action = .yes ∧ qualification check_d5ea0dcba52e_24 e = .yes :=
  review_iff check_d5ea0dcba52e_24 e
example : tests check_d5ea0dcba52e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十七条（节选）　天然气（煤层气）勘探、开采、输送生产经营单位，应当加强勘探、开采、输送的安全生产管理，
首项明确行为的履行义务
-/
def check_d5ea0dcba52e_37 : Rule :=
  ⟨"天然气（煤层气）勘探、开采、输送生产经营单位，", "本分句依上下文确定的适用主体", "", "加强勘探、开采、输送的安全生产管理", .duty⟩
theorem rule_d5ea0dcba52e_37 (e : Evidence) :
    review check_d5ea0dcba52e_37 e = outcome check_d5ea0dcba52e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_37.context = .yes ∧ e.party check_d5ea0dcba52e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_37.action = .yes ∧ qualification check_d5ea0dcba52e_37 e = .yes :=
  review_iff check_d5ea0dcba52e_37 e
example : tests check_d5ea0dcba52e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第二十二条（节选）　物流、寄递企业应当健全安全管理制度，
首项明确行为的履行义务
-/
def check_2398f0b83a2f_22 : Rule :=
  ⟨"本条适用范围与共同条件", "物流、寄递企业", "", "健全安全管理制度", .duty⟩
theorem rule_2398f0b83a2f_22 (e : Evidence) :
    review check_2398f0b83a2f_22 e = outcome check_2398f0b83a2f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2398f0b83a2f_22.context = .yes ∧ e.party check_2398f0b83a2f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2398f0b83a2f_22.action = .yes ∧ qualification check_2398f0b83a2f_22 e = .yes :=
  review_iff check_2398f0b83a2f_22 e
example : tests check_2398f0b83a2f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十一条（节选）　县级人民政府兵役机关应当对经过初次兵役登记的男性公民，
首项明确行为的履行义务
-/
def check_a825328a09d5_11 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府兵役机关", "", "对经过初次兵役登记的男性公民", .duty⟩
theorem rule_a825328a09d5_11 (e : Evidence) :
    review check_a825328a09d5_11 e = outcome check_a825328a09d5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a825328a09d5_11.context = .yes ∧ e.party check_a825328a09d5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a825328a09d5_11.action = .yes ∧ qualification check_a825328a09d5_11 e = .yes :=
  review_iff check_a825328a09d5_11 e
example : tests check_a825328a09d5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十三条（节选）　县级人民政府征兵办公室应当召开定兵会议集体审定新兵，
首项明确行为的履行义务
-/
def check_a825328a09d5_23 : Rule :=
  ⟨"县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "召开定兵会议集体审定新兵", .duty⟩
theorem rule_a825328a09d5_23 (e : Evidence) :
    review check_a825328a09d5_23 e = outcome check_a825328a09d5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a825328a09d5_23.context = .yes ∧ e.party check_a825328a09d5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a825328a09d5_23.action = .yes ∧ qualification check_a825328a09d5_23 e = .yes :=
  review_iff check_a825328a09d5_23 e
example : tests check_a825328a09d5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院和司法行政、教育等部门以及有关人民团体应当建立健全未成年人司法保护联动机制，
首项明确行为的履行义务
-/
def check_cb49d8ffcad8_48 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政、教育等部门以及有关人民团体", "本分句依上下文确定的适用主体", "", "建立健全未成年人司法保护联动机制", .duty⟩
theorem rule_cb49d8ffcad8_48 (e : Evidence) :
    review check_cb49d8ffcad8_48 e = outcome check_cb49d8ffcad8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb49d8ffcad8_48.context = .yes ∧ e.party check_cb49d8ffcad8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb49d8ffcad8_48.action = .yes ∧ qualification check_cb49d8ffcad8_48 e = .yes :=
  review_iff check_cb49d8ffcad8_48 e
example : tests check_cb49d8ffcad8_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三十三条（节选）　森林公园管理单位应当加强管理，
首项明确行为的履行义务
-/
def check_11f5a6be7026_33 : Rule :=
  ⟨"本条适用范围与共同条件", "森林公园管理单位", "", "加强管理", .duty⟩
theorem rule_11f5a6be7026_33 (e : Evidence) :
    review check_11f5a6be7026_33 e = outcome check_11f5a6be7026_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_11f5a6be7026_33.context = .yes ∧ e.party check_11f5a6be7026_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11f5a6be7026_33.action = .yes ∧ qualification check_11f5a6be7026_33 e = .yes :=
  review_iff check_11f5a6be7026_33 e
example : tests check_11f5a6be7026_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第八条（节选）　畜禽定点屠宰厂（场）的选址应当符合国土空间规划，
首项明确行为的履行义务
-/
def check_0bf1c96b9d2f_8 : Rule :=
  ⟨"畜禽定点屠宰厂（场）的选址", "本分句依上下文确定的适用主体", "", "符合国土空间规划", .duty⟩
theorem rule_0bf1c96b9d2f_8 (e : Evidence) :
    review check_0bf1c96b9d2f_8 e = outcome check_0bf1c96b9d2f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bf1c96b9d2f_8.context = .yes ∧ e.party check_0bf1c96b9d2f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bf1c96b9d2f_8.action = .yes ∧ qualification check_0bf1c96b9d2f_8 e = .yes :=
  review_iff check_0bf1c96b9d2f_8 e
example : tests check_0bf1c96b9d2f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第二十二条（节选）　畜禽定点屠宰厂（场）应当建立产品质量安全追溯制度和产品召回制度，
首项明确行为的履行义务
-/
def check_0bf1c96b9d2f_22 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", "本分句依上下文确定的适用主体", "", "建立产品质量安全追溯制度和产品召回制度", .duty⟩
theorem rule_0bf1c96b9d2f_22 (e : Evidence) :
    review check_0bf1c96b9d2f_22 e = outcome check_0bf1c96b9d2f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bf1c96b9d2f_22.context = .yes ∧ e.party check_0bf1c96b9d2f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bf1c96b9d2f_22.action = .yes ∧ qualification check_0bf1c96b9d2f_22 e = .yes :=
  review_iff check_0bf1c96b9d2f_22 e
example : tests check_0bf1c96b9d2f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十七条（节选）　县级以上人民政府发展改革、粮食和储备、农业农村、市场监督管理等部门应当落实粮食市场异常波动报告制度，
首项明确行为的履行义务
-/
def check_1921ee1cca1e_37 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府发展改革、粮食和储备、农业农村、市场监督管理等部门", "", "落实粮食市场异常波动报告制度", .duty⟩
theorem rule_1921ee1cca1e_37 (e : Evidence) :
    review check_1921ee1cca1e_37 e = outcome check_1921ee1cca1e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1921ee1cca1e_37.context = .yes ∧ e.party check_1921ee1cca1e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1921ee1cca1e_37.action = .yes ∧ qualification check_1921ee1cca1e_37 e = .yes :=
  review_iff check_1921ee1cca1e_37 e
example : tests check_1921ee1cca1e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
