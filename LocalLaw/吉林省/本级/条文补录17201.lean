import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十条（节选）　提请任命省高级人民法院审判委员会委员、庭长、副庭长、审判员，长春铁路运输中级法院及其所辖基层法院的审判人员、长春林区中级法院和延边林区中级法院及其所辖基层法院的审判人员，省人民检察院检察委员会委员、检察员，省人民检察院铁路运输分院及其所辖基层检察院的检察人员、省人民检察院长春林区分院和延边林区分院及其所辖基层检察院的检察人员，赉宁地区人民检察院的检察人员，属晋升职务的，在提请省人大常委会任命前，应当由有关机关向社会公示。
明确要求的前件与履行记录
-/
def check_9dd387639822_30 : Rule :=
  ⟨"提请任命省高级人民法院审判委员会委员、庭长、副庭长、审判员，长春铁路运输中级法院及其所辖基层法院的审判人员、长春林区中级法院和延边林区中级法院及其所辖基层法院的审判人员，省人民检察院检察委员会委员、检察员，省人民检察院铁路运输分院及其所辖基层检察院的检察人员、省人民检察院长春林区分院和延边林区分院及其所辖基层检察院的检察人员，赉宁地区人民检察院的检察人员，属晋升职务的，在提请省人大常委会任命前，", .condition, "应当由有关机关向社会公示"⟩
theorem rule_9dd387639822_30 (e : Evidence) :
    review check_9dd387639822_30 e = .supports ↔ e.scope check_9dd387639822_30.lead = .yes ∧
      e.subject check_9dd387639822_30.lead = .yes ∧ frameMatches check_9dd387639822_30 e = .yes ∧ e.excepted = .no ∧
      found check_9dd387639822_30 e true = true ∧ found check_9dd387639822_30 e false = false :=
  support_iff check_9dd387639822_30 e
example : tests check_9dd387639822_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七条（节选）　公路规划应当根据国民经济和社会发展以及国防建设等需要编制，与国土空间规划和其他方式的交通运输发展规划相协调。
明确要求的主语或事项与履行记录
-/
def check_7a7bb120f123_7 : Rule :=
  ⟨"公路规划", .subject, "应当根据国民经济和社会发展以及国防建设等需要编制，与国土空间规划和其他方式的交通运输发展规划相协调"⟩
theorem rule_7a7bb120f123_7 (e : Evidence) :
    review check_7a7bb120f123_7 e = .supports ↔ e.scope check_7a7bb120f123_7.lead = .yes ∧
      e.subject check_7a7bb120f123_7.lead = .yes ∧ frameMatches check_7a7bb120f123_7 e = .yes ∧ e.excepted = .no ∧
      found check_7a7bb120f123_7 e true = true ∧ found check_7a7bb120f123_7 e false = false :=
  support_iff check_7a7bb120f123_7 e
example : tests check_7a7bb120f123_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十六条（节选）　中医药管理、民政、医疗保障等部门应当发挥中医药在老年人健康维护、疾病预防和康复中的作用，加强老年人中医药健康服务供给，为老年人提供中医体质辨识、诊断治疗、康复护理、养生保健、健康管理等中医药特色服务，将中医诊疗、中医治未病、中医康复融入健康养老全过程，并按规定扩大医保支付范围。
明确要求的主语或事项与履行记录
-/
def check_7b8e5a0b6768_46 : Rule :=
  ⟨"中医药管理、民政、医疗保障等部门", .subject, "应当发挥中医药在老年人健康维护、疾病预防和康复中的作用，加强老年人中医药健康服务供给，为老年人提供中医体质辨识、诊断治疗、康复护理、养生保健、健康管理等中医药特色服务，将中医诊疗、中医治未病、中医康复融入健康养老全过程，并按规定扩大医保支付范围"⟩
theorem rule_7b8e5a0b6768_46 (e : Evidence) :
    review check_7b8e5a0b6768_46 e = .supports ↔ e.scope check_7b8e5a0b6768_46.lead = .yes ∧
      e.subject check_7b8e5a0b6768_46.lead = .yes ∧ frameMatches check_7b8e5a0b6768_46 e = .yes ∧ e.excepted = .no ∧
      found check_7b8e5a0b6768_46 e true = true ∧ found check_7b8e5a0b6768_46 e false = false :=
  support_iff check_7b8e5a0b6768_46 e
set_option maxRecDepth 4096 in
example : tests check_7b8e5a0b6768_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十七条（节选）　对从事养老服务工作的执业医生、护士、康复医师等专业技术人员，应当执行与医疗卫生机构相同的执业资格、注册考核制度，其在职称评定、继续教育等方面与医疗卫生机构同类专业技术人员享受同等待遇，逐步提高薪酬和福利待遇。
明确要求的主语或事项与履行记录
-/
def check_7b8e5a0b6768_47 : Rule :=
  ⟨"对从事养老服务工作的执业医生、护士、康复医师等专业技术人员，", .subject, "应当执行与医疗卫生机构相同的执业资格、注册考核制度，其在职称评定、继续教育等方面与医疗卫生机构同类专业技术人员享受同等待遇，逐步提高薪酬和福利待遇"⟩
theorem rule_7b8e5a0b6768_47 (e : Evidence) :
    review check_7b8e5a0b6768_47 e = .supports ↔ e.scope check_7b8e5a0b6768_47.lead = .yes ∧
      e.subject check_7b8e5a0b6768_47.lead = .yes ∧ frameMatches check_7b8e5a0b6768_47 e = .yes ∧ e.excepted = .no ∧
      found check_7b8e5a0b6768_47 e true = true ∧ found check_7b8e5a0b6768_47 e false = false :=
  support_iff check_7b8e5a0b6768_47 e
example : tests check_7b8e5a0b6768_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二十条（节选）　县级以上人民政府按照易地搬迁规划，对有搬迁意愿的扶贫开发对象实行易地搬迁时，应当根据当地资源条件和生产生活习惯，与新型城镇化、生态移民、避灾移民以及发展非农产业结合，因地制宜采取安置方式，帮助贫困人口改善生存和发展条件。
明确要求的办理场合与履行记录
-/
def check_60469e0e59da_20 : Rule :=
  ⟨"县级以上人民政府按照易地搬迁规划，对有搬迁意愿的扶贫开发对象实行易地搬迁时，", .event, "应当根据当地资源条件和生产生活习惯，与新型城镇化、生态移民、避灾移民以及发展非农产业结合，因地制宜采取安置方式，帮助贫困人口改善生存和发展条件"⟩
theorem rule_60469e0e59da_20 (e : Evidence) :
    review check_60469e0e59da_20 e = .supports ↔ e.scope check_60469e0e59da_20.lead = .yes ∧
      e.subject check_60469e0e59da_20.lead = .yes ∧ frameMatches check_60469e0e59da_20 e = .yes ∧ e.excepted = .no ∧
      found check_60469e0e59da_20 e true = true ∧ found check_60469e0e59da_20 e false = false :=
  support_iff check_60469e0e59da_20 e
example : tests check_60469e0e59da_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十一条（节选）　地方金融监督管理部门、参与监督检查活动的第三方机构及其工作人员对于在监督管理、风险处置工作中知悉的国家秘密、商业秘密、个人信息和个人隐私，应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_3654ed5b08b4_31 : Rule :=
  ⟨"地方金融监督管理部门、参与监督检查活动的第三方机构及其工作人员对于在监督管理、风险处置工作中知悉的国家秘密、商业秘密、个人信息和个人隐私，", .subject, "应当予以保密"⟩
theorem rule_3654ed5b08b4_31 (e : Evidence) :
    review check_3654ed5b08b4_31 e = .supports ↔ e.scope check_3654ed5b08b4_31.lead = .yes ∧
      e.subject check_3654ed5b08b4_31.lead = .yes ∧ frameMatches check_3654ed5b08b4_31 e = .yes ∧ e.excepted = .no ∧
      found check_3654ed5b08b4_31 e true = true ∧ found check_3654ed5b08b4_31 e false = false :=
  support_iff check_3654ed5b08b4_31 e
example : tests check_3654ed5b08b4_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第七条（节选）　地方铁路规划应当结合当地资源开发、城市发展、国防建设、环境保护和产业发展需要编制。
明确要求的主语或事项与履行记录
-/
def check_3e23d8a78fae_7 : Rule :=
  ⟨"地方铁路规划", .subject, "应当结合当地资源开发、城市发展、国防建设、环境保护和产业发展需要编制"⟩
theorem rule_3e23d8a78fae_7 (e : Evidence) :
    review check_3e23d8a78fae_7 e = .supports ↔ e.scope check_3e23d8a78fae_7.lead = .yes ∧
      e.subject check_3e23d8a78fae_7.lead = .yes ∧ frameMatches check_3e23d8a78fae_7 e = .yes ∧ e.excepted = .no ∧
      found check_3e23d8a78fae_7 e true = true ∧ found check_3e23d8a78fae_7 e false = false :=
  support_iff check_3e23d8a78fae_7 e
example : tests check_3e23d8a78fae_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十六条（节选）　矿山企业和个体采矿者必须对作业场所中的有毒有害物质和井下空气含氧量进行检测，保证符合安全要求。
明确要求的主语或事项与履行记录
-/
def check_6661b50fcd3a_26 : Rule :=
  ⟨"矿山企业和个体采矿者", .subject, "必须对作业场所中的有毒有害物质和井下空气含氧量进行检测，保证符合安全要求"⟩
theorem rule_6661b50fcd3a_26 (e : Evidence) :
    review check_6661b50fcd3a_26 e = .supports ↔ e.scope check_6661b50fcd3a_26.lead = .yes ∧
      e.subject check_6661b50fcd3a_26.lead = .yes ∧ frameMatches check_6661b50fcd3a_26 e = .yes ∧ e.excepted = .no ∧
      found check_6661b50fcd3a_26 e true = true ∧ found check_6661b50fcd3a_26 e false = false :=
  support_iff check_6661b50fcd3a_26 e
example : tests check_6661b50fcd3a_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十三条（节选）　本省行政区域内饲养的家畜家禽应当实行舍饲圈养或者定点放养。
明确要求的主语或事项与履行记录
-/
def check_788e56ce49a4_23 : Rule :=
  ⟨"本省行政区域内饲养的家畜家禽", .subject, "应当实行舍饲圈养或者定点放养"⟩
theorem rule_788e56ce49a4_23 (e : Evidence) :
    review check_788e56ce49a4_23 e = .supports ↔ e.scope check_788e56ce49a4_23.lead = .yes ∧
      e.subject check_788e56ce49a4_23.lead = .yes ∧ frameMatches check_788e56ce49a4_23 e = .yes ∧ e.excepted = .no ∧
      found check_788e56ce49a4_23 e true = true ∧ found check_788e56ce49a4_23 e false = false :=
  support_iff check_788e56ce49a4_23 e
example : tests check_788e56ce49a4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十五条（节选）　在保护区水域内运输有毒有害的油类、化肥农药、化工原料及制品等物资的船舶，应当设有防渗、防漏、防溢设施，防止有毒有害物质渗漏、外溢入水造成水体污染。
明确要求的主语或事项与履行记录
-/
def check_bed2be018281_15 : Rule :=
  ⟨"在保护区水域内运输有毒有害的油类、化肥农药、化工原料及制品等物资的船舶，", .subject, "应当设有防渗、防漏、防溢设施，防止有毒有害物质渗漏、外溢入水造成水体污染"⟩
theorem rule_bed2be018281_15 (e : Evidence) :
    review check_bed2be018281_15 e = .supports ↔ e.scope check_bed2be018281_15.lead = .yes ∧
      e.subject check_bed2be018281_15.lead = .yes ∧ frameMatches check_bed2be018281_15 e = .yes ∧ e.excepted = .no ∧
      found check_bed2be018281_15 e true = true ∧ found check_bed2be018281_15 e false = false :=
  support_iff check_bed2be018281_15 e
example : tests check_bed2be018281_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二条（节选）　促进民营经济发展工作应当运用好“义乌发展经验”，立足自身资源禀赋，尊重基层和群众首创精神，坚持改革创新、真抓实干、久久为功，因地制宜推进民营经济高质量发展。
明确要求的主语或事项与履行记录
-/
def check_18a634f3a76b_2 : Rule :=
  ⟨"促进民营经济发展工作", .subject, "应当运用好“义乌发展经验”，立足自身资源禀赋，尊重基层和群众首创精神，坚持改革创新、真抓实干、久久为功，因地制宜推进民营经济高质量发展"⟩
theorem rule_18a634f3a76b_2 (e : Evidence) :
    review check_18a634f3a76b_2 e = .supports ↔ e.scope check_18a634f3a76b_2.lead = .yes ∧
      e.subject check_18a634f3a76b_2.lead = .yes ∧ frameMatches check_18a634f3a76b_2 e = .yes ∧ e.excepted = .no ∧
      found check_18a634f3a76b_2 e true = true ∧ found check_18a634f3a76b_2 e false = false :=
  support_iff check_18a634f3a76b_2 e
example : tests check_18a634f3a76b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十四条（节选）　各级气象主管机构所属的气象台站应当不断利用新技术、新方法提高公众气象预报和灾害性、关键性、转折性天气警报的准确性、及时性和服务水平。
明确要求的主语或事项与履行记录
-/
def check_9f629c603d43_14 : Rule :=
  ⟨"各级气象主管机构所属的气象台站", .subject, "应当不断利用新技术、新方法提高公众气象预报和灾害性、关键性、转折性天气警报的准确性、及时性和服务水平"⟩
theorem rule_9f629c603d43_14 (e : Evidence) :
    review check_9f629c603d43_14 e = .supports ↔ e.scope check_9f629c603d43_14.lead = .yes ∧
      e.subject check_9f629c603d43_14.lead = .yes ∧ frameMatches check_9f629c603d43_14 e = .yes ∧ e.excepted = .no ∧
      found check_9f629c603d43_14 e true = true ∧ found check_9f629c603d43_14 e false = false :=
  support_iff check_9f629c603d43_14 e
example : tests check_9f629c603d43_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十七条（节选）　广播、电视、报刊、公众信息网等媒体向社会传播气象预报和灾害性天气警报，应当使用当地气象主管机构所属的气象台站直接提供的适时气象信息，标明气象台站名称和发布时间。
明确要求的主语或事项与履行记录
-/
def check_9f629c603d43_17 : Rule :=
  ⟨"广播、电视、报刊、公众信息网等媒体向社会传播气象预报和灾害性天气警报，", .subject, "应当使用当地气象主管机构所属的气象台站直接提供的适时气象信息，标明气象台站名称和发布时间"⟩
theorem rule_9f629c603d43_17 (e : Evidence) :
    review check_9f629c603d43_17 e = .supports ↔ e.scope check_9f629c603d43_17.lead = .yes ∧
      e.subject check_9f629c603d43_17.lead = .yes ∧ frameMatches check_9f629c603d43_17 e = .yes ∧ e.excepted = .no ∧
      found check_9f629c603d43_17 e true = true ∧ found check_9f629c603d43_17 e false = false :=
  support_iff check_9f629c603d43_17 e
example : tests check_9f629c603d43_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十七条（节选）　从事易燃易爆等建设工程和场所防雷装置设计或者安装活动应当接受县级以上气象主管机构的监督和检查。
明确要求的主语或事项与履行记录
-/
def check_9f629c603d43_27 : Rule :=
  ⟨"从事易燃易爆等建设工程和场所防雷装置设计或者安装活动", .subject, "应当接受县级以上气象主管机构的监督和检查"⟩
theorem rule_9f629c603d43_27 (e : Evidence) :
    review check_9f629c603d43_27 e = .supports ↔ e.scope check_9f629c603d43_27.lead = .yes ∧
      e.subject check_9f629c603d43_27.lead = .yes ∧ frameMatches check_9f629c603d43_27 e = .yes ∧ e.excepted = .no ∧
      found check_9f629c603d43_27 e true = true ∧ found check_9f629c603d43_27 e false = false :=
  support_iff check_9f629c603d43_27 e
example : tests check_9f629c603d43_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第五十五条（节选）　负有直接责任的人员是公职人员的，还应当依法给予处分。
明确要求的前件与履行记录
-/
def check_fa80754e2ce7_55 : Rule :=
  ⟨"负有直接责任的人员是公职人员的，还", .condition, "应当依法给予处分"⟩
theorem rule_fa80754e2ce7_55 (e : Evidence) :
    review check_fa80754e2ce7_55 e = .supports ↔ e.scope check_fa80754e2ce7_55.lead = .yes ∧
      e.subject check_fa80754e2ce7_55.lead = .yes ∧ frameMatches check_fa80754e2ce7_55 e = .yes ∧ e.excepted = .no ∧
      found check_fa80754e2ce7_55 e true = true ∧ found check_fa80754e2ce7_55 e false = false :=
  support_iff check_fa80754e2ce7_55 e
example : tests check_fa80754e2ce7_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三十四条（节选）　律师会见在押犯罪嫌疑人、被告人、服刑人员、强制隔离戒毒人员应当向看守所、监狱、强制隔离戒毒所提交律师执业（工作）证、委托书或者法律援助公函、律师所在单位出具的会见证明。
明确要求的主语或事项与履行记录
-/
def check_b04da6b8ebff_34 : Rule :=
  ⟨"律师会见在押犯罪嫌疑人、被告人、服刑人员、强制隔离戒毒人员", .subject, "应当向看守所、监狱、强制隔离戒毒所提交律师执业（工作）证、委托书或者法律援助公函、律师所在单位出具的会见证明"⟩
theorem rule_b04da6b8ebff_34 (e : Evidence) :
    review check_b04da6b8ebff_34 e = .supports ↔ e.scope check_b04da6b8ebff_34.lead = .yes ∧
      e.subject check_b04da6b8ebff_34.lead = .yes ∧ frameMatches check_b04da6b8ebff_34 e = .yes ∧ e.excepted = .no ∧
      found check_b04da6b8ebff_34 e true = true ∧ found check_b04da6b8ebff_34 e false = false :=
  support_iff check_b04da6b8ebff_34 e
example : tests check_b04da6b8ebff_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十一条（节选）　公众聚集场所和生产、储存、运输、销售易燃易爆危险品的单位，应当按照国家有关规定投保火灾公众责任保险。
明确要求的主语或事项与履行记录
-/
def check_25a3e998ed82_31 : Rule :=
  ⟨"公众聚集场所和生产、储存、运输、销售易燃易爆危险品的单位，", .subject, "应当按照国家有关规定投保火灾公众责任保险"⟩
theorem rule_25a3e998ed82_31 (e : Evidence) :
    review check_25a3e998ed82_31 e = .supports ↔ e.scope check_25a3e998ed82_31.lead = .yes ∧
      e.subject check_25a3e998ed82_31.lead = .yes ∧ frameMatches check_25a3e998ed82_31 e = .yes ∧ e.excepted = .no ∧
      found check_25a3e998ed82_31 e true = true ∧ found check_25a3e998ed82_31 e false = false :=
  support_iff check_25a3e998ed82_31 e
example : tests check_25a3e998ed82_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十条（节选）　畜禽屠宰厂未能及时出厂的畜禽产品，应当采取符合国家有关规定的冷冻、冷藏或者其他保证质量安全的措施。
明确要求的主语或事项与履行记录
-/
def check_4345d502c9a6_30 : Rule :=
  ⟨"畜禽屠宰厂未能及时出厂的畜禽产品，", .subject, "应当采取符合国家有关规定的冷冻、冷藏或者其他保证质量安全的措施"⟩
theorem rule_4345d502c9a6_30 (e : Evidence) :
    review check_4345d502c9a6_30 e = .supports ↔ e.scope check_4345d502c9a6_30.lead = .yes ∧
      e.subject check_4345d502c9a6_30.lead = .yes ∧ frameMatches check_4345d502c9a6_30 e = .yes ∧ e.excepted = .no ∧
      found check_4345d502c9a6_30 e true = true ∧ found check_4345d502c9a6_30 e false = false :=
  support_iff check_4345d502c9a6_30 e
example : tests check_4345d502c9a6_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第二十二条（节选）　公安机关对执法活动中发现的吸毒人员，应当进行吸毒成瘾认定。
明确要求的主语或事项与履行记录
-/
def check_d544f69c1a05_22 : Rule :=
  ⟨"公安机关对执法活动中发现的吸毒人员，", .subject, "应当进行吸毒成瘾认定"⟩
theorem rule_d544f69c1a05_22 (e : Evidence) :
    review check_d544f69c1a05_22 e = .supports ↔ e.scope check_d544f69c1a05_22.lead = .yes ∧
      e.subject check_d544f69c1a05_22.lead = .yes ∧ frameMatches check_d544f69c1a05_22 e = .yes ∧ e.excepted = .no ∧
      found check_d544f69c1a05_22 e true = true ∧ found check_d544f69c1a05_22 e false = false :=
  support_iff check_d544f69c1a05_22 e
example : tests check_d544f69c1a05_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十三条（节选）　因治疗、救助等工作需要，在本人或者其监护人知情的情况下，卫生主管部门可告知相关部门及单位，相关部门及单位应当承担保密责任。
明确要求的主语或事项与履行记录
-/
def check_5bf8b144e547_33 : Rule :=
  ⟨"因治疗、救助等工作需要，在本人或者其监护人知情的情况下，卫生主管部门可告知相关部门及单位，相关部门及单位", .subject, "应当承担保密责任"⟩
theorem rule_5bf8b144e547_33 (e : Evidence) :
    review check_5bf8b144e547_33 e = .supports ↔ e.scope check_5bf8b144e547_33.lead = .yes ∧
      e.subject check_5bf8b144e547_33.lead = .yes ∧ frameMatches check_5bf8b144e547_33 e = .yes ∧ e.excepted = .no ∧
      found check_5bf8b144e547_33 e true = true ∧ found check_5bf8b144e547_33 e false = false :=
  support_iff check_5bf8b144e547_33 e
example : tests check_5bf8b144e547_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十条（节选）　地震灾害发生后，各级人民政府抗震救灾指挥机构应当根据有关法律、法规和地震应急预案，启动相应级别的应急响应，组织相关部门和单位采取紧急措施，组织实施被压埋人员抢救、医疗救护、灾民紧急救助、基础设施抢修、次生灾害源控制与除险、维护社会秩序等紧急救援行动。
明确要求的办理场合与履行记录
-/
def check_2d817a16367d_40 : Rule :=
  ⟨"地震灾害发生后，各级人民政府抗震救灾指挥机构", .event, "应当根据有关法律、法规和地震应急预案，启动相应级别的应急响应，组织相关部门和单位采取紧急措施，组织实施被压埋人员抢救、医疗救护、灾民紧急救助、基础设施抢修、次生灾害源控制与除险、维护社会秩序等紧急救援行动"⟩
theorem rule_2d817a16367d_40 (e : Evidence) :
    review check_2d817a16367d_40 e = .supports ↔ e.scope check_2d817a16367d_40.lead = .yes ∧
      e.subject check_2d817a16367d_40.lead = .yes ∧ frameMatches check_2d817a16367d_40 e = .yes ∧ e.excepted = .no ∧
      found check_2d817a16367d_40 e true = true ∧ found check_2d817a16367d_40 e false = false :=
  support_iff check_2d817a16367d_40 e
example : tests check_2d817a16367d_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
