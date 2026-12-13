import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十五条（节选）　造成房屋安全影响和损害的，建设单位应当及时维修、加固，并依法予以赔偿。
明确要求的前件与履行记录
-/
def check_2106932b6914_45 : Rule :=
  ⟨"造成房屋安全影响和损害的，建设单位", .condition, "应当及时维修、加固，并依法予以赔偿"⟩
theorem rule_2106932b6914_45 (e : Evidence) :
    review check_2106932b6914_45 e = .supports ↔ e.scope check_2106932b6914_45.lead = .yes ∧
      e.subject check_2106932b6914_45.lead = .yes ∧ frameMatches check_2106932b6914_45 e = .yes ∧ e.excepted = .no ∧
      found check_2106932b6914_45 e true = true ∧ found check_2106932b6914_45 e false = false :=
  support_iff check_2106932b6914_45 e
example : tests check_2106932b6914_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十一条（节选）　生产、使用、存储、排放有毒有害大气污染物的企业事业单位，应当实行环境风险管理，按规定建立环境风险预警体系，定期对排放口和周边环境进行监测，防范环境风险。
明确要求的主语或事项与履行记录
-/
def check_32273f68a95a_31 : Rule :=
  ⟨"生产、使用、存储、排放有毒有害大气污染物的企业事业单位，", .subject, "应当实行环境风险管理，按规定建立环境风险预警体系，定期对排放口和周边环境进行监测，防范环境风险"⟩
theorem rule_32273f68a95a_31 (e : Evidence) :
    review check_32273f68a95a_31 e = .supports ↔ e.scope check_32273f68a95a_31.lead = .yes ∧
      e.subject check_32273f68a95a_31.lead = .yes ∧ frameMatches check_32273f68a95a_31 e = .yes ∧ e.excepted = .no ∧
      found check_32273f68a95a_31 e true = true ∧ found check_32273f68a95a_31 e false = false :=
  support_iff check_32273f68a95a_31 e
example : tests check_32273f68a95a_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市经营燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
原文节选
第十二条（节选）　应急管理、公安、市场监督管理、交通运输等有关部门应当及时受理，并将处理结果答复投诉、举报人。
明确要求的主语或事项与履行记录
-/
def check_e866cfd8a3b3_12 : Rule :=
  ⟨"应急管理、公安、市场监督管理、交通运输等有关部门", .subject, "应当及时受理，并将处理结果答复投诉、举报人"⟩
theorem rule_e866cfd8a3b3_12 (e : Evidence) :
    review check_e866cfd8a3b3_12 e = .supports ↔ e.scope check_e866cfd8a3b3_12.lead = .yes ∧
      e.subject check_e866cfd8a3b3_12.lead = .yes ∧ frameMatches check_e866cfd8a3b3_12 e = .yes ∧ e.excepted = .no ∧
      found check_e866cfd8a3b3_12 e true = true ∧ found check_e866cfd8a3b3_12 e false = false :=
  support_iff check_e866cfd8a3b3_12 e
example : tests check_e866cfd8a3b3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二条（节选）　本市行政区域内一切防洪活动，必须遵守《中华人民共和国防洪法》和本条例。
明确要求的主语或事项与履行记录
-/
def check_80df588a594a_2 : Rule :=
  ⟨"本市行政区域内一切防洪活动，", .subject, "必须遵守《中华人民共和国防洪法》和本条例"⟩
theorem rule_80df588a594a_2 (e : Evidence) :
    review check_80df588a594a_2 e = .supports ↔ e.scope check_80df588a594a_2.lead = .yes ∧
      e.subject check_80df588a594a_2.lead = .yes ∧ frameMatches check_80df588a594a_2 e = .yes ∧ e.excepted = .no ∧
      found check_80df588a594a_2 e true = true ∧ found check_80df588a594a_2 e false = false :=
  support_iff check_80df588a594a_2 e
example : tests check_80df588a594a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三条（节选）　院前医疗急救服务是卫生健康事业的重要组成部分，应当坚持生命至上的理念，坚持政府主导、部门协同、城乡统筹、社会参与、科学高效的原则。
明确要求的主语或事项与履行记录
-/
def check_459dbc8a5f25_3 : Rule :=
  ⟨"院前医疗急救服务是卫生健康事业的重要组成部分，", .subject, "应当坚持生命至上的理念，坚持政府主导、部门协同、城乡统筹、社会参与、科学高效的原则"⟩
theorem rule_459dbc8a5f25_3 (e : Evidence) :
    review check_459dbc8a5f25_3 e = .supports ↔ e.scope check_459dbc8a5f25_3.lead = .yes ∧
      e.subject check_459dbc8a5f25_3.lead = .yes ∧ frameMatches check_459dbc8a5f25_3 e = .yes ∧ e.excepted = .no ∧
      found check_459dbc8a5f25_3 e true = true ∧ found check_459dbc8a5f25_3 e false = false :=
  support_iff check_459dbc8a5f25_3 e
example : tests check_459dbc8a5f25_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第九条（节选）　市和区（县、市）人民政府应当建立健全院前医疗急救服务体系，明确院前医疗急救服务设施和相关急救设备的规划布局、设置标准、实施保障等内容，推进陆地、水面、空中等多方位、立体化救护网络建设，并纳入医疗卫生服务体系规划。
明确要求的主语或事项与履行记录
-/
def check_459dbc8a5f25_9 : Rule :=
  ⟨"市和区（县、市）人民政府", .subject, "应当建立健全院前医疗急救服务体系，明确院前医疗急救服务设施和相关急救设备的规划布局、设置标准、实施保障等内容，推进陆地、水面、空中等多方位、立体化救护网络建设，并纳入医疗卫生服务体系规划"⟩
theorem rule_459dbc8a5f25_9 (e : Evidence) :
    review check_459dbc8a5f25_9 e = .supports ↔ e.scope check_459dbc8a5f25_9.lead = .yes ∧
      e.subject check_459dbc8a5f25_9.lead = .yes ∧ frameMatches check_459dbc8a5f25_9 e = .yes ∧ e.excepted = .no ∧
      found check_459dbc8a5f25_9 e true = true ∧ found check_459dbc8a5f25_9 e false = false :=
  support_iff check_459dbc8a5f25_9 e
example : tests check_459dbc8a5f25_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十条（节选）　急救车辆应当在接到调度指令后按照规定立即出车，并尽快到达急救现场。
明确要求的主语或事项与履行记录
-/
def check_459dbc8a5f25_20 : Rule :=
  ⟨"急救车辆", .subject, "应当在接到调度指令后按照规定立即出车，并尽快到达急救现场"⟩
theorem rule_459dbc8a5f25_20 (e : Evidence) :
    review check_459dbc8a5f25_20 e = .supports ↔ e.scope check_459dbc8a5f25_20.lead = .yes ∧
      e.subject check_459dbc8a5f25_20.lead = .yes ∧ frameMatches check_459dbc8a5f25_20 e = .yes ∧ e.excepted = .no ∧
      found check_459dbc8a5f25_20 e true = true ∧ found check_459dbc8a5f25_20 e false = false :=
  support_iff check_459dbc8a5f25_20 e
example : tests check_459dbc8a5f25_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十五条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，承担院前医疗急救服务工作的机构应当接受本级卫生健康主管部门统一调配，统筹做好突发事件的紧急医疗救援和日常性院前医疗急救服务工作。
明确要求的办理场合与履行记录
-/
def check_459dbc8a5f25_25 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，承担院前医疗急救服务工作的机构", .event, "应当接受本级卫生健康主管部门统一调配，统筹做好突发事件的紧急医疗救援和日常性院前医疗急救服务工作"⟩
theorem rule_459dbc8a5f25_25 (e : Evidence) :
    review check_459dbc8a5f25_25 e = .supports ↔ e.scope check_459dbc8a5f25_25.lead = .yes ∧
      e.subject check_459dbc8a5f25_25.lead = .yes ∧ frameMatches check_459dbc8a5f25_25 e = .yes ∧ e.excepted = .no ∧
      found check_459dbc8a5f25_25 e true = true ∧ found check_459dbc8a5f25_25 e false = false :=
  support_iff check_459dbc8a5f25_25 e
example : tests check_459dbc8a5f25_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十八条（节选）　人民法院、人民检察院、公安机关调查取证时,医疗机构应当据实出具诊断、治疗证明。
明确要求的主语或事项与履行记录
-/
def check_12ca3594e2e8_28 : Rule :=
  ⟨"人民法院、人民检察院、公安机关调查取证时,医疗机构", .subject, "应当据实出具诊断、治疗证明"⟩
theorem rule_12ca3594e2e8_28 (e : Evidence) :
    review check_12ca3594e2e8_28 e = .supports ↔ e.scope check_12ca3594e2e8_28.lead = .yes ∧
      e.subject check_12ca3594e2e8_28.lead = .yes ∧ frameMatches check_12ca3594e2e8_28 e = .yes ∧ e.excepted = .no ∧
      found check_12ca3594e2e8_28 e true = true ∧ found check_12ca3594e2e8_28 e false = false :=
  support_iff check_12ca3594e2e8_28 e
example : tests check_12ca3594e2e8_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
