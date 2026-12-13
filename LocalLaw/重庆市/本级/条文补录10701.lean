import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三条（节选）　自贸试验区应当积极探索建设符合内陆开放发展定位的自由贸易港。
主语或事项与履行记录
-/
def check_13bb0ee18277_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极探索建设符合内陆开放发展定位的自由贸易港"⟩
theorem rule_13bb0ee18277_3 (e : Evidence) :
    review check_13bb0ee18277_3 e = .supports ↔ e.scope check_13bb0ee18277_3.lead = .yes ∧
      e.subject check_13bb0ee18277_3.lead = .yes ∧ frameMatches check_13bb0ee18277_3 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_3 e true = true ∧ found check_13bb0ee18277_3 e false = false :=
  support_iff check_13bb0ee18277_3 e
example : tests check_13bb0ee18277_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十一条（节选）　自贸试验区应当建立与成渝城市群协同发展机制，推动基础设施互联互通，促进开放通道与平台共建，加强市场有机融合，提升区域协同创新能力，实现公共服务对接共享。
主语或事项与履行记录
-/
def check_13bb0ee18277_41 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立与成渝城市群协同发展机制，推动基础设施互联互通，促进开放通道与平台共建，加强市场有机融合，提升区域协同创新能力，实现公共服务对接共享"⟩
theorem rule_13bb0ee18277_41 (e : Evidence) :
    review check_13bb0ee18277_41 e = .supports ↔ e.scope check_13bb0ee18277_41.lead = .yes ∧
      e.subject check_13bb0ee18277_41.lead = .yes ∧ frameMatches check_13bb0ee18277_41 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_41 e true = true ∧ found check_13bb0ee18277_41 e false = false :=
  support_iff check_13bb0ee18277_41 e
example : tests check_13bb0ee18277_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十九条（节选）　自贸试验区应当注重生态环境保护，鼓励区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
主语或事项与履行记录
-/
def check_13bb0ee18277_49 : Rule :=
  ⟨"自贸试验区", .subject, "应当注重生态环境保护，鼓励区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_13bb0ee18277_49 (e : Evidence) :
    review check_13bb0ee18277_49 e = .supports ↔ e.scope check_13bb0ee18277_49.lead = .yes ∧
      e.subject check_13bb0ee18277_49.lead = .yes ∧ frameMatches check_13bb0ee18277_49 e = .yes ∧ e.excepted = .no ∧
      found check_13bb0ee18277_49 e true = true ∧ found check_13bb0ee18277_49 e false = false :=
  support_iff check_13bb0ee18277_49 e
example : tests check_13bb0ee18277_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十条（节选）　适龄儿童、少年的父母或者其他法定监护人应当树立正确的教育观念，掌握科学的教育方法，加强与学校的沟通配合，关注其生理、心理状况，培养良好习惯，共同教育和引导适龄儿童、少年健康成长。
主语或事项与履行记录
-/
def check_309203bf7c3a_50 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人", .subject, "应当树立正确的教育观念，掌握科学的教育方法，加强与学校的沟通配合，关注其生理、心理状况，培养良好习惯，共同教育和引导适龄儿童、少年健康成长"⟩
theorem rule_309203bf7c3a_50 (e : Evidence) :
    review check_309203bf7c3a_50 e = .supports ↔ e.scope check_309203bf7c3a_50.lead = .yes ∧
      e.subject check_309203bf7c3a_50.lead = .yes ∧ frameMatches check_309203bf7c3a_50 e = .yes ∧ e.excepted = .no ∧
      found check_309203bf7c3a_50 e true = true ∧ found check_309203bf7c3a_50 e false = false :=
  support_iff check_309203bf7c3a_50 e
example : tests check_309203bf7c3a_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十二条（节选）　市、区县（自治县）人民政府用于实施义务教育财政拨款的增长比例应当高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长。
主语或事项与履行记录
-/
def check_309203bf7c3a_52 : Rule :=
  ⟨"市、区县（自治县）人民政府用于实施义务教育财政拨款的增长比例", .subject, "应当高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长"⟩
theorem rule_309203bf7c3a_52 (e : Evidence) :
    review check_309203bf7c3a_52 e = .supports ↔ e.scope check_309203bf7c3a_52.lead = .yes ∧
      e.subject check_309203bf7c3a_52.lead = .yes ∧ frameMatches check_309203bf7c3a_52 e = .yes ∧ e.excepted = .no ∧
      found check_309203bf7c3a_52 e true = true ∧ found check_309203bf7c3a_52 e false = false :=
  support_iff check_309203bf7c3a_52 e
example : tests check_309203bf7c3a_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三条（节选）　实施乡村振兴战略，必须坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，尊重农民主体地位，充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能，走中国特色社会主义乡村振兴道路，促进共同富裕。
主语或事项与履行记录
-/
def check_50f12768379e_3 : Rule :=
  ⟨"实施乡村振兴战略，", .subject, "必须坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，尊重农民主体地位，充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能，走中国特色社会主义乡村振兴道路，促进共同富裕"⟩
theorem rule_50f12768379e_3 (e : Evidence) :
    review check_50f12768379e_3 e = .supports ↔ e.scope check_50f12768379e_3.lead = .yes ∧
      e.subject check_50f12768379e_3.lead = .yes ∧ frameMatches check_50f12768379e_3 e = .yes ∧ e.excepted = .no ∧
      found check_50f12768379e_3 e true = true ∧ found check_50f12768379e_3 e false = false :=
  support_iff check_50f12768379e_3 e
set_option maxRecDepth 4096 in
example : tests check_50f12768379e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十七条（节选）　各级人民政府应当坚持以社会主义核心价值观为引领，加强乡村精神文明建设，健全乡村公共文化服务体系，传承弘扬中华优秀传统文化、社会主义先进文化，繁荣乡村文化，提升乡村社会文明程度。
主语或事项与履行记录
-/
def check_50f12768379e_27 : Rule :=
  ⟨"各级人民政府", .subject, "应当坚持以社会主义核心价值观为引领，加强乡村精神文明建设，健全乡村公共文化服务体系，传承弘扬中华优秀传统文化、社会主义先进文化，繁荣乡村文化，提升乡村社会文明程度"⟩
theorem rule_50f12768379e_27 (e : Evidence) :
    review check_50f12768379e_27 e = .supports ↔ e.scope check_50f12768379e_27.lead = .yes ∧
      e.subject check_50f12768379e_27.lead = .yes ∧ frameMatches check_50f12768379e_27 e = .yes ∧ e.excepted = .no ∧
      found check_50f12768379e_27 e true = true ∧ found check_50f12768379e_27 e false = false :=
  support_iff check_50f12768379e_27 e
example : tests check_50f12768379e_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十九条（节选）　基层群众性自治组织应当创新多层次议事协商形式，因地制宜建设各类村民议事平台，引导农村社会力量参与乡村治理。
主语或事项与履行记录
-/
def check_50f12768379e_39 : Rule :=
  ⟨"基层群众性自治组织", .subject, "应当创新多层次议事协商形式，因地制宜建设各类村民议事平台，引导农村社会力量参与乡村治理"⟩
theorem rule_50f12768379e_39 (e : Evidence) :
    review check_50f12768379e_39 e = .supports ↔ e.scope check_50f12768379e_39.lead = .yes ∧
      e.subject check_50f12768379e_39.lead = .yes ∧ frameMatches check_50f12768379e_39 e = .yes ∧ e.excepted = .no ∧
      found check_50f12768379e_39 e true = true ∧ found check_50f12768379e_39 e false = false :=
  support_iff check_50f12768379e_39 e
example : tests check_50f12768379e_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三条（节选）　生产者、销售者是产品质量的责任主体，应当依法从事产品生产、销售活动，诚信经营，接受监督。
主语或事项与履行记录
-/
def check_0dd2d8b7571c_3 : Rule :=
  ⟨"生产者、销售者是产品质量的责任主体，", .subject, "应当依法从事产品生产、销售活动，诚信经营，接受监督"⟩
theorem rule_0dd2d8b7571c_3 (e : Evidence) :
    review check_0dd2d8b7571c_3 e = .supports ↔ e.scope check_0dd2d8b7571c_3.lead = .yes ∧
      e.subject check_0dd2d8b7571c_3.lead = .yes ∧ frameMatches check_0dd2d8b7571c_3 e = .yes ∧ e.excepted = .no ∧
      found check_0dd2d8b7571c_3 e true = true ∧ found check_0dd2d8b7571c_3 e false = false :=
  support_iff check_0dd2d8b7571c_3 e
example : tests check_0dd2d8b7571c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十九条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_d51fe30272d4_69 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_d51fe30272d4_69 (e : Evidence) :
    review check_d51fe30272d4_69 e = .supports ↔ e.scope check_d51fe30272d4_69.lead = .yes ∧
      e.subject check_d51fe30272d4_69.lead = .yes ∧ frameMatches check_d51fe30272d4_69 e = .yes ∧ e.excepted = .no ∧
      found check_d51fe30272d4_69 e true = true ∧ found check_d51fe30272d4_69 e false = false :=
  support_iff check_d51fe30272d4_69 e
example : tests check_d51fe30272d4_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十六条（节选）　人民调解委员会调解纠纷应当分别向当事人询问纠纷的事实和情节，了解当事人的要求及其理由，根据需要向有关方面调查核实，做好调解前的准备工作。
主语或事项与履行记录
-/
def check_d7c2c61d3d90_26 : Rule :=
  ⟨"人民调解委员会调解纠纷", .subject, "应当分别向当事人询问纠纷的事实和情节，了解当事人的要求及其理由，根据需要向有关方面调查核实，做好调解前的准备工作"⟩
theorem rule_d7c2c61d3d90_26 (e : Evidence) :
    review check_d7c2c61d3d90_26 e = .supports ↔ e.scope check_d7c2c61d3d90_26.lead = .yes ∧
      e.subject check_d7c2c61d3d90_26.lead = .yes ∧ frameMatches check_d7c2c61d3d90_26 e = .yes ∧ e.excepted = .no ∧
      found check_d7c2c61d3d90_26 e true = true ∧ found check_d7c2c61d3d90_26 e false = false :=
  support_iff check_d7c2c61d3d90_26 e
example : tests check_d7c2c61d3d90_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十八条（节选）　市、区县（自治县）人民政府及其有关部门应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网、云计算等信息技术在政务服务领域的应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务。
主语或事项与履行记录
-/
def check_f5a18c8da102_38 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", .subject, "应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网、云计算等信息技术在政务服务领域的应用，不断提高政务服务质量，为市场主体提供规范、便利、高效的政务服务"⟩
theorem rule_f5a18c8da102_38 (e : Evidence) :
    review check_f5a18c8da102_38 e = .supports ↔ e.scope check_f5a18c8da102_38.lead = .yes ∧
      e.subject check_f5a18c8da102_38.lead = .yes ∧ frameMatches check_f5a18c8da102_38 e = .yes ∧ e.excepted = .no ∧
      found check_f5a18c8da102_38 e true = true ∧ found check_f5a18c8da102_38 e false = false :=
  support_iff check_f5a18c8da102_38 e
example : tests check_f5a18c8da102_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十六条（节选）　市、区县（自治县）人民政府应当深化投资审批制度改革，根据项目性质、投资规模等分类规范投资审批程序，精简审批要件，简化技术审查事项，强化项目决策与用地、规划等建设条件落实的协同，依托投资项目基础数据库，实行与相关审批在线并联办理。
主语或事项与履行记录
-/
def check_f5a18c8da102_46 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当深化投资审批制度改革，根据项目性质、投资规模等分类规范投资审批程序，精简审批要件，简化技术审查事项，强化项目决策与用地、规划等建设条件落实的协同，依托投资项目基础数据库，实行与相关审批在线并联办理"⟩
theorem rule_f5a18c8da102_46 (e : Evidence) :
    review check_f5a18c8da102_46 e = .supports ↔ e.scope check_f5a18c8da102_46.lead = .yes ∧
      e.subject check_f5a18c8da102_46.lead = .yes ∧ frameMatches check_f5a18c8da102_46 e = .yes ∧ e.excepted = .no ∧
      found check_f5a18c8da102_46 e true = true ∧ found check_f5a18c8da102_46 e false = false :=
  support_iff check_f5a18c8da102_46 e
example : tests check_f5a18c8da102_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十六条（节选）　市、区县（自治县）人民政府及其有关部门应当全面编制、及时更新惠企政策清单，完善政府网站、政务新媒体的惠企政策集中发布、归类展示、查询搜索等功能，畅通市场主体获取政策信息渠道，提高市场主体对惠企政策的知晓度。
主语或事项与履行记录
-/
def check_f5a18c8da102_56 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", .subject, "应当全面编制、及时更新惠企政策清单，完善政府网站、政务新媒体的惠企政策集中发布、归类展示、查询搜索等功能，畅通市场主体获取政策信息渠道，提高市场主体对惠企政策的知晓度"⟩
theorem rule_f5a18c8da102_56 (e : Evidence) :
    review check_f5a18c8da102_56 e = .supports ↔ e.scope check_f5a18c8da102_56.lead = .yes ∧
      e.subject check_f5a18c8da102_56.lead = .yes ∧ frameMatches check_f5a18c8da102_56 e = .yes ∧ e.excepted = .no ∧
      found check_f5a18c8da102_56 e true = true ∧ found check_f5a18c8da102_56 e false = false :=
  support_iff check_f5a18c8da102_56 e
example : tests check_f5a18c8da102_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十九条（节选）　同一部门对市场主体实施的多项检查，应当尽可能合并进行。
主语或事项与履行记录
-/
def check_f5a18c8da102_59 : Rule :=
  ⟨"同一部门对市场主体实施的多项检查，", .subject, "应当尽可能合并进行"⟩
theorem rule_f5a18c8da102_59 (e : Evidence) :
    review check_f5a18c8da102_59 e = .supports ↔ e.scope check_f5a18c8da102_59.lead = .yes ∧
      e.subject check_f5a18c8da102_59.lead = .yes ∧ frameMatches check_f5a18c8da102_59 e = .yes ∧ e.excepted = .no ∧
      found check_f5a18c8da102_59 e true = true ∧ found check_f5a18c8da102_59 e false = false :=
  support_iff check_f5a18c8da102_59 e
example : tests check_f5a18c8da102_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第九条（节选）　供销合作社应当持续深化综合改革，完善体制机制，加快成为服务农民生产生活的综合平台，成为党和政府密切联系农民群众的桥梁纽带。
主语或事项与履行记录
-/
def check_b6d4c568f101_9 : Rule :=
  ⟨"供销合作社", .subject, "应当持续深化综合改革，完善体制机制，加快成为服务农民生产生活的综合平台，成为党和政府密切联系农民群众的桥梁纽带"⟩
theorem rule_b6d4c568f101_9 (e : Evidence) :
    review check_b6d4c568f101_9 e = .supports ↔ e.scope check_b6d4c568f101_9.lead = .yes ∧
      e.subject check_b6d4c568f101_9.lead = .yes ∧ frameMatches check_b6d4c568f101_9 e = .yes ∧ e.excepted = .no ∧
      found check_b6d4c568f101_9 e true = true ∧ found check_b6d4c568f101_9 e false = false :=
  support_iff check_b6d4c568f101_9 e
example : tests check_b6d4c568f101_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第四条（节选）　全民健身应当弘扬社会主义核心价值观，坚持以人民健康为中心，普及健身知识，倡导健康理念，遵循政府主导、社会参与、单位支持、共建共享、文明和谐的原则。
主语或事项与履行记录
-/
def check_324ff434fc20_4 : Rule :=
  ⟨"全民健身", .subject, "应当弘扬社会主义核心价值观，坚持以人民健康为中心，普及健身知识，倡导健康理念，遵循政府主导、社会参与、单位支持、共建共享、文明和谐的原则"⟩
theorem rule_324ff434fc20_4 (e : Evidence) :
    review check_324ff434fc20_4 e = .supports ↔ e.scope check_324ff434fc20_4.lead = .yes ∧
      e.subject check_324ff434fc20_4.lead = .yes ∧ frameMatches check_324ff434fc20_4 e = .yes ∧ e.excepted = .no ∧
      found check_324ff434fc20_4 e true = true ∧ found check_324ff434fc20_4 e false = false :=
  support_iff check_324ff434fc20_4 e
example : tests check_324ff434fc20_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十六条（节选）　公共汽车客运相邻站点之间的距离，同一站点上下行站点之间的距离，以及公共汽车客运站点与机场、火车站、轨道交通车站、长途汽车站、客运港口之间的距离，应当方便乘客出行及换乘，符合相关技术标准。
主语或事项与履行记录
-/
def check_e8bbcef12b25_16 : Rule :=
  ⟨"公共汽车客运相邻站点之间的距离，同一站点上下行站点之间的距离，以及公共汽车客运站点与机场、火车站、轨道交通车站、长途汽车站、客运港口之间的距离，", .subject, "应当方便乘客出行及换乘，符合相关技术标准"⟩
theorem rule_e8bbcef12b25_16 (e : Evidence) :
    review check_e8bbcef12b25_16 e = .supports ↔ e.scope check_e8bbcef12b25_16.lead = .yes ∧
      e.subject check_e8bbcef12b25_16.lead = .yes ∧ frameMatches check_e8bbcef12b25_16 e = .yes ∧ e.excepted = .no ∧
      found check_e8bbcef12b25_16 e true = true ∧ found check_e8bbcef12b25_16 e false = false :=
  support_iff check_e8bbcef12b25_16 e
example : tests check_e8bbcef12b25_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十九条（节选）　经批准的超限运输车辆应当携带公路管理机构核发的超限运输车辆通行证，按照指定的时间、路线、速度行驶，并悬挂明显标志。
主语或事项与履行记录
-/
def check_bd6e978d743a_39 : Rule :=
  ⟨"经批准的超限运输车辆", .subject, "应当携带公路管理机构核发的超限运输车辆通行证，按照指定的时间、路线、速度行驶，并悬挂明显标志"⟩
theorem rule_bd6e978d743a_39 (e : Evidence) :
    review check_bd6e978d743a_39 e = .supports ↔ e.scope check_bd6e978d743a_39.lead = .yes ∧
      e.subject check_bd6e978d743a_39.lead = .yes ∧ frameMatches check_bd6e978d743a_39 e = .yes ∧ e.excepted = .no ∧
      found check_bd6e978d743a_39 e true = true ∧ found check_bd6e978d743a_39 e false = false :=
  support_iff check_bd6e978d743a_39 e
example : tests check_bd6e978d743a_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当强化基本养老服务供给，直接提供或者支持有关主体向老年人提供基础性、普惠性、兜底性服务，制定并公布本级基本养老服务清单，明确基本养老服务的对象、内容、标准、方式、责任主体等，并根据人口、经济社会发展情况适时调整。
主语或事项与履行记录
-/
def check_d1e863f783fb_12 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当强化基本养老服务供给，直接提供或者支持有关主体向老年人提供基础性、普惠性、兜底性服务，制定并公布本级基本养老服务清单，明确基本养老服务的对象、内容、标准、方式、责任主体等，并根据人口、经济社会发展情况适时调整"⟩
theorem rule_d1e863f783fb_12 (e : Evidence) :
    review check_d1e863f783fb_12 e = .supports ↔ e.scope check_d1e863f783fb_12.lead = .yes ∧
      e.subject check_d1e863f783fb_12.lead = .yes ∧ frameMatches check_d1e863f783fb_12 e = .yes ∧ e.excepted = .no ∧
      found check_d1e863f783fb_12 e true = true ∧ found check_d1e863f783fb_12 e false = false :=
  support_iff check_d1e863f783fb_12 e
example : tests check_d1e863f783fb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第七条（节选）　市、区县（自治县）人民政府应当将本行政区域历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑的保护工作纳入国民经济和社会发展规划，将保护资金列入本级财政预算，专项用于保护和管理。
主语或事项与履行记录
-/
def check_ddf2fb5a196c_7 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当将本行政区域历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑的保护工作纳入国民经济和社会发展规划，将保护资金列入本级财政预算，专项用于保护和管理"⟩
theorem rule_ddf2fb5a196c_7 (e : Evidence) :
    review check_ddf2fb5a196c_7 e = .supports ↔ e.scope check_ddf2fb5a196c_7.lead = .yes ∧
      e.subject check_ddf2fb5a196c_7.lead = .yes ∧ frameMatches check_ddf2fb5a196c_7 e = .yes ∧ e.excepted = .no ∧
      found check_ddf2fb5a196c_7 e true = true ∧ found check_ddf2fb5a196c_7 e false = false :=
  support_iff check_ddf2fb5a196c_7 e
example : tests check_ddf2fb5a196c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十九条（节选）　专家提供的咨询意见应当由专家签名，并存入鉴定档案。
主语或事项与履行记录
-/
def check_7ec003e486ca_29 : Rule :=
  ⟨"专家提供的咨询意见", .subject, "应当由专家签名，并存入鉴定档案"⟩
theorem rule_7ec003e486ca_29 (e : Evidence) :
    review check_7ec003e486ca_29 e = .supports ↔ e.scope check_7ec003e486ca_29.lead = .yes ∧
      e.subject check_7ec003e486ca_29.lead = .yes ∧ frameMatches check_7ec003e486ca_29 e = .yes ∧ e.excepted = .no ∧
      found check_7ec003e486ca_29 e true = true ∧ found check_7ec003e486ca_29 e false = false :=
  support_iff check_7ec003e486ca_29 e
example : tests check_7ec003e486ca_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十五条（节选）　人民代表大会换届后，人民政府秘书长、局长、主任，中级人民法院院长，人民检察院分院检察长应当提请人大常委会决定任命。
主语或事项与履行记录
-/
def check_d247b3f1c772_15 : Rule :=
  ⟨"人民代表大会换届后，人民政府秘书长、局长、主任，中级人民法院院长，人民检察院分院检察长", .subject, "应当提请人大常委会决定任命"⟩
theorem rule_d247b3f1c772_15 (e : Evidence) :
    review check_d247b3f1c772_15 e = .supports ↔ e.scope check_d247b3f1c772_15.lead = .yes ∧
      e.subject check_d247b3f1c772_15.lead = .yes ∧ frameMatches check_d247b3f1c772_15 e = .yes ∧ e.excepted = .no ∧
      found check_d247b3f1c772_15 e true = true ∧ found check_d247b3f1c772_15 e false = false :=
  support_iff check_d247b3f1c772_15 e
example : tests check_d247b3f1c772_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十五条（节选）　申请以租赁、授权经营、作价出资或者入股方式取得的国有建设用地使用权初始登记，应当依据取得方式分别提交租赁合同、授权经营批准文件、土地使用权出资或者入股批准文件等土地资产处置批准文件与原土地使用权证、土地勘测定界报告。
主语或事项与履行记录
-/
def check_093e81c0475a_35 : Rule :=
  ⟨"申请以租赁、授权经营、作价出资或者入股方式取得的国有建设用地使用权初始登记，", .subject, "应当依据取得方式分别提交租赁合同、授权经营批准文件、土地使用权出资或者入股批准文件等土地资产处置批准文件与原土地使用权证、土地勘测定界报告"⟩
theorem rule_093e81c0475a_35 (e : Evidence) :
    review check_093e81c0475a_35 e = .supports ↔ e.scope check_093e81c0475a_35.lead = .yes ∧
      e.subject check_093e81c0475a_35.lead = .yes ∧ frameMatches check_093e81c0475a_35 e = .yes ∧ e.excepted = .no ∧
      found check_093e81c0475a_35 e true = true ∧ found check_093e81c0475a_35 e false = false :=
  support_iff check_093e81c0475a_35 e
example : tests check_093e81c0475a_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第九条（节选）　依附于城市道路建设的城市管线，应当与城市道路同步规划、同步设计、同步建设、同步验收。
主语或事项与履行记录
-/
def check_7b5d1b11c9b6_9 : Rule :=
  ⟨"依附于城市道路建设的城市管线，", .subject, "应当与城市道路同步规划、同步设计、同步建设、同步验收"⟩
theorem rule_7b5d1b11c9b6_9 (e : Evidence) :
    review check_7b5d1b11c9b6_9 e = .supports ↔ e.scope check_7b5d1b11c9b6_9.lead = .yes ∧
      e.subject check_7b5d1b11c9b6_9.lead = .yes ∧ frameMatches check_7b5d1b11c9b6_9 e = .yes ∧ e.excepted = .no ∧
      found check_7b5d1b11c9b6_9 e true = true ∧ found check_7b5d1b11c9b6_9 e false = false :=
  support_iff check_7b5d1b11c9b6_9 e
example : tests check_7b5d1b11c9b6_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十九条（节选）　基层法律服务工作者、基层法律服务所应当加入市基层法律服务工作者协会。
主语或事项与履行记录
-/
def check_6ddbca4bca15_39 : Rule :=
  ⟨"基层法律服务工作者、基层法律服务所", .subject, "应当加入市基层法律服务工作者协会"⟩
theorem rule_6ddbca4bca15_39 (e : Evidence) :
    review check_6ddbca4bca15_39 e = .supports ↔ e.scope check_6ddbca4bca15_39.lead = .yes ∧
      e.subject check_6ddbca4bca15_39.lead = .yes ∧ frameMatches check_6ddbca4bca15_39 e = .yes ∧ e.excepted = .no ∧
      found check_6ddbca4bca15_39 e true = true ∧ found check_6ddbca4bca15_39 e false = false :=
  support_iff check_6ddbca4bca15_39 e
example : tests check_6ddbca4bca15_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十八条（节选）　市、区县（自治县）人民政府或者其授权的天然气管理部门应当根据公布的天然气特许经营项目实施方案，通过依法招标的方式，选择天然气经营企业。
主语或事项与履行记录
-/
def check_bb459f0b56b4_18 : Rule :=
  ⟨"市、区县（自治县）人民政府或者其授权的天然气管理部门", .subject, "应当根据公布的天然气特许经营项目实施方案，通过依法招标的方式，选择天然气经营企业"⟩
theorem rule_bb459f0b56b4_18 (e : Evidence) :
    review check_bb459f0b56b4_18 e = .supports ↔ e.scope check_bb459f0b56b4_18.lead = .yes ∧
      e.subject check_bb459f0b56b4_18.lead = .yes ∧ frameMatches check_bb459f0b56b4_18 e = .yes ∧ e.excepted = .no ∧
      found check_bb459f0b56b4_18 e true = true ∧ found check_bb459f0b56b4_18 e false = false :=
  support_iff check_bb459f0b56b4_18 e
example : tests check_bb459f0b56b4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二条（节选）　妇女应当自尊、自信、自立、自强，依法维护自己的合法权益，认真履行宪法、法律所规定的义务。
主语或事项与履行记录
-/
def check_9d665c54bbbc_2 : Rule :=
  ⟨"妇女", .subject, "应当自尊、自信、自立、自强，依法维护自己的合法权益，认真履行宪法、法律所规定的义务"⟩
theorem rule_9d665c54bbbc_2 (e : Evidence) :
    review check_9d665c54bbbc_2 e = .supports ↔ e.scope check_9d665c54bbbc_2.lead = .yes ∧
      e.subject check_9d665c54bbbc_2.lead = .yes ∧ frameMatches check_9d665c54bbbc_2 e = .yes ∧ e.excepted = .no ∧
      found check_9d665c54bbbc_2 e true = true ∧ found check_9d665c54bbbc_2 e false = false :=
  support_iff check_9d665c54bbbc_2 e
example : tests check_9d665c54bbbc_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十三条（节选）　代表持证视察的情况和意见，应当向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告。
主语或事项与履行记录
-/
def check_a75e051f3c19_33 : Rule :=
  ⟨"代表持证视察的情况和意见，", .subject, "应当向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告"⟩
theorem rule_a75e051f3c19_33 (e : Evidence) :
    review check_a75e051f3c19_33 e = .supports ↔ e.scope check_a75e051f3c19_33.lead = .yes ∧
      e.subject check_a75e051f3c19_33.lead = .yes ∧ frameMatches check_a75e051f3c19_33 e = .yes ∧ e.excepted = .no ∧
      found check_a75e051f3c19_33 e true = true ∧ found check_a75e051f3c19_33 e false = false :=
  support_iff check_a75e051f3c19_33 e
example : tests check_a75e051f3c19_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十七条（节选）　为了便于代表执行代表职务，市、区县（自治县）和乡、民族乡、镇的人民代表大会应当为本级人民代表大会代表制发代表证。
主语或事项与履行记录
-/
def check_a75e051f3c19_57 : Rule :=
  ⟨"为了便于代表执行代表职务，市、区县（自治县）和乡、民族乡、镇的人民代表大会", .subject, "应当为本级人民代表大会代表制发代表证"⟩
theorem rule_a75e051f3c19_57 (e : Evidence) :
    review check_a75e051f3c19_57 e = .supports ↔ e.scope check_a75e051f3c19_57.lead = .yes ∧
      e.subject check_a75e051f3c19_57.lead = .yes ∧ frameMatches check_a75e051f3c19_57 e = .yes ∧ e.excepted = .no ∧
      found check_a75e051f3c19_57 e true = true ∧ found check_a75e051f3c19_57 e false = false :=
  support_iff check_a75e051f3c19_57 e
example : tests check_a75e051f3c19_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十九条（节选）　市、区县（自治县）人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，及时通报情况，并将办理结果反馈领衔代表。
主语或事项与履行记录
-/
def check_a75e051f3c19_59 : Rule :=
  ⟨"市、区县（自治县）人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，及时通报情况，并将办理结果反馈领衔代表"⟩
theorem rule_a75e051f3c19_59 (e : Evidence) :
    review check_a75e051f3c19_59 e = .supports ↔ e.scope check_a75e051f3c19_59.lead = .yes ∧
      e.subject check_a75e051f3c19_59.lead = .yes ∧ frameMatches check_a75e051f3c19_59 e = .yes ∧ e.excepted = .no ∧
      found check_a75e051f3c19_59 e true = true ∧ found check_a75e051f3c19_59 e false = false :=
  support_iff check_a75e051f3c19_59 e
example : tests check_a75e051f3c19_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十三条（节选）　选民的年龄计算，应当以当地选举日为截止日期。
主语或事项与履行记录
-/
def check_2a1150c521ab_23 : Rule :=
  ⟨"选民的年龄计算，", .subject, "应当以当地选举日为截止日期"⟩
theorem rule_2a1150c521ab_23 (e : Evidence) :
    review check_2a1150c521ab_23 e = .supports ↔ e.scope check_2a1150c521ab_23.lead = .yes ∧
      e.subject check_2a1150c521ab_23.lead = .yes ∧ frameMatches check_2a1150c521ab_23 e = .yes ∧ e.excepted = .no ∧
      found check_2a1150c521ab_23 e true = true ∧ found check_2a1150c521ab_23 e false = false :=
  support_iff check_2a1150c521ab_23 e
example : tests check_2a1150c521ab_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十四条（节选）　本市各级人民代表大会代表实行差额选举，代表候选人的人数应当多于应选代表的名额。
主语或事项与履行记录
-/
def check_2a1150c521ab_34 : Rule :=
  ⟨"本市各级人民代表大会代表实行差额选举，代表候选人的人数", .subject, "应当多于应选代表的名额"⟩
theorem rule_2a1150c521ab_34 (e : Evidence) :
    review check_2a1150c521ab_34 e = .supports ↔ e.scope check_2a1150c521ab_34.lead = .yes ∧
      e.subject check_2a1150c521ab_34.lead = .yes ∧ frameMatches check_2a1150c521ab_34 e = .yes ∧ e.excepted = .no ∧
      found check_2a1150c521ab_34 e true = true ∧ found check_2a1150c521ab_34 e false = false :=
  support_iff check_2a1150c521ab_34 e
example : tests check_2a1150c521ab_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十一条（节选）　市文化主管部门应当根据国家基本公共文化服务指导标准和本市基本公共文化服务实施标准，结合经济社会发展水平、人口分布和结构、环境条件、文化特色，合理确定公共文化设施布局，编制全市和市人民政府确定区域的公共文化设施专项规划，并按照法定程序报市人民政府审批后纳入城乡规划或者国土空间规划。
主语或事项与履行记录
-/
def check_e5e70d0fa486_11 : Rule :=
  ⟨"市文化主管部门", .subject, "应当根据国家基本公共文化服务指导标准和本市基本公共文化服务实施标准，结合经济社会发展水平、人口分布和结构、环境条件、文化特色，合理确定公共文化设施布局，编制全市和市人民政府确定区域的公共文化设施专项规划，并按照法定程序报市人民政府审批后纳入城乡规划或者国土空间规划"⟩
theorem rule_e5e70d0fa486_11 (e : Evidence) :
    review check_e5e70d0fa486_11 e = .supports ↔ e.scope check_e5e70d0fa486_11.lead = .yes ∧
      e.subject check_e5e70d0fa486_11.lead = .yes ∧ frameMatches check_e5e70d0fa486_11 e = .yes ∧ e.excepted = .no ∧
      found check_e5e70d0fa486_11 e true = true ∧ found check_e5e70d0fa486_11 e false = false :=
  support_iff check_e5e70d0fa486_11 e
set_option maxRecDepth 4096 in
example : tests check_e5e70d0fa486_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三条（节选）　家庭应当树立优良家风，弘扬家庭美德，重视家庭文明建设。
主语或事项与履行记录
-/
def check_dc0456dfb0b0_3 : Rule :=
  ⟨"家庭", .subject, "应当树立优良家风，弘扬家庭美德，重视家庭文明建设"⟩
theorem rule_dc0456dfb0b0_3 (e : Evidence) :
    review check_dc0456dfb0b0_3 e = .supports ↔ e.scope check_dc0456dfb0b0_3.lead = .yes ∧
      e.subject check_dc0456dfb0b0_3.lead = .yes ∧ frameMatches check_dc0456dfb0b0_3 e = .yes ∧ e.excepted = .no ∧
      found check_dc0456dfb0b0_3 e true = true ∧ found check_dc0456dfb0b0_3 e false = false :=
  support_iff check_dc0456dfb0b0_3 e
example : tests check_dc0456dfb0b0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三条（节选）　人大常委会行使监督职权，应当围绕党和国家工作大局，聚焦全市工作重点，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，为现代化新重庆建设提供法治保障。
主语或事项与履行记录
-/
def check_5da8a2c44507_3 : Rule :=
  ⟨"人大常委会行使监督职权，", .subject, "应当围绕党和国家工作大局，聚焦全市工作重点，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，为现代化新重庆建设提供法治保障"⟩
theorem rule_5da8a2c44507_3 (e : Evidence) :
    review check_5da8a2c44507_3 e = .supports ↔ e.scope check_5da8a2c44507_3.lead = .yes ∧
      e.subject check_5da8a2c44507_3.lead = .yes ∧ frameMatches check_5da8a2c44507_3 e = .yes ∧ e.excepted = .no ∧
      found check_5da8a2c44507_3 e true = true ∧ found check_5da8a2c44507_3 e false = false :=
  support_iff check_5da8a2c44507_3 e
example : tests check_5da8a2c44507_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第七条（节选）　各级广播电台、电视台应当以普通话作为播音、主持、采访的基本用语。
主语或事项与履行记录
-/
def check_1bd6413f0e4d_7 : Rule :=
  ⟨"各级广播电台、电视台", .subject, "应当以普通话作为播音、主持、采访的基本用语"⟩
theorem rule_1bd6413f0e4d_7 (e : Evidence) :
    review check_1bd6413f0e4d_7 e = .supports ↔ e.scope check_1bd6413f0e4d_7.lead = .yes ∧
      e.subject check_1bd6413f0e4d_7.lead = .yes ∧ frameMatches check_1bd6413f0e4d_7 e = .yes ∧ e.excepted = .no ∧
      found check_1bd6413f0e4d_7 e true = true ∧ found check_1bd6413f0e4d_7 e false = false :=
  support_iff check_1bd6413f0e4d_7 e
example : tests check_1bd6413f0e4d_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第九条（节选）　公共服务行业的名称牌、标牌、指示牌、电子屏幕、标语、公文、印章、票据、报表、说明书、宣传材料等，应当以规范汉字为基本用字。
主语或事项与履行记录
-/
def check_1bd6413f0e4d_9 : Rule :=
  ⟨"公共服务行业的名称牌、标牌、指示牌、电子屏幕、标语、公文、印章、票据、报表、说明书、宣传材料等，", .subject, "应当以规范汉字为基本用字"⟩
theorem rule_1bd6413f0e4d_9 (e : Evidence) :
    review check_1bd6413f0e4d_9 e = .supports ↔ e.scope check_1bd6413f0e4d_9.lead = .yes ∧
      e.subject check_1bd6413f0e4d_9.lead = .yes ∧ frameMatches check_1bd6413f0e4d_9 e = .yes ∧ e.excepted = .no ∧
      found check_1bd6413f0e4d_9 e true = true ∧ found check_1bd6413f0e4d_9 e false = false :=
  support_iff check_1bd6413f0e4d_9 e
example : tests check_1bd6413f0e4d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第十二条（节选）　广告应当以国家通用语言文字为基本用语用字。
主语或事项与履行记录
-/
def check_1bd6413f0e4d_12 : Rule :=
  ⟨"广告", .subject, "应当以国家通用语言文字为基本用语用字"⟩
theorem rule_1bd6413f0e4d_12 (e : Evidence) :
    review check_1bd6413f0e4d_12 e = .supports ↔ e.scope check_1bd6413f0e4d_12.lead = .yes ∧
      e.subject check_1bd6413f0e4d_12.lead = .yes ∧ frameMatches check_1bd6413f0e4d_12 e = .yes ∧ e.excepted = .no ∧
      found check_1bd6413f0e4d_12 e true = true ∧ found check_1bd6413f0e4d_12 e false = false :=
  support_iff check_1bd6413f0e4d_12 e
example : tests check_1bd6413f0e4d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第三条（节选）　每个公民和组织都应当尊重和爱护国旗。
主语或事项与履行记录
-/
def check_493407d72339_3 : Rule :=
  ⟨"每个公民和组织都", .subject, "应当尊重和爱护国旗"⟩
theorem rule_493407d72339_3 (e : Evidence) :
    review check_493407d72339_3 e = .supports ↔ e.scope check_493407d72339_3.lead = .yes ∧
      e.subject check_493407d72339_3.lead = .yes ∧ frameMatches check_493407d72339_3 e = .yes ∧ e.excepted = .no ∧
      found check_493407d72339_3 e true = true ∧ found check_493407d72339_3 e false = false :=
  support_iff check_493407d72339_3 e
example : tests check_493407d72339_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第六条（节选）　市人民代表大会和归侨侨眷人数较多的区县（自治县）人民代表大会应当有一定名额的归侨侨眷代表。
主语或事项与履行记录
-/
def check_9c2f813d52fd_6 : Rule :=
  ⟨"市人民代表大会和归侨侨眷人数较多的区县（自治县）人民代表大会", .subject, "应当有一定名额的归侨侨眷代表"⟩
theorem rule_9c2f813d52fd_6 (e : Evidence) :
    review check_9c2f813d52fd_6 e = .supports ↔ e.scope check_9c2f813d52fd_6.lead = .yes ∧
      e.subject check_9c2f813d52fd_6.lead = .yes ∧ frameMatches check_9c2f813d52fd_6 e = .yes ∧ e.excepted = .no ∧
      found check_9c2f813d52fd_6 e true = true ∧ found check_9c2f813d52fd_6 e false = false :=
  support_iff check_9c2f813d52fd_6 e
example : tests check_9c2f813d52fd_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十八条（节选）　图书馆、博物馆、科技馆、文化馆、美术馆、体育馆（场）等社会公共文化体育设施，以及历史文化古迹和革命纪念馆（地）应当对教师实行优待。
主语或事项与履行记录
-/
def check_24fccb016346_18 : Rule :=
  ⟨"图书馆、博物馆、科技馆、文化馆、美术馆、体育馆（场）等社会公共文化体育设施，以及历史文化古迹和革命纪念馆（地）", .subject, "应当对教师实行优待"⟩
theorem rule_24fccb016346_18 (e : Evidence) :
    review check_24fccb016346_18 e = .supports ↔ e.scope check_24fccb016346_18.lead = .yes ∧
      e.subject check_24fccb016346_18.lead = .yes ∧ frameMatches check_24fccb016346_18 e = .yes ∧ e.excepted = .no ∧
      found check_24fccb016346_18 e true = true ∧ found check_24fccb016346_18 e false = false :=
  support_iff check_24fccb016346_18 e
example : tests check_24fccb016346_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十九条（节选）　村卫生站应当有专兼职的乡村医生负责母婴保健工作。
主语或事项与履行记录
-/
def check_e957d3c4857e_39 : Rule :=
  ⟨"村卫生站", .subject, "应当有专兼职的乡村医生负责母婴保健工作"⟩
theorem rule_e957d3c4857e_39 (e : Evidence) :
    review check_e957d3c4857e_39 e = .supports ↔ e.scope check_e957d3c4857e_39.lead = .yes ∧
      e.subject check_e957d3c4857e_39.lead = .yes ∧ frameMatches check_e957d3c4857e_39 e = .yes ∧ e.excepted = .no ∧
      found check_e957d3c4857e_39 e true = true ∧ found check_e957d3c4857e_39 e false = false :=
  support_iff check_e957d3c4857e_39 e
example : tests check_e957d3c4857e_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十一条（节选）　国家分配给本市的三峡库区移民后期扶持基金和其他资金，应当严格按国家规定的用途使用。
主语或事项与履行记录
-/
def check_540e00300e52_61 : Rule :=
  ⟨"国家分配给本市的三峡库区移民后期扶持基金和其他资金，", .subject, "应当严格按国家规定的用途使用"⟩
theorem rule_540e00300e52_61 (e : Evidence) :
    review check_540e00300e52_61 e = .supports ↔ e.scope check_540e00300e52_61.lead = .yes ∧
      e.subject check_540e00300e52_61.lead = .yes ∧ frameMatches check_540e00300e52_61 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_61 e true = true ∧ found check_540e00300e52_61 e false = false :=
  support_iff check_540e00300e52_61 e
example : tests check_540e00300e52_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五十五条（节选）　辖有居民委员会的乡、民族乡、镇人民政府，在居民委员会选举中履行本办法规定的应当由街道办事处履行的职责。
主语或事项与履行记录
-/
def check_5dc78122069b_55 : Rule :=
  ⟨"辖有居民委员会的乡、民族乡、镇人民政府，在居民委员会选举中履行本办法规定的", .subject, "应当由街道办事处履行的职责"⟩
theorem rule_5dc78122069b_55 (e : Evidence) :
    review check_5dc78122069b_55 e = .supports ↔ e.scope check_5dc78122069b_55.lead = .yes ∧
      e.subject check_5dc78122069b_55.lead = .yes ∧ frameMatches check_5dc78122069b_55 e = .yes ∧ e.excepted = .no ∧
      found check_5dc78122069b_55 e true = true ∧ found check_5dc78122069b_55 e false = false :=
  support_iff check_5dc78122069b_55 e
example : tests check_5dc78122069b_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十八条（节选）　基层工会占用生产（工作）时间开展活动，应当事先与所在单位协商确定。
主语或事项与履行记录
-/
def check_bbaa37f8d789_18 : Rule :=
  ⟨"基层工会占用生产（工作）时间开展活动，", .subject, "应当事先与所在单位协商确定"⟩
theorem rule_bbaa37f8d789_18 (e : Evidence) :
    review check_bbaa37f8d789_18 e = .supports ↔ e.scope check_bbaa37f8d789_18.lead = .yes ∧
      e.subject check_bbaa37f8d789_18.lead = .yes ∧ frameMatches check_bbaa37f8d789_18 e = .yes ∧ e.excepted = .no ∧
      found check_bbaa37f8d789_18 e true = true ∧ found check_bbaa37f8d789_18 e false = false :=
  support_iff check_bbaa37f8d789_18 e
example : tests check_bbaa37f8d789_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十七条（节选）　绿带、花坛（池）内的泥土土面应当低于边缘石0.1米以上。
主语或事项与履行记录
-/
def check_2d3be3925d68_17 : Rule :=
  ⟨"绿带、花坛（池）内的泥土土面", .subject, "应当低于边缘石0.1米以上"⟩
theorem rule_2d3be3925d68_17 (e : Evidence) :
    review check_2d3be3925d68_17 e = .supports ↔ e.scope check_2d3be3925d68_17.lead = .yes ∧
      e.subject check_2d3be3925d68_17.lead = .yes ∧ frameMatches check_2d3be3925d68_17 e = .yes ∧ e.excepted = .no ∧
      found check_2d3be3925d68_17 e true = true ∧ found check_2d3be3925d68_17 e false = false :=
  support_iff check_2d3be3925d68_17 e
example : tests check_2d3be3925d68_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十一条（节选）　建筑照明工程应当选用节能型产品，在保证照明质量前提下，合理选择照度标准、照明方式、控制方式并充分利用自然光，降低照明电耗。
主语或事项与履行记录
-/
def check_16d9b2888cc0_21 : Rule :=
  ⟨"建筑照明工程", .subject, "应当选用节能型产品，在保证照明质量前提下，合理选择照度标准、照明方式、控制方式并充分利用自然光，降低照明电耗"⟩
theorem rule_16d9b2888cc0_21 (e : Evidence) :
    review check_16d9b2888cc0_21 e = .supports ↔ e.scope check_16d9b2888cc0_21.lead = .yes ∧
      e.subject check_16d9b2888cc0_21.lead = .yes ∧ frameMatches check_16d9b2888cc0_21 e = .yes ∧ e.excepted = .no ∧
      found check_16d9b2888cc0_21 e true = true ∧ found check_16d9b2888cc0_21 e false = false :=
  support_iff check_16d9b2888cc0_21 e
example : tests check_16d9b2888cc0_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十五条（节选）　编制勘察、设计文件应当准确、真实。
主语或事项与履行记录
-/
def check_5bd4a108cdc1_25 : Rule :=
  ⟨"编制勘察、设计文件", .subject, "应当准确、真实"⟩
theorem rule_5bd4a108cdc1_25 (e : Evidence) :
    review check_5bd4a108cdc1_25 e = .supports ↔ e.scope check_5bd4a108cdc1_25.lead = .yes ∧
      e.subject check_5bd4a108cdc1_25.lead = .yes ∧ frameMatches check_5bd4a108cdc1_25 e = .yes ∧ e.excepted = .no ∧
      found check_5bd4a108cdc1_25 e true = true ∧ found check_5bd4a108cdc1_25 e false = false :=
  support_iff check_5bd4a108cdc1_25 e
example : tests check_5bd4a108cdc1_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十三条（节选）　超限高层建筑工程抗震设防的设计，应当经市住房城乡建设主管部门组织专家委员会评审。
主语或事项与履行记录
-/
def check_5bd4a108cdc1_33 : Rule :=
  ⟨"超限高层建筑工程抗震设防的设计，", .subject, "应当经市住房城乡建设主管部门组织专家委员会评审"⟩
theorem rule_5bd4a108cdc1_33 (e : Evidence) :
    review check_5bd4a108cdc1_33 e = .supports ↔ e.scope check_5bd4a108cdc1_33.lead = .yes ∧
      e.subject check_5bd4a108cdc1_33.lead = .yes ∧ frameMatches check_5bd4a108cdc1_33 e = .yes ∧ e.excepted = .no ∧
      found check_5bd4a108cdc1_33 e true = true ∧ found check_5bd4a108cdc1_33 e false = false :=
  support_iff check_5bd4a108cdc1_33 e
example : tests check_5bd4a108cdc1_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十九条（节选）　市外的建设工程勘察、设计单位来本市从事建设工程勘察、设计活动，应当到市住房城乡建设主管部门备案。
主语或事项与履行记录
-/
def check_5bd4a108cdc1_39 : Rule :=
  ⟨"市外的建设工程勘察、设计单位来本市从事建设工程勘察、设计活动，", .subject, "应当到市住房城乡建设主管部门备案"⟩
theorem rule_5bd4a108cdc1_39 (e : Evidence) :
    review check_5bd4a108cdc1_39 e = .supports ↔ e.scope check_5bd4a108cdc1_39.lead = .yes ∧
      e.subject check_5bd4a108cdc1_39.lead = .yes ∧ frameMatches check_5bd4a108cdc1_39 e = .yes ∧ e.excepted = .no ∧
      found check_5bd4a108cdc1_39 e true = true ∧ found check_5bd4a108cdc1_39 e false = false :=
  support_iff check_5bd4a108cdc1_39 e
example : tests check_5bd4a108cdc1_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十一条（节选）　市、区县（自治县）人民政府应当建立与开发区高质量发展要求相适应，有利于鼓励改革创新的激励和容错纠错机制。
主语或事项与履行记录
-/
def check_319d75fe0530_51 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当建立与开发区高质量发展要求相适应，有利于鼓励改革创新的激励和容错纠错机制"⟩
theorem rule_319d75fe0530_51 (e : Evidence) :
    review check_319d75fe0530_51 e = .supports ↔ e.scope check_319d75fe0530_51.lead = .yes ∧
      e.subject check_319d75fe0530_51.lead = .yes ∧ frameMatches check_319d75fe0530_51 e = .yes ∧ e.excepted = .no ∧
      found check_319d75fe0530_51 e true = true ∧ found check_319d75fe0530_51 e false = false :=
  support_iff check_319d75fe0530_51 e
example : tests check_319d75fe0530_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第五条（节选）　户外广告内容应当真实、合法、健康，符合社会主义精神文明建设的要求。
主语或事项与履行记录
-/
def check_48c03fe9e630_5 : Rule :=
  ⟨"户外广告内容", .subject, "应当真实、合法、健康，符合社会主义精神文明建设的要求"⟩
theorem rule_48c03fe9e630_5 (e : Evidence) :
    review check_48c03fe9e630_5 e = .supports ↔ e.scope check_48c03fe9e630_5.lead = .yes ∧
      e.subject check_48c03fe9e630_5.lead = .yes ∧ frameMatches check_48c03fe9e630_5 e = .yes ∧ e.excepted = .no ∧
      found check_48c03fe9e630_5 e true = true ∧ found check_48c03fe9e630_5 e false = false :=
  support_iff check_48c03fe9e630_5 e
example : tests check_48c03fe9e630_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第九条（节选）　进入技术市场的技术或技术信息必须真实、可靠。
主语或事项与履行记录
-/
def check_a3e27370ee86_9 : Rule :=
  ⟨"进入技术市场的技术或技术信息", .subject, "必须真实、可靠"⟩
theorem rule_a3e27370ee86_9 (e : Evidence) :
    review check_a3e27370ee86_9 e = .supports ↔ e.scope check_a3e27370ee86_9.lead = .yes ∧
      e.subject check_a3e27370ee86_9.lead = .yes ∧ frameMatches check_a3e27370ee86_9 e = .yes ∧ e.excepted = .no ∧
      found check_a3e27370ee86_9 e true = true ∧ found check_a3e27370ee86_9 e false = false :=
  support_iff check_a3e27370ee86_9 e
example : tests check_a3e27370ee86_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十一条（节选）　技术贸易涉及国家安全、社会公共利益、国家重大经济利益，应当遵守有关法律、法规的规定。
主语或事项与履行记录
-/
def check_a3e27370ee86_11 : Rule :=
  ⟨"技术贸易涉及国家安全、社会公共利益、国家重大经济利益，", .subject, "应当遵守有关法律、法规的规定"⟩
theorem rule_a3e27370ee86_11 (e : Evidence) :
    review check_a3e27370ee86_11 e = .supports ↔ e.scope check_a3e27370ee86_11.lead = .yes ∧
      e.subject check_a3e27370ee86_11.lead = .yes ∧ frameMatches check_a3e27370ee86_11 e = .yes ∧ e.excepted = .no ∧
      found check_a3e27370ee86_11 e true = true ∧ found check_a3e27370ee86_11 e false = false :=
  support_iff check_a3e27370ee86_11 e
example : tests check_a3e27370ee86_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十五条（节选）　评标委员会对不同意见的处理情况，应当记入评标报告。
主语或事项与履行记录
-/
def check_52e643524797_45 : Rule :=
  ⟨"评标委员会对不同意见的处理情况，", .subject, "应当记入评标报告"⟩
theorem rule_52e643524797_45 (e : Evidence) :
    review check_52e643524797_45 e = .supports ↔ e.scope check_52e643524797_45.lead = .yes ∧
      e.subject check_52e643524797_45.lead = .yes ∧ frameMatches check_52e643524797_45 e = .yes ∧ e.excepted = .no ∧
      found check_52e643524797_45 e true = true ∧ found check_52e643524797_45 e false = false :=
  support_iff check_52e643524797_45 e
example : tests check_52e643524797_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十一条（节选）　市级有关部门、区县（自治县）人民政府制定的与招标投标有关的行政规范性文件，应当同步抄送市发展改革部门。
主语或事项与履行记录
-/
def check_52e643524797_61 : Rule :=
  ⟨"市级有关部门、区县（自治县）人民政府制定的与招标投标有关的行政规范性文件，", .subject, "应当同步抄送市发展改革部门"⟩
theorem rule_52e643524797_61 (e : Evidence) :
    review check_52e643524797_61 e = .supports ↔ e.scope check_52e643524797_61.lead = .yes ∧
      e.subject check_52e643524797_61.lead = .yes ∧ frameMatches check_52e643524797_61 e = .yes ∧ e.excepted = .no ∧
      found check_52e643524797_61 e true = true ∧ found check_52e643524797_61 e false = false :=
  support_iff check_52e643524797_61 e
example : tests check_52e643524797_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十三条（节选）　督学实施教育督导，应当出示由市教育督导机构统一制作的督学证件。
主语或事项与履行记录
-/
def check_c2f43f6bf354_13 : Rule :=
  ⟨"督学实施教育督导，", .subject, "应当出示由市教育督导机构统一制作的督学证件"⟩
theorem rule_c2f43f6bf354_13 (e : Evidence) :
    review check_c2f43f6bf354_13 e = .supports ↔ e.scope check_c2f43f6bf354_13.lead = .yes ∧
      e.subject check_c2f43f6bf354_13.lead = .yes ∧ frameMatches check_c2f43f6bf354_13 e = .yes ∧ e.excepted = .no ∧
      found check_c2f43f6bf354_13 e true = true ∧ found check_c2f43f6bf354_13 e false = false :=
  support_iff check_c2f43f6bf354_13 e
example : tests check_c2f43f6bf354_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十七条（节选）　在民族乡和少数民族人口较多的乡（镇）、村开发资源、兴办企业，应当照顾所在乡（镇）、村的利益，互惠互利，实现可持续发展。
主语或事项与履行记录
-/
def check_e64bb3ae9cd4_17 : Rule :=
  ⟨"在民族乡和少数民族人口较多的乡（镇）、村开发资源、兴办企业，", .subject, "应当照顾所在乡（镇）、村的利益，互惠互利，实现可持续发展"⟩
theorem rule_e64bb3ae9cd4_17 (e : Evidence) :
    review check_e64bb3ae9cd4_17 e = .supports ↔ e.scope check_e64bb3ae9cd4_17.lead = .yes ∧
      e.subject check_e64bb3ae9cd4_17.lead = .yes ∧ frameMatches check_e64bb3ae9cd4_17 e = .yes ∧ e.excepted = .no ∧
      found check_e64bb3ae9cd4_17 e true = true ∧ found check_e64bb3ae9cd4_17 e false = false :=
  support_iff check_e64bb3ae9cd4_17 e
example : tests check_e64bb3ae9cd4_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十九条（节选）　市和区县（自治县）教育行政主管部门在安排教育资金时，应当从优扶持少数民族教育，帮助民族学校加强教师队伍建设，改善办学条件，提高教学质量。
办理场合与履行记录
-/
def check_e64bb3ae9cd4_19 : Rule :=
  ⟨"市和区县（自治县）教育行政主管部门在安排教育资金时，", .event, "应当从优扶持少数民族教育，帮助民族学校加强教师队伍建设，改善办学条件，提高教学质量"⟩
theorem rule_e64bb3ae9cd4_19 (e : Evidence) :
    review check_e64bb3ae9cd4_19 e = .supports ↔ e.scope check_e64bb3ae9cd4_19.lead = .yes ∧
      e.subject check_e64bb3ae9cd4_19.lead = .yes ∧ frameMatches check_e64bb3ae9cd4_19 e = .yes ∧ e.excepted = .no ∧
      found check_e64bb3ae9cd4_19 e true = true ∧ found check_e64bb3ae9cd4_19 e false = false :=
  support_iff check_e64bb3ae9cd4_19 e
example : tests check_e64bb3ae9cd4_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十六条（节选）　市、区县（自治县）人民政府及有关部门应当提升政务服务效能，推动政务服务数字化建设，迭代升级一体化政务服务平台，整合政务数字化应用，加强政务数据共享，推进电子证照互信互认，实现政务服务事项一网通办、全市通办、跨省通办。
主语或事项与履行记录
-/
def check_99ba332f51f2_46 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门", .subject, "应当提升政务服务效能，推动政务服务数字化建设，迭代升级一体化政务服务平台，整合政务数字化应用，加强政务数据共享，推进电子证照互信互认，实现政务服务事项一网通办、全市通办、跨省通办"⟩
theorem rule_99ba332f51f2_46 (e : Evidence) :
    review check_99ba332f51f2_46 e = .supports ↔ e.scope check_99ba332f51f2_46.lead = .yes ∧
      e.subject check_99ba332f51f2_46.lead = .yes ∧ frameMatches check_99ba332f51f2_46 e = .yes ∧ e.excepted = .no ∧
      found check_99ba332f51f2_46 e true = true ∧ found check_99ba332f51f2_46 e false = false :=
  support_iff check_99ba332f51f2_46 e
example : tests check_99ba332f51f2_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十条（节选）　公民应当自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
主语或事项与履行记录
-/
def check_5d1e7e210deb_10 : Rule :=
  ⟨"公民", .subject, "应当自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_5d1e7e210deb_10 (e : Evidence) :
    review check_5d1e7e210deb_10 e = .supports ↔ e.scope check_5d1e7e210deb_10.lead = .yes ∧
      e.subject check_5d1e7e210deb_10.lead = .yes ∧ frameMatches check_5d1e7e210deb_10 e = .yes ∧ e.excepted = .no ∧
      found check_5d1e7e210deb_10 e true = true ∧ found check_5d1e7e210deb_10 e false = false :=
  support_iff check_5d1e7e210deb_10 e
set_option maxRecDepth 4096 in
example : tests check_5d1e7e210deb_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第五十三条（节选）　辖有村的街道办事处，在村镇规划、建设和管理中履行本条例规定的应当由乡（镇）人民政府履行的职责。
主语或事项与履行记录
-/
def check_1130839cb8ba_53 : Rule :=
  ⟨"辖有村的街道办事处，在村镇规划、建设和管理中履行本条例规定的", .subject, "应当由乡（镇）人民政府履行的职责"⟩
theorem rule_1130839cb8ba_53 (e : Evidence) :
    review check_1130839cb8ba_53 e = .supports ↔ e.scope check_1130839cb8ba_53.lead = .yes ∧
      e.subject check_1130839cb8ba_53.lead = .yes ∧ frameMatches check_1130839cb8ba_53 e = .yes ∧ e.excepted = .no ∧
      found check_1130839cb8ba_53 e true = true ∧ found check_1130839cb8ba_53 e false = false :=
  support_iff check_1130839cb8ba_53 e
example : tests check_1130839cb8ba_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十一条（节选）　森林、林木、林地经营单位和个人，林区的村民委员会（村民小组）、居民委员会、企业、事业单位及其他组织，应当按照区县（自治县）人民政府森林防火指挥机构或者乡（镇）人民政府、街道办事处的要求，建立森林防火责任制，划定森林防火责任区，明确森林防火负责人。
主语或事项与履行记录
-/
def check_d4537728a74d_11 : Rule :=
  ⟨"森林、林木、林地经营单位和个人，林区的村民委员会（村民小组）、居民委员会、企业、事业单位及其他组织，", .subject, "应当按照区县（自治县）人民政府森林防火指挥机构或者乡（镇）人民政府、街道办事处的要求，建立森林防火责任制，划定森林防火责任区，明确森林防火负责人"⟩
theorem rule_d4537728a74d_11 (e : Evidence) :
    review check_d4537728a74d_11 e = .supports ↔ e.scope check_d4537728a74d_11.lead = .yes ∧
      e.subject check_d4537728a74d_11.lead = .yes ∧ frameMatches check_d4537728a74d_11 e = .yes ∧ e.excepted = .no ∧
      found check_d4537728a74d_11 e true = true ∧ found check_d4537728a74d_11 e false = false :=
  support_iff check_d4537728a74d_11 e
example : tests check_d4537728a74d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当增加残疾人文化体育事业经费，拓展残疾人文化体育活动场所，组织开展残疾人文化体育活动，不断满足残疾人精神文化需求。
主语或事项与履行记录
-/
def check_f2bf49c1e2d0_26 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当增加残疾人文化体育事业经费，拓展残疾人文化体育活动场所，组织开展残疾人文化体育活动，不断满足残疾人精神文化需求"⟩
theorem rule_f2bf49c1e2d0_26 (e : Evidence) :
    review check_f2bf49c1e2d0_26 e = .supports ↔ e.scope check_f2bf49c1e2d0_26.lead = .yes ∧
      e.subject check_f2bf49c1e2d0_26.lead = .yes ∧ frameMatches check_f2bf49c1e2d0_26 e = .yes ∧ e.excepted = .no ∧
      found check_f2bf49c1e2d0_26 e true = true ∧ found check_f2bf49c1e2d0_26 e false = false :=
  support_iff check_f2bf49c1e2d0_26 e
example : tests check_f2bf49c1e2d0_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十条（节选）　对淤积严重的河道，区县（自治县）水行政主管部门和交通等行政部门应当按照职责分工及时组织清淤疏浚，因地制宜采取有利于防洪安全、航运安全的措施。
主语或事项与履行记录
-/
def check_d67616795869_20 : Rule :=
  ⟨"对淤积严重的河道，区县（自治县）水行政主管部门和交通等行政部门", .subject, "应当按照职责分工及时组织清淤疏浚，因地制宜采取有利于防洪安全、航运安全的措施"⟩
theorem rule_d67616795869_20 (e : Evidence) :
    review check_d67616795869_20 e = .supports ↔ e.scope check_d67616795869_20.lead = .yes ∧
      e.subject check_d67616795869_20.lead = .yes ∧ frameMatches check_d67616795869_20 e = .yes ∧ e.excepted = .no ∧
      found check_d67616795869_20 e true = true ∧ found check_d67616795869_20 e false = false :=
  support_iff check_d67616795869_20 e
example : tests check_d67616795869_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十五条（节选）　经营者提供商品或者服务，应当按照国家有关规定或者商业惯例向消费者出具购货凭证或者服务单据。
主语或事项与履行记录
-/
def check_04601ef9c3f2_15 : Rule :=
  ⟨"经营者提供商品或者服务，", .subject, "应当按照国家有关规定或者商业惯例向消费者出具购货凭证或者服务单据"⟩
theorem rule_04601ef9c3f2_15 (e : Evidence) :
    review check_04601ef9c3f2_15 e = .supports ↔ e.scope check_04601ef9c3f2_15.lead = .yes ∧
      e.subject check_04601ef9c3f2_15.lead = .yes ∧ frameMatches check_04601ef9c3f2_15 e = .yes ∧ e.excepted = .no ∧
      found check_04601ef9c3f2_15 e true = true ∧ found check_04601ef9c3f2_15 e false = false :=
  support_iff check_04601ef9c3f2_15 e
example : tests check_04601ef9c3f2_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十条（节选）　提出机关在办理案件中，需要对涉案财物或者标的进行价格认定的，经提出机关提出，价格认定机构应当进行价格认定。
前件与履行记录
-/
def check_8bf2674a0b5d_10 : Rule :=
  ⟨"提出机关在办理案件中，需要对涉案财物或者标的进行价格认定的，经提出机关提出，价格认定机构", .condition, "应当进行价格认定"⟩
theorem rule_8bf2674a0b5d_10 (e : Evidence) :
    review check_8bf2674a0b5d_10 e = .supports ↔ e.scope check_8bf2674a0b5d_10.lead = .yes ∧
      e.subject check_8bf2674a0b5d_10.lead = .yes ∧ frameMatches check_8bf2674a0b5d_10 e = .yes ∧ e.excepted = .no ∧
      found check_8bf2674a0b5d_10 e true = true ∧ found check_8bf2674a0b5d_10 e false = false :=
  support_iff check_8bf2674a0b5d_10 e
example : tests check_8bf2674a0b5d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十三条（节选）　业主大会会议作出决定，应当符合法律规定的参会业主人数比例和参会业主所持投票权数比例。
主语或事项与履行记录
-/
def check_53b44a05d5c7_23 : Rule :=
  ⟨"业主大会会议作出决定，", .subject, "应当符合法律规定的参会业主人数比例和参会业主所持投票权数比例"⟩
theorem rule_53b44a05d5c7_23 (e : Evidence) :
    review check_53b44a05d5c7_23 e = .supports ↔ e.scope check_53b44a05d5c7_23.lead = .yes ∧
      e.subject check_53b44a05d5c7_23.lead = .yes ∧ frameMatches check_53b44a05d5c7_23 e = .yes ∧ e.excepted = .no ∧
      found check_53b44a05d5c7_23 e true = true ∧ found check_53b44a05d5c7_23 e false = false :=
  support_iff check_53b44a05d5c7_23 e
example : tests check_53b44a05d5c7_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当根据不同区域功能、经济社会发展和生态保护需要，划分生态环境功能区划并执行相应的生态环境质量标准、污染物排放标准和管控规定。
主语或事项与履行记录
-/
def check_35b3ceb95a12_13 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应当根据不同区域功能、经济社会发展和生态保护需要，划分生态环境功能区划并执行相应的生态环境质量标准、污染物排放标准和管控规定"⟩
theorem rule_35b3ceb95a12_13 (e : Evidence) :
    review check_35b3ceb95a12_13 e = .supports ↔ e.scope check_35b3ceb95a12_13.lead = .yes ∧
      e.subject check_35b3ceb95a12_13.lead = .yes ∧ frameMatches check_35b3ceb95a12_13 e = .yes ∧ e.excepted = .no ∧
      found check_35b3ceb95a12_13 e true = true ∧ found check_35b3ceb95a12_13 e false = false :=
  support_iff check_35b3ceb95a12_13 e
example : tests check_35b3ceb95a12_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十九条（节选）　本市群众性精神文明创建活动、卫生创建活动、绿色生活创建行动，以及生态文明先行示范区、生态文明建设示范区、园林城市、全域旅游示范区等创建活动中，应当将生活垃圾分类管理相关情况纳入评选标准。
主语或事项与履行记录
-/
def check_087a2ec4ec71_49 : Rule :=
  ⟨"本市群众性精神文明创建活动、卫生创建活动、绿色生活创建行动，以及生态文明先行示范区、生态文明建设示范区、园林城市、全域旅游示范区等创建活动中，", .subject, "应当将生活垃圾分类管理相关情况纳入评选标准"⟩
theorem rule_087a2ec4ec71_49 (e : Evidence) :
    review check_087a2ec4ec71_49 e = .supports ↔ e.scope check_087a2ec4ec71_49.lead = .yes ∧
      e.subject check_087a2ec4ec71_49.lead = .yes ∧ frameMatches check_087a2ec4ec71_49 e = .yes ∧ e.excepted = .no ∧
      found check_087a2ec4ec71_49 e true = true ∧ found check_087a2ec4ec71_49 e false = false :=
  support_iff check_087a2ec4ec71_49 e
example : tests check_087a2ec4ec71_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十一条（节选）　勘查、开采矿产资源时，发现具有重大科学文化价值的罕见地质现象以及文化古迹，应当加以保护并及时报告有关部门。
办理场合与履行记录
-/
def check_6a8481b08d26_51 : Rule :=
  ⟨"勘查、开采矿产资源时，发现具有重大科学文化价值的罕见地质现象以及文化古迹，", .event, "应当加以保护并及时报告有关部门"⟩
theorem rule_6a8481b08d26_51 (e : Evidence) :
    review check_6a8481b08d26_51 e = .supports ↔ e.scope check_6a8481b08d26_51.lead = .yes ∧
      e.subject check_6a8481b08d26_51.lead = .yes ∧ frameMatches check_6a8481b08d26_51 e = .yes ∧ e.excepted = .no ∧
      found check_6a8481b08d26_51 e true = true ∧ found check_6a8481b08d26_51 e false = false :=
  support_iff check_6a8481b08d26_51 e
example : tests check_6a8481b08d26_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十五条（节选）　市、区县（自治县）农业农村、林业主管部门应当运用现代信息技术，收集、整理、分析和及时发布种子研发、生产经营、市场动态、品种推广等信息，提升种子生产、经营、使用等环节的数字化服务能力，为政策制定和企业生产经营提供参考。
主语或事项与履行记录
-/
def check_a6e075c21a58_25 : Rule :=
  ⟨"市、区县（自治县）农业农村、林业主管部门", .subject, "应当运用现代信息技术，收集、整理、分析和及时发布种子研发、生产经营、市场动态、品种推广等信息，提升种子生产、经营、使用等环节的数字化服务能力，为政策制定和企业生产经营提供参考"⟩
theorem rule_a6e075c21a58_25 (e : Evidence) :
    review check_a6e075c21a58_25 e = .supports ↔ e.scope check_a6e075c21a58_25.lead = .yes ∧
      e.subject check_a6e075c21a58_25.lead = .yes ∧ frameMatches check_a6e075c21a58_25 e = .yes ∧ e.excepted = .no ∧
      found check_a6e075c21a58_25 e true = true ∧ found check_a6e075c21a58_25 e false = false :=
  support_iff check_a6e075c21a58_25 e
example : tests check_a6e075c21a58_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十五条（节选）　搜集、整理统计资料，应当以周期性普查为基础，以经常性抽样调查为主体，综合运用全面调查、重点调查等方法，并充分利用行政记录等资料。
主语或事项与履行记录
-/
def check_842985b7e795_15 : Rule :=
  ⟨"搜集、整理统计资料，", .subject, "应当以周期性普查为基础，以经常性抽样调查为主体，综合运用全面调查、重点调查等方法，并充分利用行政记录等资料"⟩
theorem rule_842985b7e795_15 (e : Evidence) :
    review check_842985b7e795_15 e = .supports ↔ e.scope check_842985b7e795_15.lead = .yes ∧
      e.subject check_842985b7e795_15.lead = .yes ∧ frameMatches check_842985b7e795_15 e = .yes ∧ e.excepted = .no ∧
      found check_842985b7e795_15 e true = true ∧ found check_842985b7e795_15 e false = false :=
  support_iff check_842985b7e795_15 e
example : tests check_842985b7e795_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十五条（节选）　各级人民政府及其各部门、有关单位考核评价地区、部门和单位的发展水平和工作实绩等所使用的各项统计资料，应当以市、区县（自治县）人民政府统计机构提供或者核准的统计资料为准。
主语或事项与履行记录
-/
def check_842985b7e795_25 : Rule :=
  ⟨"各级人民政府及其各部门、有关单位考核评价地区、部门和单位的发展水平和工作实绩等所使用的各项统计资料，", .subject, "应当以市、区县（自治县）人民政府统计机构提供或者核准的统计资料为准"⟩
theorem rule_842985b7e795_25 (e : Evidence) :
    review check_842985b7e795_25 e = .supports ↔ e.scope check_842985b7e795_25.lead = .yes ∧
      e.subject check_842985b7e795_25.lead = .yes ∧ frameMatches check_842985b7e795_25 e = .yes ∧ e.excepted = .no ∧
      found check_842985b7e795_25 e true = true ∧ found check_842985b7e795_25 e false = false :=
  support_iff check_842985b7e795_25 e
example : tests check_842985b7e795_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十二条（节选）　市、区县（自治县）人民政府统计机构中具体实施统计执法检查的人员，应当具备必要的法律知识和统计业务知识，参加执法培训，取得执法证件。
主语或事项与履行记录
-/
def check_842985b7e795_42 : Rule :=
  ⟨"市、区县（自治县）人民政府统计机构中具体实施统计执法检查的人员，", .subject, "应当具备必要的法律知识和统计业务知识，参加执法培训，取得执法证件"⟩
theorem rule_842985b7e795_42 (e : Evidence) :
    review check_842985b7e795_42 e = .supports ↔ e.scope check_842985b7e795_42.lead = .yes ∧
      e.subject check_842985b7e795_42.lead = .yes ∧ frameMatches check_842985b7e795_42 e = .yes ∧ e.excepted = .no ∧
      found check_842985b7e795_42 e true = true ∧ found check_842985b7e795_42 e false = false :=
  support_iff check_842985b7e795_42 e
example : tests check_842985b7e795_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第十六条（节选）　市、区县（自治县）人民政府统计部门应当会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系，改进和规范能源统计方法，确保能源统计数据真实、完整。
主语或事项与履行记录
-/
def check_e23e4cd68bef_16 : Rule :=
  ⟨"市、区县（自治县）人民政府统计部门", .subject, "应当会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系，改进和规范能源统计方法，确保能源统计数据真实、完整"⟩
theorem rule_e23e4cd68bef_16 (e : Evidence) :
    review check_e23e4cd68bef_16 e = .supports ↔ e.scope check_e23e4cd68bef_16.lead = .yes ∧
      e.subject check_e23e4cd68bef_16.lead = .yes ∧ frameMatches check_e23e4cd68bef_16 e = .yes ∧ e.excepted = .no ∧
      found check_e23e4cd68bef_16 e true = true ∧ found check_e23e4cd68bef_16 e false = false :=
  support_iff check_e23e4cd68bef_16 e
example : tests check_e23e4cd68bef_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十八条（节选）　凡生产供应的蚕种，应当在包装上注明生产单位、品种、批次、卵量、生产年季等，并贴附《蚕种质量合格证》。
主语或事项与履行记录
-/
def check_bc4b0a915e8e_28 : Rule :=
  ⟨"凡生产供应的蚕种，", .subject, "应当在包装上注明生产单位、品种、批次、卵量、生产年季等，并贴附《蚕种质量合格证》"⟩
theorem rule_bc4b0a915e8e_28 (e : Evidence) :
    review check_bc4b0a915e8e_28 e = .supports ↔ e.scope check_bc4b0a915e8e_28.lead = .yes ∧
      e.subject check_bc4b0a915e8e_28.lead = .yes ∧ frameMatches check_bc4b0a915e8e_28 e = .yes ∧ e.excepted = .no ∧
      found check_bc4b0a915e8e_28 e true = true ∧ found check_bc4b0a915e8e_28 e false = false :=
  support_iff check_bc4b0a915e8e_28 e
example : tests check_bc4b0a915e8e_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十六条（节选）　见义勇为基金应当严格管理，专款专用，接受民政、财政、审计部门，捐赠人以及社会公众的监督，每年向社会公布收入、支出情况。
主语或事项与履行记录
-/
def check_96d0ed89e8f3_26 : Rule :=
  ⟨"见义勇为基金", .subject, "应当严格管理，专款专用，接受民政、财政、审计部门，捐赠人以及社会公众的监督，每年向社会公布收入、支出情况"⟩
theorem rule_96d0ed89e8f3_26 (e : Evidence) :
    review check_96d0ed89e8f3_26 e = .supports ↔ e.scope check_96d0ed89e8f3_26.lead = .yes ∧
      e.subject check_96d0ed89e8f3_26.lead = .yes ∧ frameMatches check_96d0ed89e8f3_26 e = .yes ∧ e.excepted = .no ∧
      found check_96d0ed89e8f3_26 e true = true ∧ found check_96d0ed89e8f3_26 e false = false :=
  support_iff check_96d0ed89e8f3_26 e
example : tests check_96d0ed89e8f3_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二十四条（节选）　规范性文件一般应当经制定机关负责人主持的有关会议集体讨论决定。
主语或事项与履行记录
-/
def check_4b078fa4f571_24 : Rule :=
  ⟨"规范性文件一般", .subject, "应当经制定机关负责人主持的有关会议集体讨论决定"⟩
theorem rule_4b078fa4f571_24 (e : Evidence) :
    review check_4b078fa4f571_24 e = .supports ↔ e.scope check_4b078fa4f571_24.lead = .yes ∧
      e.subject check_4b078fa4f571_24.lead = .yes ∧ frameMatches check_4b078fa4f571_24 e = .yes ∧ e.excepted = .no ∧
      found check_4b078fa4f571_24 e true = true ∧ found check_4b078fa4f571_24 e false = false :=
  support_iff check_4b078fa4f571_24 e
example : tests check_4b078fa4f571_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十七条（节选）　按规定登记的非机动车应当具备转向、制动等装置，并符合国家有关非机动车安全技术标准或者规范。
主语或事项与履行记录
-/
def check_01e10a361e8c_17 : Rule :=
  ⟨"按规定登记的非机动车", .subject, "应当具备转向、制动等装置，并符合国家有关非机动车安全技术标准或者规范"⟩
theorem rule_01e10a361e8c_17 (e : Evidence) :
    review check_01e10a361e8c_17 e = .supports ↔ e.scope check_01e10a361e8c_17.lead = .yes ∧
      e.subject check_01e10a361e8c_17.lead = .yes ∧ frameMatches check_01e10a361e8c_17 e = .yes ∧ e.excepted = .no ∧
      found check_01e10a361e8c_17 e true = true ∧ found check_01e10a361e8c_17 e false = false :=
  support_iff check_01e10a361e8c_17 e
example : tests check_01e10a361e8c_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十一条（节选）　货运经营者承运国家规定限运、凭证运输的货物，应当随车携带准运证明或者批准手续。
主语或事项与履行记录
-/
def check_054a00526d21_31 : Rule :=
  ⟨"货运经营者承运国家规定限运、凭证运输的货物，", .subject, "应当随车携带准运证明或者批准手续"⟩
theorem rule_054a00526d21_31 (e : Evidence) :
    review check_054a00526d21_31 e = .supports ↔ e.scope check_054a00526d21_31.lead = .yes ∧
      e.subject check_054a00526d21_31.lead = .yes ∧ frameMatches check_054a00526d21_31 e = .yes ∧ e.excepted = .no ∧
      found check_054a00526d21_31 e true = true ∧ found check_054a00526d21_31 e false = false :=
  support_iff check_054a00526d21_31 e
example : tests check_054a00526d21_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第四十九条（节选）　市、区县（自治县）交通主管部门应当依法作出决定或者办理备案，所属的道路运输机构依法颁发经营证件。
主语或事项与履行记录
-/
def check_054a00526d21_49 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", .subject, "应当依法作出决定或者办理备案，所属的道路运输机构依法颁发经营证件"⟩
theorem rule_054a00526d21_49 (e : Evidence) :
    review check_054a00526d21_49 e = .supports ↔ e.scope check_054a00526d21_49.lead = .yes ∧
      e.subject check_054a00526d21_49.lead = .yes ∧ frameMatches check_054a00526d21_49 e = .yes ∧ e.excepted = .no ∧
      found check_054a00526d21_49 e true = true ∧ found check_054a00526d21_49 e false = false :=
  support_iff check_054a00526d21_49 e
example : tests check_054a00526d21_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十三条（节选）　营运驾驶员应当随车携带道路运输证、驾驶员从业资格证等交通主管部门核发的有效证件。
主语或事项与履行记录
-/
def check_054a00526d21_53 : Rule :=
  ⟨"营运驾驶员", .subject, "应当随车携带道路运输证、驾驶员从业资格证等交通主管部门核发的有效证件"⟩
theorem rule_054a00526d21_53 (e : Evidence) :
    review check_054a00526d21_53 e = .supports ↔ e.scope check_054a00526d21_53.lead = .yes ∧
      e.subject check_054a00526d21_53.lead = .yes ∧ frameMatches check_054a00526d21_53 e = .yes ∧ e.excepted = .no ∧
      found check_054a00526d21_53 e true = true ∧ found check_054a00526d21_53 e false = false :=
  support_iff check_054a00526d21_53 e
example : tests check_054a00526d21_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十九条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构采取以上措施，任何单位和个人应当服从统一指挥。
主语或事项与履行记录
-/
def check_fc6ab9ce9327_29 : Rule :=
  ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构采取以上措施，任何单位和个人", .subject, "应当服从统一指挥"⟩
theorem rule_fc6ab9ce9327_29 (e : Evidence) :
    review check_fc6ab9ce9327_29 e = .supports ↔ e.scope check_fc6ab9ce9327_29.lead = .yes ∧
      e.subject check_fc6ab9ce9327_29.lead = .yes ∧ frameMatches check_fc6ab9ce9327_29 e = .yes ∧ e.excepted = .no ∧
      found check_fc6ab9ce9327_29 e true = true ∧ found check_fc6ab9ce9327_29 e false = false :=
  support_iff check_fc6ab9ce9327_29 e
example : tests check_fc6ab9ce9327_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十八条（节选）　市、区县（自治县）人民代表大会会议期间，市、区县（自治县）人大财经委应当根据本级人大代表的审议意见，结合初步审查意见，提出关于总预算草案及上一年总预算执行情况的审查结果报告。
办理场合与履行记录
-/
def check_cba3fcc5f6a4_18 : Rule :=
  ⟨"市、区县（自治县）人民代表大会会议期间，市、区县（自治县）人大财经委", .event, "应当根据本级人大代表的审议意见，结合初步审查意见，提出关于总预算草案及上一年总预算执行情况的审查结果报告"⟩
theorem rule_cba3fcc5f6a4_18 (e : Evidence) :
    review check_cba3fcc5f6a4_18 e = .supports ↔ e.scope check_cba3fcc5f6a4_18.lead = .yes ∧
      e.subject check_cba3fcc5f6a4_18.lead = .yes ∧ frameMatches check_cba3fcc5f6a4_18 e = .yes ∧ e.excepted = .no ∧
      found check_cba3fcc5f6a4_18 e true = true ∧ found check_cba3fcc5f6a4_18 e false = false :=
  support_iff check_cba3fcc5f6a4_18 e
example : tests check_cba3fcc5f6a4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十二条（节选）　在风景名胜区内修建缆车、索道等重大建设工程，其项目选址方案应当经风景名胜区管理机构审核后报市林业主管部门核准。
主语或事项与履行记录
-/
def check_582f013a7e63_32 : Rule :=
  ⟨"在风景名胜区内修建缆车、索道等重大建设工程，其项目选址方案", .subject, "应当经风景名胜区管理机构审核后报市林业主管部门核准"⟩
theorem rule_582f013a7e63_32 (e : Evidence) :
    review check_582f013a7e63_32 e = .supports ↔ e.scope check_582f013a7e63_32.lead = .yes ∧
      e.subject check_582f013a7e63_32.lead = .yes ∧ frameMatches check_582f013a7e63_32 e = .yes ∧ e.excepted = .no ∧
      found check_582f013a7e63_32 e true = true ∧ found check_582f013a7e63_32 e false = false :=
  support_iff check_582f013a7e63_32 e
example : tests check_582f013a7e63_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
