import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十二条（节选）　县级以上人民政府农业农村主管部门应当合理设置并公布狂犬病免疫接种点。
同一主体整组行为的履行义务
-/
def check_91cccdceef71_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "合理设置并公布狂犬病免疫接种点", .duty⟩
theorem rule_91cccdceef71_22 (e : Evidence) :
    review check_91cccdceef71_22 e = outcome check_91cccdceef71_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_22.context = .yes ∧ e.party check_91cccdceef71_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_22.action = .yes ∧ qualification check_91cccdceef71_22 e = .yes :=
  review_iff check_91cccdceef71_22 e
example : tests check_91cccdceef71_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十七条（节选）　卫生健康、生态环境、环境卫生、交通运输等主管部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_9283ed4b6456_57 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、环境卫生、交通运输等主管部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_9283ed4b6456_57 (e : Evidence) :
    review check_9283ed4b6456_57 e = outcome check_9283ed4b6456_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_57.context = .yes ∧ e.party check_9283ed4b6456_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_57.action = .yes ∧ qualification check_9283ed4b6456_57 e = .yes :=
  review_iff check_9283ed4b6456_57 e
example : tests check_9283ed4b6456_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十九条（节选）　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染。
同一主体整组行为的履行义务
-/
def check_81c1a6dd6b79_19 : Rule :=
  ⟨"本条适用范围与共同条件", "生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人", "", "采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染", .duty⟩
theorem rule_81c1a6dd6b79_19 (e : Evidence) :
    review check_81c1a6dd6b79_19 e = outcome check_81c1a6dd6b79_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1a6dd6b79_19.context = .yes ∧ e.party check_81c1a6dd6b79_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1a6dd6b79_19.action = .yes ∧ qualification check_81c1a6dd6b79_19 e = .yes :=
  review_iff check_81c1a6dd6b79_19 e
example : tests check_81c1a6dd6b79_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十一条（节选）　从事加油站经营、油品运输、油品贮存等活动的单位，从事车船修理、保养、清洗等活动的单位，以及其他从事化学品贮存经营活动的单位，应当采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤、地下水造成污染。
同一主体整组行为的履行义务
-/
def check_81c1a6dd6b79_31 : Rule :=
  ⟨"从事加油站经营、油品运输、油品贮存等活动的单位，从事车船修理、保养、清洗等活动的单位", "以及其他从事化学品贮存经营活动的单位", "", "采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤、地下水造成污染", .duty⟩
theorem rule_81c1a6dd6b79_31 (e : Evidence) :
    review check_81c1a6dd6b79_31 e = outcome check_81c1a6dd6b79_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1a6dd6b79_31.context = .yes ∧ e.party check_81c1a6dd6b79_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1a6dd6b79_31.action = .yes ∧ qualification check_81c1a6dd6b79_31 e = .yes :=
  review_iff check_81c1a6dd6b79_31 e
example : tests check_81c1a6dd6b79_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十四条（节选）　县级以上人民政府应当组织开展土壤污染防治风险管控和修复的基础性研究，推进土壤污染识别与诊断、基于设备化的场地修复等共性关键技术研究。
同一主体整组行为的履行义务
-/
def check_81c1a6dd6b79_44 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织开展土壤污染防治风险管控和修复的基础性研究，推进土壤污染识别与诊断、基于设备化的场地修复等共性关键技术研究", .duty⟩
theorem rule_81c1a6dd6b79_44 (e : Evidence) :
    review check_81c1a6dd6b79_44 e = outcome check_81c1a6dd6b79_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1a6dd6b79_44.context = .yes ∧ e.party check_81c1a6dd6b79_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1a6dd6b79_44.action = .yes ∧ qualification check_81c1a6dd6b79_44 e = .yes :=
  review_iff check_81c1a6dd6b79_44 e
example : tests check_81c1a6dd6b79_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七十六条（节选）　矿山、金属冶炼、建筑施工、城市轨道交通运营单位和危险物品的生产、经营、储存单位应当建立应急救援组织，配备相应的应急救援器材、设备和物资，并定期进行演练；
同一主体整组行为的履行义务
-/
def check_16c5d607e5bb_76 : Rule :=
  ⟨"本条适用范围与共同条件", "矿山、金属冶炼、建筑施工、城市轨道交通运营单位和危险物品的生产、经营、储存单位", "", "建立应急救援组织，配备相应的应急救援器材、设备和物资，并定期进行演练", .duty⟩
theorem rule_16c5d607e5bb_76 (e : Evidence) :
    review check_16c5d607e5bb_76 e = outcome check_16c5d607e5bb_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_76.context = .yes ∧ e.party check_16c5d607e5bb_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_76.action = .yes ∧ qualification check_16c5d607e5bb_76 e = .yes :=
  review_iff check_16c5d607e5bb_76 e
example : tests check_16c5d607e5bb_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十九条（节选）　对一年内有三次以上道路交通安全违法记录的机动车驾驶人，驾驶证核发地公安机关交通管理部门应当通知其所在单位或者居住地的居民委员会、村民委员会，对其加强道路交通安全法律、法规的教育。
同一主体整组行为的履行义务
-/
def check_50416c5d08e1_49 : Rule :=
  ⟨"对一年内有三次以上道路交通安全违法记录的机动车驾驶人", "驾驶证核发地公安机关交通管理部门", "", "通知其所在单位或者居住地的居民委员会、村民委员会，对其加强道路交通安全法律、法规的教育", .duty⟩
theorem rule_50416c5d08e1_49 (e : Evidence) :
    review check_50416c5d08e1_49 e = outcome check_50416c5d08e1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_49.context = .yes ∧ e.party check_50416c5d08e1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_49.action = .yes ∧ qualification check_50416c5d08e1_49 e = .yes :=
  review_iff check_50416c5d08e1_49 e
example : tests check_50416c5d08e1_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十九条（节选）　饮用水水源保护区所在地人民政府应当加强饮用水水源地隔离防护设施建设。
同一主体整组行为的履行义务
-/
def check_2fc163dd2369_19 : Rule :=
  ⟨"本条适用范围与共同条件", "饮用水水源保护区所在地人民政府", "", "加强饮用水水源地隔离防护设施建设", .duty⟩
theorem rule_2fc163dd2369_19 (e : Evidence) :
    review check_2fc163dd2369_19 e = outcome check_2fc163dd2369_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fc163dd2369_19.context = .yes ∧ e.party check_2fc163dd2369_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fc163dd2369_19.action = .yes ∧ qualification check_2fc163dd2369_19 e = .yes :=
  review_iff check_2fc163dd2369_19 e
example : tests check_2fc163dd2369_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第九条（节选）　省人民政府及其交通运输、发展改革等有关部门应当贯彻国家重大战略，根据国民经济和社会发展以及国防建设需要，将港口、航道、航运发展等统筹纳入本省综合交通运输发展规划，完善港口规划体系，推动港口科学定位、合理布局、优势互补、错位发展。
同一主体整组行为的履行义务
-/
def check_eec7fa385f1c_9 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府及其交通运输、发展改革等有关部门", "", "贯彻国家重大战略，根据国民经济和社会发展以及国防建设需要，将港口、航道、航运发展等统筹纳入本省综合交通运输发展规划，完善港口规划体系，推动港口科学定位、合理布局、优势互补、错位发展", .duty⟩
theorem rule_eec7fa385f1c_9 (e : Evidence) :
    review check_eec7fa385f1c_9 e = outcome check_eec7fa385f1c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec7fa385f1c_9.context = .yes ∧ e.party check_eec7fa385f1c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec7fa385f1c_9.action = .yes ∧ qualification check_eec7fa385f1c_9 e = .yes :=
  review_iff check_eec7fa385f1c_9 e
example : tests check_eec7fa385f1c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十九条（节选）　县级以上人民政府及其农业农村、林业和草原部门应当鼓励和支持植物新品种培育和种质资源研发以及育种材料创新，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权。
同一主体整组行为的履行义务
-/
def check_e6bc2931737d_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其农业农村、林业和草原部门", "", "鼓励和支持植物新品种培育和种质资源研发以及育种材料创新，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权", .duty⟩
theorem rule_e6bc2931737d_19 (e : Evidence) :
    review check_e6bc2931737d_19 e = outcome check_e6bc2931737d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6bc2931737d_19.context = .yes ∧ e.party check_e6bc2931737d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6bc2931737d_19.action = .yes ∧ qualification check_e6bc2931737d_19 e = .yes :=
  review_iff check_e6bc2931737d_19 e
example : tests check_e6bc2931737d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第六条（节选）　机关、团体、企业、事业单位应当教育本单位干部、职工不参与赌博，发现赌博活动，予以制止，并视情节轻重，给予行政处分。
同一主体整组行为的履行义务
-/
def check_993d59fb52a0_6 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业、事业单位", "", "教育本单位干部、职工不参与赌博，发现赌博活动，予以制止，并视情节轻重，给予行政处分", .duty⟩
theorem rule_993d59fb52a0_6 (e : Evidence) :
    review check_993d59fb52a0_6 e = outcome check_993d59fb52a0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_993d59fb52a0_6.context = .yes ∧ e.party check_993d59fb52a0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_993d59fb52a0_6.action = .yes ∧ qualification check_993d59fb52a0_6 e = .yes :=
  review_iff check_993d59fb52a0_6 e
example : tests check_993d59fb52a0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第十三条（节选）　教育行政部门、学校应当将禁毒知识纳入教育、教学内容，对学生进行禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_4797477adf6c_13 : Rule :=
  ⟨"本条适用范围与共同条件", "教育行政部门、学校", "", "将禁毒知识纳入教育、教学内容，对学生进行禁毒宣传教育", .duty⟩
theorem rule_4797477adf6c_13 (e : Evidence) :
    review check_4797477adf6c_13 e = outcome check_4797477adf6c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_13.context = .yes ∧ e.party check_4797477adf6c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_13.action = .yes ∧ qualification check_4797477adf6c_13 e = .yes :=
  review_iff check_4797477adf6c_13 e
example : tests check_4797477adf6c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当加强对本单位工作人员的禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_4797477adf6c_16 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位和其他组织", "", "加强对本单位工作人员的禁毒宣传教育", .duty⟩
theorem rule_4797477adf6c_16 (e : Evidence) :
    review check_4797477adf6c_16 e = outcome check_4797477adf6c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_16.context = .yes ∧ e.party check_4797477adf6c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_16.action = .yes ∧ qualification check_4797477adf6c_16 e = .yes :=
  review_iff check_4797477adf6c_16 e
example : tests check_4797477adf6c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十六条（节选）　公安机关应当会同文化、商务等行业主管部门对娱乐场所和旅馆、洗浴、酒吧、网吧、会所等经营服务场所的管理人员、有关人员进行禁毒知识教育。
同一主体整组行为的履行义务
-/
def check_4797477adf6c_26 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "会同文化、商务等行业主管部门对娱乐场所和旅馆、洗浴、酒吧、网吧、会所等经营服务场所的管理人员、有关人员进行禁毒知识教育", .duty⟩
theorem rule_4797477adf6c_26 (e : Evidence) :
    review check_4797477adf6c_26 e = outcome check_4797477adf6c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_26.context = .yes ∧ e.party check_4797477adf6c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_26.action = .yes ∧ qualification check_4797477adf6c_26 e = .yes :=
  review_iff check_4797477adf6c_26 e
example : tests check_4797477adf6c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十九条（节选）　公路、铁路、水路、航空、城市轨道交通等交通运输经营单位应当建立健全驾驶人员吸毒筛查制度，将吸毒筛查纳入驾驶人员体检项目，并主动接受公安机关的监督检查；
同一主体整组行为的履行义务
-/
def check_4797477adf6c_29 : Rule :=
  ⟨"本条适用范围与共同条件", "公路、铁路、水路、航空、城市轨道交通等交通运输经营单位", "", "建立健全驾驶人员吸毒筛查制度，将吸毒筛查纳入驾驶人员体检项目，并主动接受公安机关的监督检查", .duty⟩
theorem rule_4797477adf6c_29 (e : Evidence) :
    review check_4797477adf6c_29 e = outcome check_4797477adf6c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_29.context = .yes ∧ e.party check_4797477adf6c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_29.action = .yes ∧ qualification check_4797477adf6c_29 e = .yes :=
  review_iff check_4797477adf6c_29 e
example : tests check_4797477adf6c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十一条（节选）　吸毒人员户籍所在地与现居住地不一致的，由现居住地公安机关负责动态管控，户籍所在地公安机关应当予以配合。
同一主体整组行为的履行义务
-/
def check_4797477adf6c_31 : Rule :=
  ⟨"吸毒人员户籍所在地与现居住地不一致的，由现居住地公安机关负责动态管控", "户籍所在地公安机关", "", "予以配合", .duty⟩
theorem rule_4797477adf6c_31 (e : Evidence) :
    review check_4797477adf6c_31 e = outcome check_4797477adf6c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_31.context = .yes ∧ e.party check_4797477adf6c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_31.action = .yes ∧ qualification check_4797477adf6c_31 e = .yes :=
  review_iff check_4797477adf6c_31 e
example : tests check_4797477adf6c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十一条（节选）　公安机关、司法行政部门应当设立专门的强制隔离戒毒场所，或者在强制隔离戒毒场所内开辟专门区域，收治病残强制隔离戒毒人员。
同一主体整组行为的履行义务
-/
def check_4797477adf6c_41 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "设立专门的强制隔离戒毒场所，或者在强制隔离戒毒场所内开辟专门区域，收治病残强制隔离戒毒人员", .duty⟩
theorem rule_4797477adf6c_41 (e : Evidence) :
    review check_4797477adf6c_41 e = outcome check_4797477adf6c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_41.context = .yes ∧ e.party check_4797477adf6c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_41.action = .yes ∧ qualification check_4797477adf6c_41 e = .yes :=
  review_iff check_4797477adf6c_41 e
example : tests check_4797477adf6c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十一条（节选）　省人民政府农业农村、林业草原主管部门应当依托相关科研机构、高等学校、种业企业等单位建设专业化、智能化种质资源鉴定评价与基因发掘平台，加快高通量鉴定、等位基因规模化发掘等技术应用，加强形态特征、生物学特性、品质、抗性等表型鉴定评价与基因型精准鉴定评价，构建特征库和分子指纹图谱库，发掘优异种质资源特性和利用价值，开展种质资源创新，创造具有高产优质、抗逆广适等特异性状的优异种质。
同一主体整组行为的履行义务
-/
def check_072129e34398_11 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府农业农村、林业草原主管部门", "", "依托相关科研机构、高等学校、种业企业等单位建设专业化、智能化种质资源鉴定评价与基因发掘平台，加快高通量鉴定、等位基因规模化发掘等技术应用，加强形态特征、生物学特性、品质、抗性等表型鉴定评价与基因型精准鉴定评价，构建特征库和分子指纹图谱库，发掘优异种质资源特性和利用价值，开展种质资源创新，创造具有高产优质、抗逆广适等特异性状的优异种质", .duty⟩
theorem rule_072129e34398_11 (e : Evidence) :
    review check_072129e34398_11 e = outcome check_072129e34398_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_11.context = .yes ∧ e.party check_072129e34398_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_11.action = .yes ∧ qualification check_072129e34398_11 e = .yes :=
  review_iff check_072129e34398_11 e
example : tests check_072129e34398_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十四条（节选）　衡水市、自然保护区内县级人民政府及其有关部门应当加强生态环境安全防范，依法做好防洪排涝和突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作。
同一主体整组行为的履行义务
-/
def check_98953e5f8e97_34 : Rule :=
  ⟨"本条适用范围与共同条件", "衡水市、自然保护区内县级人民政府及其有关部门", "", "加强生态环境安全防范，依法做好防洪排涝和突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作", .duty⟩
theorem rule_98953e5f8e97_34 (e : Evidence) :
    review check_98953e5f8e97_34 e = outcome check_98953e5f8e97_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_98953e5f8e97_34.context = .yes ∧ e.party check_98953e5f8e97_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98953e5f8e97_34.action = .yes ∧ qualification check_98953e5f8e97_34 e = .yes :=
  review_iff check_98953e5f8e97_34 e
example : tests check_98953e5f8e97_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
