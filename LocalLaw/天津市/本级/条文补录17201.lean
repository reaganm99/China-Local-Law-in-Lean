import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四条（节选）　自贸试验区应当成为贸易自由、投资便利、高端产业集聚、金融服务完善、法治环境规范、监管高效便捷、辐射带动效应明显的国际一流自由贸易园区，打造成为服务“一带一路”建设和京津冀协同发展的高水平对外开放平台，进一步发挥自贸试验区全面深化改革和扩大开放试验田作用。
明确要求的主语或事项与履行记录
-/
def check_fa197034e485_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当成为贸易自由、投资便利、高端产业集聚、金融服务完善、法治环境规范、监管高效便捷、辐射带动效应明显的国际一流自由贸易园区，打造成为服务“一带一路”建设和京津冀协同发展的高水平对外开放平台，进一步发挥自贸试验区全面深化改革和扩大开放试验田作用"⟩
theorem rule_fa197034e485_4 (e : Evidence) :
    review check_fa197034e485_4 e = .supports ↔ e.scope check_fa197034e485_4.lead = .yes ∧
      e.subject check_fa197034e485_4.lead = .yes ∧ frameMatches check_fa197034e485_4 e = .yes ∧ e.excepted = .no ∧
      found check_fa197034e485_4 e true = true ∧ found check_fa197034e485_4 e false = false :=
  support_iff check_fa197034e485_4 e
set_option maxRecDepth 4096 in
example : tests check_fa197034e485_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十七条（节选）　金融管理部门应当加强对金融风险的监测与评估，建立与自贸试验区金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_fa197034e485_47 : Rule :=
  ⟨"金融管理部门", .subject, "应当加强对金融风险的监测与评估，建立与自贸试验区金融业务发展相适应的风险防范机制"⟩
theorem rule_fa197034e485_47 (e : Evidence) :
    review check_fa197034e485_47 e = .supports ↔ e.scope check_fa197034e485_47.lead = .yes ∧
      e.subject check_fa197034e485_47.lead = .yes ∧ frameMatches check_fa197034e485_47 e = .yes ∧ e.excepted = .no ∧
      found check_fa197034e485_47 e true = true ∧ found check_fa197034e485_47 e false = false :=
  support_iff check_fa197034e485_47 e
example : tests check_fa197034e485_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十条（节选）　医务人员应当恪守职业道德，遵守医院安全秩序管理制度和技术操作规范，尊重患者，保护患者隐私，提高为患者服务的意识和与患者沟通的能力。
明确要求的主语或事项与履行记录
-/
def check_2fec6f709158_20 : Rule :=
  ⟨"医务人员", .subject, "应当恪守职业道德，遵守医院安全秩序管理制度和技术操作规范，尊重患者，保护患者隐私，提高为患者服务的意识和与患者沟通的能力"⟩
theorem rule_2fec6f709158_20 (e : Evidence) :
    review check_2fec6f709158_20 e = .supports ↔ e.scope check_2fec6f709158_20.lead = .yes ∧
      e.subject check_2fec6f709158_20.lead = .yes ∧ frameMatches check_2fec6f709158_20 e = .yes ∧ e.excepted = .no ∧
      found check_2fec6f709158_20 e true = true ∧ found check_2fec6f709158_20 e false = false :=
  support_iff check_2fec6f709158_20 e
example : tests check_2fec6f709158_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三十二条（节选）　属于永久性建设用地的，建设单位应当在不晚于应急处置工作结束六个月内申请补办建设用地审批手续。
明确要求的前件与履行记录
-/
def check_a4b35057b5bb_32 : Rule :=
  ⟨"属于永久性建设用地的，建设单位", .condition, "应当在不晚于应急处置工作结束六个月内申请补办建设用地审批手续"⟩
theorem rule_a4b35057b5bb_32 (e : Evidence) :
    review check_a4b35057b5bb_32 e = .supports ↔ e.scope check_a4b35057b5bb_32.lead = .yes ∧
      e.subject check_a4b35057b5bb_32.lead = .yes ∧ frameMatches check_a4b35057b5bb_32 e = .yes ∧ e.excepted = .no ∧
      found check_a4b35057b5bb_32 e true = true ∧ found check_a4b35057b5bb_32 e false = false :=
  support_iff check_a4b35057b5bb_32 e
example : tests check_a4b35057b5bb_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十八条（节选）　工业企业向大气排放有毒有害气体、恶臭气体和粉尘物质的，应当采取车间密闭方式并安装、使用集中收集处理等排放设施，防止生产过程中的泄漏。
明确要求的前件与履行记录
-/
def check_9a0d228dba15_58 : Rule :=
  ⟨"工业企业向大气排放有毒有害气体、恶臭气体和粉尘物质的，", .condition, "应当采取车间密闭方式并安装、使用集中收集处理等排放设施，防止生产过程中的泄漏"⟩
theorem rule_9a0d228dba15_58 (e : Evidence) :
    review check_9a0d228dba15_58 e = .supports ↔ e.scope check_9a0d228dba15_58.lead = .yes ∧
      e.subject check_9a0d228dba15_58.lead = .yes ∧ frameMatches check_9a0d228dba15_58 e = .yes ∧ e.excepted = .no ∧
      found check_9a0d228dba15_58 e true = true ∧ found check_9a0d228dba15_58 e false = false :=
  support_iff check_9a0d228dba15_58 e
example : tests check_9a0d228dba15_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十五条（节选）　学校应当配备医务人员或者卫生保健教师，购置必需的急救器材和药品，建立学生健康档案，落实学生定期健康体检制度。
明确要求的主语或事项与履行记录
-/
def check_3812ede41d41_15 : Rule :=
  ⟨"学校", .subject, "应当配备医务人员或者卫生保健教师，购置必需的急救器材和药品，建立学生健康档案，落实学生定期健康体检制度"⟩
theorem rule_3812ede41d41_15 (e : Evidence) :
    review check_3812ede41d41_15 e = .supports ↔ e.scope check_3812ede41d41_15.lead = .yes ∧
      e.subject check_3812ede41d41_15.lead = .yes ∧ frameMatches check_3812ede41d41_15 e = .yes ∧ e.excepted = .no ∧
      found check_3812ede41d41_15 e true = true ∧ found check_3812ede41d41_15 e false = false :=
  support_iff check_3812ede41d41_15 e
example : tests check_3812ede41d41_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十二条（节选）　归侨、侨眷在本市兴办的公益事业，本市各级人民政府和有关部门应当给予支持，其合法权益受法律保护。
明确要求的主语或事项与履行记录
-/
def check_c74f1b2cd4e7_12 : Rule :=
  ⟨"归侨、侨眷在本市兴办的公益事业，本市各级人民政府和有关部门", .subject, "应当给予支持，其合法权益受法律保护"⟩
theorem rule_c74f1b2cd4e7_12 (e : Evidence) :
    review check_c74f1b2cd4e7_12 e = .supports ↔ e.scope check_c74f1b2cd4e7_12.lead = .yes ∧
      e.subject check_c74f1b2cd4e7_12.lead = .yes ∧ frameMatches check_c74f1b2cd4e7_12 e = .yes ∧ e.excepted = .no ∧
      found check_c74f1b2cd4e7_12 e true = true ∧ found check_c74f1b2cd4e7_12 e false = false :=
  support_iff check_c74f1b2cd4e7_12 e
example : tests check_c74f1b2cd4e7_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十四条（节选）　在用机动车所有人或者使用人应当按照国家和本市规定，将机动车送至排放检验机构进行定期检验，检验周期与机动车安全技术检验周期一致。
明确要求的主语或事项与履行记录
-/
def check_2f951d25b636_24 : Rule :=
  ⟨"在用机动车所有人或者使用人", .subject, "应当按照国家和本市规定，将机动车送至排放检验机构进行定期检验，检验周期与机动车安全技术检验周期一致"⟩
theorem rule_2f951d25b636_24 (e : Evidence) :
    review check_2f951d25b636_24 e = .supports ↔ e.scope check_2f951d25b636_24.lead = .yes ∧
      e.subject check_2f951d25b636_24.lead = .yes ∧ frameMatches check_2f951d25b636_24 e = .yes ∧ e.excepted = .no ∧
      found check_2f951d25b636_24 e true = true ∧ found check_2f951d25b636_24 e false = false :=
  support_iff check_2f951d25b636_24 e
example : tests check_2f951d25b636_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十条（节选）　市和区、县气象主管机构及其所属气象台站应当提高公众气象预报、灾害性天气警报和天气实况公报的准确性、及时性和服务水平。
明确要求的主语或事项与履行记录
-/
def check_791c271d9640_10 : Rule :=
  ⟨"市和区、县气象主管机构及其所属气象台站", .subject, "应当提高公众气象预报、灾害性天气警报和天气实况公报的准确性、及时性和服务水平"⟩
theorem rule_791c271d9640_10 (e : Evidence) :
    review check_791c271d9640_10 e = .supports ↔ e.scope check_791c271d9640_10.lead = .yes ∧
      e.subject check_791c271d9640_10.lead = .yes ∧ frameMatches check_791c271d9640_10 e = .yes ∧ e.excepted = .no ∧
      found check_791c271d9640_10 e true = true ∧ found check_791c271d9640_10 e false = false :=
  support_iff check_791c271d9640_10 e
example : tests check_791c271d9640_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十五条（节选）　基础测绘成果和政府投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_fdd73ddfb5d6_25 : Rule :=
  ⟨"基础测绘成果和政府投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_fdd73ddfb5d6_25 (e : Evidence) :
    review check_fdd73ddfb5d6_25 e = .supports ↔ e.scope check_fdd73ddfb5d6_25.lead = .yes ∧
      e.subject check_fdd73ddfb5d6_25.lead = .yes ∧ frameMatches check_fdd73ddfb5d6_25 e = .yes ∧ e.excepted = .no ∧
      found check_fdd73ddfb5d6_25 e true = true ∧ found check_fdd73ddfb5d6_25 e false = false :=
  support_iff check_fdd73ddfb5d6_25 e
example : tests check_fdd73ddfb5d6_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十二条（节选）　市人民政府建立的应急救援指挥平台，应当保障接警、道路交通、气象、公共卫生、环境监测、电力、抗震救灾、森林防火等信息共享，实现统一调度、统一指挥、统一协调。
明确要求的主语或事项与履行记录
-/
def check_cc42897975d9_42 : Rule :=
  ⟨"市人民政府建立的应急救援指挥平台，", .subject, "应当保障接警、道路交通、气象、公共卫生、环境监测、电力、抗震救灾、森林防火等信息共享，实现统一调度、统一指挥、统一协调"⟩
theorem rule_cc42897975d9_42 (e : Evidence) :
    review check_cc42897975d9_42 e = .supports ↔ e.scope check_cc42897975d9_42.lead = .yes ∧
      e.subject check_cc42897975d9_42.lead = .yes ∧ frameMatches check_cc42897975d9_42 e = .yes ∧ e.excepted = .no ∧
      found check_cc42897975d9_42 e true = true ∧ found check_cc42897975d9_42 e false = false :=
  support_iff check_cc42897975d9_42 e
example : tests check_cc42897975d9_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十条（节选）　歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者，应当与所在地公安机关签订禁毒责任书，在经营场所进行禁毒警示宣传，对场所从业人员进行禁毒预防教育。
明确要求的主语或事项与履行记录
-/
def check_059695ed251c_20 : Rule :=
  ⟨"歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者，", .subject, "应当与所在地公安机关签订禁毒责任书，在经营场所进行禁毒警示宣传，对场所从业人员进行禁毒预防教育"⟩
theorem rule_059695ed251c_20 (e : Evidence) :
    review check_059695ed251c_20 e = .supports ↔ e.scope check_059695ed251c_20.lead = .yes ∧
      e.subject check_059695ed251c_20.lead = .yes ∧ frameMatches check_059695ed251c_20 e = .yes ∧ e.excepted = .no ∧
      found check_059695ed251c_20 e true = true ∧ found check_059695ed251c_20 e false = false :=
  support_iff check_059695ed251c_20 e
example : tests check_059695ed251c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十四条（节选）　戒毒人员应当在户籍所在地接受社区戒毒；
明确要求的主语或事项与履行记录
-/
def check_059695ed251c_34 : Rule :=
  ⟨"戒毒人员", .subject, "应当在户籍所在地接受社区戒毒"⟩
theorem rule_059695ed251c_34 (e : Evidence) :
    review check_059695ed251c_34 e = .supports ↔ e.scope check_059695ed251c_34.lead = .yes ∧
      e.subject check_059695ed251c_34.lead = .yes ∧ frameMatches check_059695ed251c_34 e = .yes ∧ e.excepted = .no ∧
      found check_059695ed251c_34 e true = true ∧ found check_059695ed251c_34 e false = false :=
  support_iff check_059695ed251c_34 e
example : tests check_059695ed251c_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十八条（节选）　公安机关对符合强制隔离戒毒条件的吸毒成瘾人员，应当依法作出强制隔离戒毒的决定，并及时移交强制隔离戒毒场所执行。
明确要求的主语或事项与履行记录
-/
def check_059695ed251c_38 : Rule :=
  ⟨"公安机关对符合强制隔离戒毒条件的吸毒成瘾人员，", .subject, "应当依法作出强制隔离戒毒的决定，并及时移交强制隔离戒毒场所执行"⟩
theorem rule_059695ed251c_38 (e : Evidence) :
    review check_059695ed251c_38 e = .supports ↔ e.scope check_059695ed251c_38.lead = .yes ∧
      e.subject check_059695ed251c_38.lead = .yes ∧ frameMatches check_059695ed251c_38 e = .yes ∧ e.excepted = .no ∧
      found check_059695ed251c_38 e true = true ∧ found check_059695ed251c_38 e false = false :=
  support_iff check_059695ed251c_38 e
example : tests check_059695ed251c_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十九条（节选）　强制隔离戒毒场所对公安机关移交的强制隔离戒毒人员应当予以接收；
明确要求的主语或事项与履行记录
-/
def check_059695ed251c_39 : Rule :=
  ⟨"强制隔离戒毒场所对公安机关移交的强制隔离戒毒人员", .subject, "应当予以接收"⟩
theorem rule_059695ed251c_39 (e : Evidence) :
    review check_059695ed251c_39 e = .supports ↔ e.scope check_059695ed251c_39.lead = .yes ∧
      e.subject check_059695ed251c_39.lead = .yes ∧ frameMatches check_059695ed251c_39 e = .yes ∧ e.excepted = .no ∧
      found check_059695ed251c_39 e true = true ∧ found check_059695ed251c_39 e false = false :=
  support_iff check_059695ed251c_39 e
example : tests check_059695ed251c_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十五条（节选）　负有直接责任的人员是公职人员的，还应当依法给予处分。
明确要求的前件与履行记录
-/
def check_17aebc376d83_75 : Rule :=
  ⟨"负有直接责任的人员是公职人员的，还", .condition, "应当依法给予处分"⟩
theorem rule_17aebc376d83_75 (e : Evidence) :
    review check_17aebc376d83_75 e = .supports ↔ e.scope check_17aebc376d83_75.lead = .yes ∧
      e.subject check_17aebc376d83_75.lead = .yes ∧ frameMatches check_17aebc376d83_75 e = .yes ∧ e.excepted = .no ∧
      found check_17aebc376d83_75 e true = true ∧ found check_17aebc376d83_75 e false = false :=
  support_iff check_17aebc376d83_75 e
example : tests check_17aebc376d83_75 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十一条（节选）　院前医疗急救机构应当设置“120”呼叫受理和指挥调度系统，并配备调度员。
明确要求的主语或事项与履行记录
-/
def check_846e66bfed8a_11 : Rule :=
  ⟨"院前医疗急救机构", .subject, "应当设置“120”呼叫受理和指挥调度系统，并配备调度员"⟩
theorem rule_846e66bfed8a_11 (e : Evidence) :
    review check_846e66bfed8a_11 e = .supports ↔ e.scope check_846e66bfed8a_11.lead = .yes ∧
      e.subject check_846e66bfed8a_11.lead = .yes ∧ frameMatches check_846e66bfed8a_11 e = .yes ∧ e.excepted = .no ∧
      found check_846e66bfed8a_11 e true = true ∧ found check_846e66bfed8a_11 e false = false :=
  support_iff check_846e66bfed8a_11 e
example : tests check_846e66bfed8a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十九条（节选）　对急危重症患者，院前医疗急救机构应当将其抢救信息及时告知送诊医疗机构。
明确要求的主语或事项与履行记录
-/
def check_846e66bfed8a_19 : Rule :=
  ⟨"对急危重症患者，院前医疗急救机构", .subject, "应当将其抢救信息及时告知送诊医疗机构"⟩
theorem rule_846e66bfed8a_19 (e : Evidence) :
    review check_846e66bfed8a_19 e = .supports ↔ e.scope check_846e66bfed8a_19.lead = .yes ∧
      e.subject check_846e66bfed8a_19.lead = .yes ∧ frameMatches check_846e66bfed8a_19 e = .yes ∧ e.excepted = .no ∧
      found check_846e66bfed8a_19 e true = true ∧ found check_846e66bfed8a_19 e false = false :=
  support_iff check_846e66bfed8a_19 e
example : tests check_846e66bfed8a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十四条（节选）　院前医疗急救人员应当按照岗位要求统一着装。
明确要求的主语或事项与履行记录
-/
def check_846e66bfed8a_24 : Rule :=
  ⟨"院前医疗急救人员", .subject, "应当按照岗位要求统一着装"⟩
theorem rule_846e66bfed8a_24 (e : Evidence) :
    review check_846e66bfed8a_24 e = .supports ↔ e.scope check_846e66bfed8a_24.lead = .yes ∧
      e.subject check_846e66bfed8a_24.lead = .yes ∧ frameMatches check_846e66bfed8a_24 e = .yes ∧ e.excepted = .no ∧
      found check_846e66bfed8a_24 e true = true ∧ found check_846e66bfed8a_24 e false = false :=
  support_iff check_846e66bfed8a_24 e
example : tests check_846e66bfed8a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十条（节选）　基础电信运营企业应当保障“120”通讯网络畅通，提供急救呼叫时位置信息服务。
明确要求的主语或事项与履行记录
-/
def check_846e66bfed8a_30 : Rule :=
  ⟨"基础电信运营企业", .subject, "应当保障“120”通讯网络畅通，提供急救呼叫时位置信息服务"⟩
theorem rule_846e66bfed8a_30 (e : Evidence) :
    review check_846e66bfed8a_30 e = .supports ↔ e.scope check_846e66bfed8a_30.lead = .yes ∧
      e.subject check_846e66bfed8a_30.lead = .yes ∧ frameMatches check_846e66bfed8a_30 e = .yes ∧ e.excepted = .no ∧
      found check_846e66bfed8a_30 e true = true ∧ found check_846e66bfed8a_30 e false = false :=
  support_iff check_846e66bfed8a_30 e
example : tests check_846e66bfed8a_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第九十二条（节选）　食品安全，指食品无毒、无害，符合应当有的营养要求，对人体健康不造成任何急性、亚急性或者慢性危害。
明确要求的主语或事项与履行记录
-/
def check_19272fb95564_92 : Rule :=
  ⟨"食品安全，指食品无毒、无害，符合", .subject, "应当有的营养要求，对人体健康不造成任何急性、亚急性或者慢性危害"⟩
theorem rule_19272fb95564_92 (e : Evidence) :
    review check_19272fb95564_92 e = .supports ↔ e.scope check_19272fb95564_92.lead = .yes ∧
      e.subject check_19272fb95564_92.lead = .yes ∧ frameMatches check_19272fb95564_92 e = .yes ∧ e.excepted = .no ∧
      found check_19272fb95564_92 e true = true ∧ found check_19272fb95564_92 e false = false :=
  support_iff check_19272fb95564_92 e
example : tests check_19272fb95564_92 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
