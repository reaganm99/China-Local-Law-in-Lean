import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第七条（节选）　地方性法规规范应当明确、具体，具有针对性和可执行性。
主语或事项与履行记录
-/
def check_7e740532c39c_7 : Rule :=
  ⟨"地方性法规规范", .subject, "应当明确、具体，具有针对性和可执行性"⟩
theorem rule_7e740532c39c_7 (e : Evidence) :
    review check_7e740532c39c_7 e = .supports ↔ e.scope check_7e740532c39c_7.lead = .yes ∧
      e.subject check_7e740532c39c_7.lead = .yes ∧ frameMatches check_7e740532c39c_7 e = .yes ∧ e.excepted = .no ∧
      found check_7e740532c39c_7 e true = true ∧ found check_7e740532c39c_7 e false = false :=
  support_iff check_7e740532c39c_7 e
example : tests check_7e740532c39c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十六条（节选）　市人民政府有关部门起草的地方性法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出地方性法规案前应当负责做好协调工作。
前件与履行记录
-/
def check_7e740532c39c_46 : Rule :=
  ⟨"市人民政府有关部门起草的地方性法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出地方性法规案前", .condition, "应当负责做好协调工作"⟩
theorem rule_7e740532c39c_46 (e : Evidence) :
    review check_7e740532c39c_46 e = .supports ↔ e.scope check_7e740532c39c_46.lead = .yes ∧
      e.subject check_7e740532c39c_46.lead = .yes ∧ frameMatches check_7e740532c39c_46 e = .yes ∧ e.excepted = .no ∧
      found check_7e740532c39c_46 e true = true ∧ found check_7e740532c39c_46 e false = false :=
  support_iff check_7e740532c39c_46 e
example : tests check_7e740532c39c_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十二条（节选）　从事出租汽车客运的安全管理人员和驾驶员应当经专业培训后持证上岗。
主语或事项与履行记录
-/
def check_8dfa612722eb_12 : Rule :=
  ⟨"从事出租汽车客运的安全管理人员和驾驶员", .subject, "应当经专业培训后持证上岗"⟩
theorem rule_8dfa612722eb_12 (e : Evidence) :
    review check_8dfa612722eb_12 e = .supports ↔ e.scope check_8dfa612722eb_12.lead = .yes ∧
      e.subject check_8dfa612722eb_12.lead = .yes ∧ frameMatches check_8dfa612722eb_12 e = .yes ∧ e.excepted = .no ∧
      found check_8dfa612722eb_12 e true = true ∧ found check_8dfa612722eb_12 e false = false :=
  support_iff check_8dfa612722eb_12 e
example : tests check_8dfa612722eb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三十条（节选）　用户应当按照规定的计量标准和水价标准按时缴纳水费。
主语或事项与履行记录
-/
def check_a9b90ffd6e59_30 : Rule :=
  ⟨"用户", .subject, "应当按照规定的计量标准和水价标准按时缴纳水费"⟩
theorem rule_a9b90ffd6e59_30 (e : Evidence) :
    review check_a9b90ffd6e59_30 e = .supports ↔ e.scope check_a9b90ffd6e59_30.lead = .yes ∧
      e.subject check_a9b90ffd6e59_30.lead = .yes ∧ frameMatches check_a9b90ffd6e59_30 e = .yes ∧ e.excepted = .no ∧
      found check_a9b90ffd6e59_30 e true = true ∧ found check_a9b90ffd6e59_30 e false = false :=
  support_iff check_a9b90ffd6e59_30 e
example : tests check_a9b90ffd6e59_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十三条（节选）　市、县（区）人民政府、园区管委会应当从实际出发，利用原有的地形、地貌、水体、植被和历史文化遗产等自然、人文条件，以方便群众和改善城市生态环境为原则，合理设置各类城市绿地和城市绿道，完善提升滨河两岸园林绿化景观。
主语或事项与履行记录
-/
def check_1afd785b7837_23 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会", .subject, "应当从实际出发，利用原有的地形、地貌、水体、植被和历史文化遗产等自然、人文条件，以方便群众和改善城市生态环境为原则，合理设置各类城市绿地和城市绿道，完善提升滨河两岸园林绿化景观"⟩
theorem rule_1afd785b7837_23 (e : Evidence) :
    review check_1afd785b7837_23 e = .supports ↔ e.scope check_1afd785b7837_23.lead = .yes ∧
      e.subject check_1afd785b7837_23.lead = .yes ∧ frameMatches check_1afd785b7837_23 e = .yes ∧ e.excepted = .no ∧
      found check_1afd785b7837_23 e true = true ∧ found check_1afd785b7837_23 e false = false :=
  support_iff check_1afd785b7837_23 e
example : tests check_1afd785b7837_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十五条（节选）　在扬尘、扬沙等空气重污染天气情况下，对城市道路、广场和其他公共场所的清扫保洁工作，应当增加机械清扫、洒水、冲洗频次，降低地面积尘负荷。
主语或事项与履行记录
-/
def check_28e72d5853b2_45 : Rule :=
  ⟨"在扬尘、扬沙等空气重污染天气情况下，对城市道路、广场和其他公共场所的清扫保洁工作，", .subject, "应当增加机械清扫、洒水、冲洗频次，降低地面积尘负荷"⟩
theorem rule_28e72d5853b2_45 (e : Evidence) :
    review check_28e72d5853b2_45 e = .supports ↔ e.scope check_28e72d5853b2_45.lead = .yes ∧
      e.subject check_28e72d5853b2_45.lead = .yes ∧ frameMatches check_28e72d5853b2_45 e = .yes ∧ e.excepted = .no ∧
      found check_28e72d5853b2_45 e true = true ∧ found check_28e72d5853b2_45 e false = false :=
  support_iff check_28e72d5853b2_45 e
example : tests check_28e72d5853b2_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十八条（节选）　市、县（区）人民政府应当积极应对气候变化，统筹推进海绵城市和气候适应型城市建设。
主语或事项与履行记录
-/
def check_972e51a6eb71_18 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当积极应对气候变化，统筹推进海绵城市和气候适应型城市建设"⟩
theorem rule_972e51a6eb71_18 (e : Evidence) :
    review check_972e51a6eb71_18 e = .supports ↔ e.scope check_972e51a6eb71_18.lead = .yes ∧
      e.subject check_972e51a6eb71_18.lead = .yes ∧ frameMatches check_972e51a6eb71_18 e = .yes ∧ e.excepted = .no ∧
      found check_972e51a6eb71_18 e true = true ∧ found check_972e51a6eb71_18 e false = false :=
  support_iff check_972e51a6eb71_18 e
example : tests check_972e51a6eb71_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十条（节选）　市、县（区）市政设施管理维护机构和养护维修单位应当负责雨水、污水管道的主次干管及连接排水户接户井支管的养护维修，建立排水设施管理、维修、养护和疏浚制度，按照相关技术规范及防汛要求，及时检查、维护、清疏排水设施，保障排水设施的正常运行。
主语或事项与履行记录
-/
def check_972e51a6eb71_40 : Rule :=
  ⟨"市、县（区）市政设施管理维护机构和养护维修单位", .subject, "应当负责雨水、污水管道的主次干管及连接排水户接户井支管的养护维修，建立排水设施管理、维修、养护和疏浚制度，按照相关技术规范及防汛要求，及时检查、维护、清疏排水设施，保障排水设施的正常运行"⟩
theorem rule_972e51a6eb71_40 (e : Evidence) :
    review check_972e51a6eb71_40 e = .supports ↔ e.scope check_972e51a6eb71_40.lead = .yes ∧
      e.subject check_972e51a6eb71_40.lead = .yes ∧ frameMatches check_972e51a6eb71_40 e = .yes ∧ e.excepted = .no ∧
      found check_972e51a6eb71_40 e true = true ∧ found check_972e51a6eb71_40 e false = false :=
  support_iff check_972e51a6eb71_40 e
example : tests check_972e51a6eb71_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十六条（节选）　市、县（区）人民政府、园区管理机构应当突出负荷中心优势定位，以保障电解铝、锂电池、晶硅、绿色算力等高载能产业绿电供应为重点，遵循安全优先、绿色友好、权责对等、源荷匹配的原则，因地制宜、有序推动绿电直连项目，扩大绿电消纳规模，助力重点产业绿色低碳转型。
主语或事项与履行记录
-/
def check_97d706d20909_26 : Rule :=
  ⟨"市、县（区）人民政府、园区管理机构", .subject, "应当突出负荷中心优势定位，以保障电解铝、锂电池、晶硅、绿色算力等高载能产业绿电供应为重点，遵循安全优先、绿色友好、权责对等、源荷匹配的原则，因地制宜、有序推动绿电直连项目，扩大绿电消纳规模，助力重点产业绿色低碳转型"⟩
theorem rule_97d706d20909_26 (e : Evidence) :
    review check_97d706d20909_26 e = .supports ↔ e.scope check_97d706d20909_26.lead = .yes ∧
      e.subject check_97d706d20909_26.lead = .yes ∧ frameMatches check_97d706d20909_26 e = .yes ∧ e.excepted = .no ∧
      found check_97d706d20909_26 e true = true ∧ found check_97d706d20909_26 e false = false :=
  support_iff check_97d706d20909_26 e
set_option maxRecDepth 4096 in
example : tests check_97d706d20909_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十条（节选）　实行最严格水资源管理制度，市、县（区）人民政府、园区管委会应当确立水资源开发利用控制红线、用水效率控制红线和水功能区限制纳污红线，建立水资源管理的考核机制，提倡中水利用，逐步建设、完善中水利用设施，逐年提高中水利用率，推进节水型城市建设。
主语或事项与履行记录
-/
def check_1445905ad4fa_30 : Rule :=
  ⟨"实行最严格水资源管理制度，市、县（区）人民政府、园区管委会", .subject, "应当确立水资源开发利用控制红线、用水效率控制红线和水功能区限制纳污红线，建立水资源管理的考核机制，提倡中水利用，逐步建设、完善中水利用设施，逐年提高中水利用率，推进节水型城市建设"⟩
theorem rule_1445905ad4fa_30 (e : Evidence) :
    review check_1445905ad4fa_30 e = .supports ↔ e.scope check_1445905ad4fa_30.lead = .yes ∧
      e.subject check_1445905ad4fa_30.lead = .yes ∧ frameMatches check_1445905ad4fa_30 e = .yes ∧ e.excepted = .no ∧
      found check_1445905ad4fa_30 e true = true ∧ found check_1445905ad4fa_30 e false = false :=
  support_iff check_1445905ad4fa_30 e
example : tests check_1445905ad4fa_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十三条（节选）　生态环境保护、水务、林业和草原等行政主管部门应当根据职责范围，及时制止影响河道整洁、毁损绿化、污染大气、水、土壤等不文明行为。
主语或事项与履行记录
-/
def check_c36ce0762149_33 : Rule :=
  ⟨"生态环境保护、水务、林业和草原等行政主管部门", .subject, "应当根据职责范围，及时制止影响河道整洁、毁损绿化、污染大气、水、土壤等不文明行为"⟩
theorem rule_c36ce0762149_33 (e : Evidence) :
    review check_c36ce0762149_33 e = .supports ↔ e.scope check_c36ce0762149_33.lead = .yes ∧
      e.subject check_c36ce0762149_33.lead = .yes ∧ frameMatches check_c36ce0762149_33 e = .yes ∧ e.excepted = .no ∧
      found check_c36ce0762149_33 e true = true ∧ found check_c36ce0762149_33 e false = false :=
  support_iff check_c36ce0762149_33 e
example : tests check_c36ce0762149_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十九条（节选）　报纸、广播、电视及网络媒体和户外广告设施经营管理单位应当刊播公益广告，褒扬和宣传文明行为，依法依规曝光和批评不文明行为。
主语或事项与履行记录
-/
def check_c36ce0762149_39 : Rule :=
  ⟨"报纸、广播、电视及网络媒体和户外广告设施经营管理单位", .subject, "应当刊播公益广告，褒扬和宣传文明行为，依法依规曝光和批评不文明行为"⟩
theorem rule_c36ce0762149_39 (e : Evidence) :
    review check_c36ce0762149_39 e = .supports ↔ e.scope check_c36ce0762149_39.lead = .yes ∧
      e.subject check_c36ce0762149_39.lead = .yes ∧ frameMatches check_c36ce0762149_39 e = .yes ∧ e.excepted = .no ∧
      found check_c36ce0762149_39 e true = true ∧ found check_c36ce0762149_39 e false = false :=
  support_iff check_c36ce0762149_39 e
example : tests check_c36ce0762149_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十二条（节选）　餐厨垃圾应当在餐厨垃圾处置场（厂）处置。
主语或事项与履行记录
-/
def check_d4c7f8dc6bba_22 : Rule :=
  ⟨"餐厨垃圾", .subject, "应当在餐厨垃圾处置场（厂）处置"⟩
theorem rule_d4c7f8dc6bba_22 (e : Evidence) :
    review check_d4c7f8dc6bba_22 e = .supports ↔ e.scope check_d4c7f8dc6bba_22.lead = .yes ∧
      e.subject check_d4c7f8dc6bba_22.lead = .yes ∧ frameMatches check_d4c7f8dc6bba_22 e = .yes ∧ e.excepted = .no ∧
      found check_d4c7f8dc6bba_22 e true = true ∧ found check_d4c7f8dc6bba_22 e false = false :=
  support_iff check_d4c7f8dc6bba_22 e
example : tests check_d4c7f8dc6bba_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
