import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十二条（节选）　自治区人大常委会决定任命的自治区个别副主席，任命的自治区人大常委会工作机构主任和地区工作委员会主任、自治区人民政府组成部门人员、自治区高级人民法院副院长、自治区人民检察院副检察长，一般应当到会作任职发言。
主语或事项与履行记录
-/
def check_6075cdd2f89f_22 : Rule :=
  ⟨"自治区人大常委会决定任命的自治区个别副主席，任命的自治区人大常委会工作机构主任和地区工作委员会主任、自治区人民政府组成部门人员、自治区高级人民法院副院长、自治区人民检察院副检察长，一般", .subject, "应当到会作任职发言"⟩
theorem rule_6075cdd2f89f_22 (e : Evidence) :
    review check_6075cdd2f89f_22 e = .supports ↔ e.scope check_6075cdd2f89f_22.lead = .yes ∧
      e.subject check_6075cdd2f89f_22.lead = .yes ∧ frameMatches check_6075cdd2f89f_22 e = .yes ∧ e.excepted = .no ∧
      found check_6075cdd2f89f_22 e true = true ∧ found check_6075cdd2f89f_22 e false = false :=
  support_iff check_6075cdd2f89f_22 e
example : tests check_6075cdd2f89f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十条（节选）　自治区人民代表大会常务委员会审议有关重大事项的议案或者报告时，提议案人或者报告人应当到会作出说明，听取意见，回答询问。
办理场合与履行记录
-/
def check_b64dcdc4c1c4_10 : Rule :=
  ⟨"自治区人民代表大会常务委员会审议有关重大事项的议案或者报告时，提议案人或者报告人", .event, "应当到会作出说明，听取意见，回答询问"⟩
theorem rule_b64dcdc4c1c4_10 (e : Evidence) :
    review check_b64dcdc4c1c4_10 e = .supports ↔ e.scope check_b64dcdc4c1c4_10.lead = .yes ∧
      e.subject check_b64dcdc4c1c4_10.lead = .yes ∧ frameMatches check_b64dcdc4c1c4_10 e = .yes ∧ e.excepted = .no ∧
      found check_b64dcdc4c1c4_10 e true = true ∧ found check_b64dcdc4c1c4_10 e false = false :=
  support_iff check_b64dcdc4c1c4_10 e
example : tests check_b64dcdc4c1c4_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十五条（节选）　代表在自治区人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_e0f536742ce6_55 : Rule :=
  ⟨"代表在自治区人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_e0f536742ce6_55 (e : Evidence) :
    review check_e0f536742ce6_55 e = .supports ↔ e.scope check_e0f536742ce6_55.lead = .yes ∧
      e.subject check_e0f536742ce6_55.lead = .yes ∧ frameMatches check_e0f536742ce6_55 e = .yes ∧ e.excepted = .no ∧
      found check_e0f536742ce6_55 e true = true ∧ found check_e0f536742ce6_55 e false = false :=
  support_iff check_e0f536742ce6_55 e
example : tests check_e0f536742ce6_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第四十五条（节选）　针对同一检查对象的多个检查事项，应当尽可能合并或者由本级人民政府组织有关部门实施跨部门联合检查。
主语或事项与履行记录
-/
def check_dcc6233eef38_45 : Rule :=
  ⟨"针对同一检查对象的多个检查事项，", .subject, "应当尽可能合并或者由本级人民政府组织有关部门实施跨部门联合检查"⟩
theorem rule_dcc6233eef38_45 (e : Evidence) :
    review check_dcc6233eef38_45 e = .supports ↔ e.scope check_dcc6233eef38_45.lead = .yes ∧
      e.subject check_dcc6233eef38_45.lead = .yes ∧ frameMatches check_dcc6233eef38_45 e = .yes ∧ e.excepted = .no ∧
      found check_dcc6233eef38_45 e true = true ∧ found check_dcc6233eef38_45 e false = false :=
  support_iff check_dcc6233eef38_45 e
example : tests check_dcc6233eef38_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第十六条（节选）　司法鉴定机构和司法鉴定人应当按照司法行政部门登记的业务范围从事司法鉴定业务。
主语或事项与履行记录
-/
def check_81acc089d611_16 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人", .subject, "应当按照司法行政部门登记的业务范围从事司法鉴定业务"⟩
theorem rule_81acc089d611_16 (e : Evidence) :
    review check_81acc089d611_16 e = .supports ↔ e.scope check_81acc089d611_16.lead = .yes ∧
      e.subject check_81acc089d611_16.lead = .yes ∧ frameMatches check_81acc089d611_16 e = .yes ∧ e.excepted = .no ∧
      found check_81acc089d611_16 e true = true ∧ found check_81acc089d611_16 e false = false :=
  support_iff check_81acc089d611_16 e
example : tests check_81acc089d611_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第二十条（节选）　国家固边兴边富民行动示范区创建，应当完整、准确、全面贯彻新发展理念，坚持创新驱动、区域协调、绿色发展、开放共享，加快基础设施建设，积极培育发展新质生产力，推动经济社会发展全面转型，促进边境地区高质量发展。
主语或事项与履行记录
-/
def check_a6a525d62e0b_20 : Rule :=
  ⟨"国家固边兴边富民行动示范区创建，", .subject, "应当完整、准确、全面贯彻新发展理念，坚持创新驱动、区域协调、绿色发展、开放共享，加快基础设施建设，积极培育发展新质生产力，推动经济社会发展全面转型，促进边境地区高质量发展"⟩
theorem rule_a6a525d62e0b_20 (e : Evidence) :
    review check_a6a525d62e0b_20 e = .supports ↔ e.scope check_a6a525d62e0b_20.lead = .yes ∧
      e.subject check_a6a525d62e0b_20.lead = .yes ∧ frameMatches check_a6a525d62e0b_20 e = .yes ∧ e.excepted = .no ∧
      found check_a6a525d62e0b_20 e true = true ∧ found check_a6a525d62e0b_20 e false = false :=
  support_iff check_a6a525d62e0b_20 e
example : tests check_a6a525d62e0b_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第二十八条（节选）　边境地区县级以上人民政府及其农业农村、林业和草原、自然资源等有关部门应当结合资源禀赋，加快高标准农田建设，加大畜种改良和林草保护工作力度，提高农牧业技术推广服务水平，提升粮食生产能力，发展绿色生态产业，不断健全边境地区现代农牧业产业体系。
主语或事项与履行记录
-/
def check_a6a525d62e0b_28 : Rule :=
  ⟨"边境地区县级以上人民政府及其农业农村、林业和草原、自然资源等有关部门", .subject, "应当结合资源禀赋，加快高标准农田建设，加大畜种改良和林草保护工作力度，提高农牧业技术推广服务水平，提升粮食生产能力，发展绿色生态产业，不断健全边境地区现代农牧业产业体系"⟩
theorem rule_a6a525d62e0b_28 (e : Evidence) :
    review check_a6a525d62e0b_28 e = .supports ↔ e.scope check_a6a525d62e0b_28.lead = .yes ∧
      e.subject check_a6a525d62e0b_28.lead = .yes ∧ frameMatches check_a6a525d62e0b_28 e = .yes ∧ e.excepted = .no ∧
      found check_a6a525d62e0b_28 e true = true ∧ found check_a6a525d62e0b_28 e false = false :=
  support_iff check_a6a525d62e0b_28 e
example : tests check_a6a525d62e0b_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四条（节选）　建设国家生态文明高地，应当以习近平生态文明思想为指导，树立绿水青山就是金山银山的理念，尊重自然、顺应自然、保护自然，建设国家生态安全屏障战略地、人与自然和谐共生示范地、绿色发展试验地、自然保护样板地、生态富民先行地，守护好青藏高原的生灵草木、万水千山，实现人与自然和谐共生的现代化，全面建成美丽中国西藏样板。
主语或事项与履行记录
-/
def check_a6481f2fc140_4 : Rule :=
  ⟨"建设国家生态文明高地，", .subject, "应当以习近平生态文明思想为指导，树立绿水青山就是金山银山的理念，尊重自然、顺应自然、保护自然，建设国家生态安全屏障战略地、人与自然和谐共生示范地、绿色发展试验地、自然保护样板地、生态富民先行地，守护好青藏高原的生灵草木、万水千山，实现人与自然和谐共生的现代化，全面建成美丽中国西藏样板"⟩
theorem rule_a6481f2fc140_4 (e : Evidence) :
    review check_a6481f2fc140_4 e = .supports ↔ e.scope check_a6481f2fc140_4.lead = .yes ∧
      e.subject check_a6481f2fc140_4.lead = .yes ∧ frameMatches check_a6481f2fc140_4 e = .yes ∧ e.excepted = .no ∧
      found check_a6481f2fc140_4 e true = true ∧ found check_a6481f2fc140_4 e false = false :=
  support_iff check_a6481f2fc140_4 e
set_option maxRecDepth 4096 in
example : tests check_a6481f2fc140_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第八条（节选）　县级以上人民政府编制国民经济和社会发展规划，应当坚持生态保护第一，将生态文明高地建设工作纳入其中，将生态文明建设与经济建设、政治建设、文化建设、社会建设统一部署、统筹实施。
主语或事项与履行记录
-/
def check_a6481f2fc140_8 : Rule :=
  ⟨"县级以上人民政府编制国民经济和社会发展规划，", .subject, "应当坚持生态保护第一，将生态文明高地建设工作纳入其中，将生态文明建设与经济建设、政治建设、文化建设、社会建设统一部署、统筹实施"⟩
theorem rule_a6481f2fc140_8 (e : Evidence) :
    review check_a6481f2fc140_8 e = .supports ↔ e.scope check_a6481f2fc140_8.lead = .yes ∧
      e.subject check_a6481f2fc140_8.lead = .yes ∧ frameMatches check_a6481f2fc140_8 e = .yes ∧ e.excepted = .no ∧
      found check_a6481f2fc140_8 e true = true ∧ found check_a6481f2fc140_8 e false = false :=
  support_iff check_a6481f2fc140_8 e
example : tests check_a6481f2fc140_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第二十三条（节选）　建设国家生态文明高地，应当坚持新发展理念，坚持生态优先绿色发展，建立健全以产业生态化和生态产业化为主体的生态经济体系，培育地球第三极区域公共品牌，实现绿色低碳高质量发展，建设绿色发展试验地。
主语或事项与履行记录
-/
def check_a6481f2fc140_23 : Rule :=
  ⟨"建设国家生态文明高地，", .subject, "应当坚持新发展理念，坚持生态优先绿色发展，建立健全以产业生态化和生态产业化为主体的生态经济体系，培育地球第三极区域公共品牌，实现绿色低碳高质量发展，建设绿色发展试验地"⟩
theorem rule_a6481f2fc140_23 (e : Evidence) :
    review check_a6481f2fc140_23 e = .supports ↔ e.scope check_a6481f2fc140_23.lead = .yes ∧
      e.subject check_a6481f2fc140_23.lead = .yes ∧ frameMatches check_a6481f2fc140_23 e = .yes ∧ e.excepted = .no ∧
      found check_a6481f2fc140_23 e true = true ∧ found check_a6481f2fc140_23 e false = false :=
  support_iff check_a6481f2fc140_23 e
example : tests check_a6481f2fc140_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十八条（节选）　县级以上人民政府及其相关部门对重大生态工程建设，应当在政策、用地、资金等方面给予支持。
主语或事项与履行记录
-/
def check_a6481f2fc140_58 : Rule :=
  ⟨"县级以上人民政府及其相关部门对重大生态工程建设，", .subject, "应当在政策、用地、资金等方面给予支持"⟩
theorem rule_a6481f2fc140_58 (e : Evidence) :
    review check_a6481f2fc140_58 e = .supports ↔ e.scope check_a6481f2fc140_58.lead = .yes ∧
      e.subject check_a6481f2fc140_58.lead = .yes ∧ frameMatches check_a6481f2fc140_58 e = .yes ∧ e.excepted = .no ∧
      found check_a6481f2fc140_58 e true = true ∧ found check_a6481f2fc140_58 e false = false :=
  support_iff check_a6481f2fc140_58 e
example : tests check_a6481f2fc140_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三条（节选）　防治大气污染，应当以保持自治区空气质量的优良状态为目标，坚持源头治理，规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构。
主语或事项与履行记录
-/
def check_1c5e40ec8ca9_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以保持自治区空气质量的优良状态为目标，坚持源头治理，规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构"⟩
theorem rule_1c5e40ec8ca9_3 (e : Evidence) :
    review check_1c5e40ec8ca9_3 e = .supports ↔ e.scope check_1c5e40ec8ca9_3.lead = .yes ∧
      e.subject check_1c5e40ec8ca9_3.lead = .yes ∧ frameMatches check_1c5e40ec8ca9_3 e = .yes ∧ e.excepted = .no ∧
      found check_1c5e40ec8ca9_3 e true = true ∧ found check_1c5e40ec8ca9_3 e false = false :=
  support_iff check_1c5e40ec8ca9_3 e
example : tests check_1c5e40ec8ca9_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第四条（节选）　各级国家机关的普发性文件应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_530fdc978db8_4 : Rule :=
  ⟨"各级国家机关的普发性文件", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_530fdc978db8_4 (e : Evidence) :
    review check_530fdc978db8_4 e = .supports ↔ e.scope check_530fdc978db8_4.lead = .yes ∧
      e.subject check_530fdc978db8_4.lead = .yes ∧ frameMatches check_530fdc978db8_4 e = .yes ∧ e.excepted = .no ∧
      found check_530fdc978db8_4 e true = true ∧ found check_530fdc978db8_4 e false = false :=
  support_iff check_530fdc978db8_4 e
example : tests check_530fdc978db8_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十一条（节选）　自治区各级国家机关、人民团体、企事业单位以及驻区外常设机构的公章、证件、牌匾应当同时使用藏文和国家通用文字。
主语或事项与履行记录
-/
def check_530fdc978db8_11 : Rule :=
  ⟨"自治区各级国家机关、人民团体、企事业单位以及驻区外常设机构的公章、证件、牌匾", .subject, "应当同时使用藏文和国家通用文字"⟩
theorem rule_530fdc978db8_11 (e : Evidence) :
    review check_530fdc978db8_11 e = .supports ↔ e.scope check_530fdc978db8_11.lead = .yes ∧
      e.subject check_530fdc978db8_11.lead = .yes ∧ frameMatches check_530fdc978db8_11 e = .yes ∧ e.excepted = .no ∧
      found check_530fdc978db8_11 e true = true ∧ found check_530fdc978db8_11 e false = false :=
  support_iff check_530fdc978db8_11 e
example : tests check_530fdc978db8_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第十四条（节选）　寺庙应当对经国家批准招收的适龄儿童、少年进行爱国爱教、维护祖国统一、反对分裂和增强民族团结的教育。
主语或事项与履行记录
-/
def check_b7c3d480147a_14 : Rule :=
  ⟨"寺庙", .subject, "应当对经国家批准招收的适龄儿童、少年进行爱国爱教、维护祖国统一、反对分裂和增强民族团结的教育"⟩
theorem rule_b7c3d480147a_14 (e : Evidence) :
    review check_b7c3d480147a_14 e = .supports ↔ e.scope check_b7c3d480147a_14.lead = .yes ∧
      e.subject check_b7c3d480147a_14.lead = .yes ∧ frameMatches check_b7c3d480147a_14 e = .yes ∧ e.excepted = .no ∧
      found check_b7c3d480147a_14 e true = true ∧ found check_b7c3d480147a_14 e false = false :=
  support_iff check_b7c3d480147a_14 e
example : tests check_b7c3d480147a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十六条（节选）　全社会应当尊重教师。
主语或事项与履行记录
-/
def check_b7c3d480147a_26 : Rule :=
  ⟨"全社会", .subject, "应当尊重教师"⟩
theorem rule_b7c3d480147a_26 (e : Evidence) :
    review check_b7c3d480147a_26 e = .supports ↔ e.scope check_b7c3d480147a_26.lead = .yes ∧
      e.subject check_b7c3d480147a_26.lead = .yes ∧ frameMatches check_b7c3d480147a_26 e = .yes ∧ e.excepted = .no ∧
      found check_b7c3d480147a_26 e true = true ∧ found check_b7c3d480147a_26 e false = false :=
  support_iff check_b7c3d480147a_26 e
example : tests check_b7c3d480147a_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十条（节选）　选民年龄的计算，应当以当地选举日为截止日。
主语或事项与履行记录
-/
def check_758e72528b0c_30 : Rule :=
  ⟨"选民年龄的计算，", .subject, "应当以当地选举日为截止日"⟩
theorem rule_758e72528b0c_30 (e : Evidence) :
    review check_758e72528b0c_30 e = .supports ↔ e.scope check_758e72528b0c_30.lead = .yes ∧
      e.subject check_758e72528b0c_30.lead = .yes ∧ frameMatches check_758e72528b0c_30 e = .yes ∧ e.excepted = .no ∧
      found check_758e72528b0c_30 e true = true ∧ found check_758e72528b0c_30 e false = false :=
  support_iff check_758e72528b0c_30 e
example : tests check_758e72528b0c_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二条（节选）　人大常委会行使监督职权，应当围绕稳定发展生态强边工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化新西藏。
主语或事项与履行记录
-/
def check_f88e84215aea_2 : Rule :=
  ⟨"人大常委会行使监督职权，", .subject, "应当围绕稳定发展生态强边工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化新西藏"⟩
theorem rule_f88e84215aea_2 (e : Evidence) :
    review check_f88e84215aea_2 e = .supports ↔ e.scope check_f88e84215aea_2.lead = .yes ∧
      e.subject check_f88e84215aea_2.lead = .yes ∧ frameMatches check_f88e84215aea_2 e = .yes ∧ e.excepted = .no ∧
      found check_f88e84215aea_2 e true = true ∧ found check_f88e84215aea_2 e false = false :=
  support_iff check_f88e84215aea_2 e
example : tests check_f88e84215aea_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第五十九条（节选）　全面推行职业资格证书制度，对实行就业准入的职业，用人单位应当招用已经取得相应职业资格证书的人员。
主语或事项与履行记录
-/
def check_c2c340bb3ca0_59 : Rule :=
  ⟨"全面推行职业资格证书制度，对实行就业准入的职业，用人单位", .subject, "应当招用已经取得相应职业资格证书的人员"⟩
theorem rule_c2c340bb3ca0_59 (e : Evidence) :
    review check_c2c340bb3ca0_59 e = .supports ↔ e.scope check_c2c340bb3ca0_59.lead = .yes ∧
      e.subject check_c2c340bb3ca0_59.lead = .yes ∧ frameMatches check_c2c340bb3ca0_59 e = .yes ∧ e.excepted = .no ∧
      found check_c2c340bb3ca0_59 e true = true ∧ found check_c2c340bb3ca0_59 e false = false :=
  support_iff check_c2c340bb3ca0_59 e
example : tests check_c2c340bb3ca0_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十七条（节选）　企业、事业单位、社会组织单方面解除职工劳动合同，应当事先将理由通知工会组织。
主语或事项与履行记录
-/
def check_6b3e1c481ee2_27 : Rule :=
  ⟨"企业、事业单位、社会组织单方面解除职工劳动合同，", .subject, "应当事先将理由通知工会组织"⟩
theorem rule_6b3e1c481ee2_27 (e : Evidence) :
    review check_6b3e1c481ee2_27 e = .supports ↔ e.scope check_6b3e1c481ee2_27.lead = .yes ∧
      e.subject check_6b3e1c481ee2_27.lead = .yes ∧ frameMatches check_6b3e1c481ee2_27 e = .yes ∧ e.excepted = .no ∧
      found check_6b3e1c481ee2_27 e true = true ∧ found check_6b3e1c481ee2_27 e false = false :=
  support_iff check_6b3e1c481ee2_27 e
example : tests check_6b3e1c481ee2_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位在职工分配住房、集资建房时，夫妻一方为教师的，在同等条件下应当予以照顾。
办理场合与履行记录
-/
def check_6ebbc5830e5a_21 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位在职工分配住房、集资建房时，夫妻一方为教师的，在同等条件下", .event, "应当予以照顾"⟩
theorem rule_6ebbc5830e5a_21 (e : Evidence) :
    review check_6ebbc5830e5a_21 e = .supports ↔ e.scope check_6ebbc5830e5a_21.lead = .yes ∧
      e.subject check_6ebbc5830e5a_21.lead = .yes ∧ frameMatches check_6ebbc5830e5a_21 e = .yes ∧ e.excepted = .no ∧
      found check_6ebbc5830e5a_21 e true = true ∧ found check_6ebbc5830e5a_21 e false = false :=
  support_iff check_6ebbc5830e5a_21 e
example : tests check_6ebbc5830e5a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十三条（节选）　城镇水土保持应当以生态措施为主，采取种植和保护林草，固坡和恢复植被、雨水蓄渗、雨洪利用等治理措施，建立城镇水土流失防治体系。
主语或事项与履行记录
-/
def check_e236ca883642_33 : Rule :=
  ⟨"城镇水土保持", .subject, "应当以生态措施为主，采取种植和保护林草，固坡和恢复植被、雨水蓄渗、雨洪利用等治理措施，建立城镇水土流失防治体系"⟩
theorem rule_e236ca883642_33 (e : Evidence) :
    review check_e236ca883642_33 e = .supports ↔ e.scope check_e236ca883642_33.lead = .yes ∧
      e.subject check_e236ca883642_33.lead = .yes ∧ frameMatches check_e236ca883642_33 e = .yes ∧ e.excepted = .no ∧
      found check_e236ca883642_33 e true = true ∧ found check_e236ca883642_33 e false = false :=
  support_iff check_e236ca883642_33 e
example : tests check_e236ca883642_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十条（节选）　矿山必须有与外界相通的符合安全要求的运输和通讯设施。
主语或事项与履行记录
-/
def check_6dd67b2d6b66_10 : Rule :=
  ⟨"矿山", .subject, "必须有与外界相通的符合安全要求的运输和通讯设施"⟩
theorem rule_6dd67b2d6b66_10 (e : Evidence) :
    review check_6dd67b2d6b66_10 e = .supports ↔ e.scope check_6dd67b2d6b66_10.lead = .yes ∧
      e.subject check_6dd67b2d6b66_10.lead = .yes ∧ frameMatches check_6dd67b2d6b66_10 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_10 e true = true ∧ found check_6dd67b2d6b66_10 e false = false :=
  support_iff check_6dd67b2d6b66_10 e
example : tests check_6dd67b2d6b66_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十二条（节选）　矿山建设工程必须按批准的设计文件施工，保证矿山安全卫生设施的施工质量。
主语或事项与履行记录
-/
def check_6dd67b2d6b66_12 : Rule :=
  ⟨"矿山建设工程", .subject, "必须按批准的设计文件施工，保证矿山安全卫生设施的施工质量"⟩
theorem rule_6dd67b2d6b66_12 (e : Evidence) :
    review check_6dd67b2d6b66_12 e = .supports ↔ e.scope check_6dd67b2d6b66_12.lead = .yes ∧
      e.subject check_6dd67b2d6b66_12.lead = .yes ∧ frameMatches check_6dd67b2d6b66_12 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_12 e true = true ∧ found check_6dd67b2d6b66_12 e false = false :=
  support_iff check_6dd67b2d6b66_12 e
example : tests check_6dd67b2d6b66_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三条（节选）　发展红十字事业，应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，以社会主义核心价值观为引领，贯彻新时代党的治藏方略，服务西藏长治久安和高质量发展。
主语或事项与履行记录
-/
def check_6a78d5be8e88_3 : Rule :=
  ⟨"发展红十字事业，", .subject, "应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，以社会主义核心价值观为引领，贯彻新时代党的治藏方略，服务西藏长治久安和高质量发展"⟩
theorem rule_6a78d5be8e88_3 (e : Evidence) :
    review check_6a78d5be8e88_3 e = .supports ↔ e.scope check_6a78d5be8e88_3.lead = .yes ∧
      e.subject check_6a78d5be8e88_3.lead = .yes ∧ frameMatches check_6a78d5be8e88_3 e = .yes ∧ e.excepted = .no ∧
      found check_6a78d5be8e88_3 e true = true ∧ found check_6a78d5be8e88_3 e false = false :=
  support_iff check_6a78d5be8e88_3 e
example : tests check_6a78d5be8e88_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第四条（节选）　红十字会应当聚焦高质量发展，加强公信力建设，提高人道服务能力，完善内部治理结构，建立高效、透明、规范的管理体制和运行机制，协助人民政府开展与其职责相关的人道主义服务活动，依照法律法规和中国红十字会章程开展工作、接受监督。
主语或事项与履行记录
-/
def check_6a78d5be8e88_4 : Rule :=
  ⟨"红十字会", .subject, "应当聚焦高质量发展，加强公信力建设，提高人道服务能力，完善内部治理结构，建立高效、透明、规范的管理体制和运行机制，协助人民政府开展与其职责相关的人道主义服务活动，依照法律法规和中国红十字会章程开展工作、接受监督"⟩
theorem rule_6a78d5be8e88_4 (e : Evidence) :
    review check_6a78d5be8e88_4 e = .supports ↔ e.scope check_6a78d5be8e88_4.lead = .yes ∧
      e.subject check_6a78d5be8e88_4.lead = .yes ∧ frameMatches check_6a78d5be8e88_4 e = .yes ∧ e.excepted = .no ∧
      found check_6a78d5be8e88_4 e true = true ∧ found check_6a78d5be8e88_4 e false = false :=
  support_iff check_6a78d5be8e88_4 e
example : tests check_6a78d5be8e88_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十九条（节选）　新建或者改造城镇公共设施、居民区和住宅，应当考虑老年人的特殊需要，配套设计、建立老年人活动场所等为老年人服务的设施。
主语或事项与履行记录
-/
def check_d526e8aaf9ea_19 : Rule :=
  ⟨"新建或者改造城镇公共设施、居民区和住宅，", .subject, "应当考虑老年人的特殊需要，配套设计、建立老年人活动场所等为老年人服务的设施"⟩
theorem rule_d526e8aaf9ea_19 (e : Evidence) :
    review check_d526e8aaf9ea_19 e = .supports ↔ e.scope check_d526e8aaf9ea_19.lead = .yes ∧
      e.subject check_d526e8aaf9ea_19.lead = .yes ∧ frameMatches check_d526e8aaf9ea_19 e = .yes ∧ e.excepted = .no ∧
      found check_d526e8aaf9ea_19 e true = true ∧ found check_d526e8aaf9ea_19 e false = false :=
  support_iff check_d526e8aaf9ea_19 e
example : tests check_d526e8aaf9ea_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十五条（节选）　各级人民政府对水土流失严重、有沙化趋势、需要改善生态环境的已垦草原，应当有计划、有步骤地退耕还草。
主语或事项与履行记录
-/
def check_8d22e6f31869_35 : Rule :=
  ⟨"各级人民政府对水土流失严重、有沙化趋势、需要改善生态环境的已垦草原，", .subject, "应当有计划、有步骤地退耕还草"⟩
theorem rule_8d22e6f31869_35 (e : Evidence) :
    review check_8d22e6f31869_35 e = .supports ↔ e.scope check_8d22e6f31869_35.lead = .yes ∧
      e.subject check_8d22e6f31869_35.lead = .yes ∧ frameMatches check_8d22e6f31869_35 e = .yes ∧ e.excepted = .no ∧
      found check_8d22e6f31869_35 e true = true ∧ found check_8d22e6f31869_35 e false = false :=
  support_iff check_8d22e6f31869_35 e
example : tests check_8d22e6f31869_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第六条（节选）　编制国民经济和社会发展总体规划、城市规划及重大建设项目的布局，应当有防洪排涝等专项规划或者进行专项论证。
主语或事项与履行记录
-/
def check_ccf0a55f88fc_6 : Rule :=
  ⟨"编制国民经济和社会发展总体规划、城市规划及重大建设项目的布局，", .subject, "应当有防洪排涝等专项规划或者进行专项论证"⟩
theorem rule_ccf0a55f88fc_6 (e : Evidence) :
    review check_ccf0a55f88fc_6 e = .supports ↔ e.scope check_ccf0a55f88fc_6.lead = .yes ∧
      e.subject check_ccf0a55f88fc_6.lead = .yes ∧ frameMatches check_ccf0a55f88fc_6 e = .yes ∧ e.excepted = .no ∧
      found check_ccf0a55f88fc_6 e true = true ∧ found check_ccf0a55f88fc_6 e false = false :=
  support_iff check_ccf0a55f88fc_6 e
example : tests check_ccf0a55f88fc_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十三条（节选）　县级以上人民政府编制的土地利用总体规划、城乡规划，应当有防震减灾的相关内容。
主语或事项与履行记录
-/
def check_c8a4fd7ea7a5_13 : Rule :=
  ⟨"县级以上人民政府编制的土地利用总体规划、城乡规划，", .subject, "应当有防震减灾的相关内容"⟩
theorem rule_c8a4fd7ea7a5_13 (e : Evidence) :
    review check_c8a4fd7ea7a5_13 e = .supports ↔ e.scope check_c8a4fd7ea7a5_13.lead = .yes ∧
      e.subject check_c8a4fd7ea7a5_13.lead = .yes ∧ frameMatches check_c8a4fd7ea7a5_13 e = .yes ∧ e.excepted = .no ∧
      found check_c8a4fd7ea7a5_13 e true = true ∧ found check_c8a4fd7ea7a5_13 e false = false :=
  support_iff check_c8a4fd7ea7a5_13 e
example : tests check_c8a4fd7ea7a5_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十条（节选）　生态空间内的用途转换，应当有利于增强森林、草原、河流、湖泊、湿地、冰川、荒漠等生态系统的生态功能。
主语或事项与履行记录
-/
def check_ded72bf6e466_10 : Rule :=
  ⟨"生态空间内的用途转换，", .subject, "应当有利于增强森林、草原、河流、湖泊、湿地、冰川、荒漠等生态系统的生态功能"⟩
theorem rule_ded72bf6e466_10 (e : Evidence) :
    review check_ded72bf6e466_10 e = .supports ↔ e.scope check_ded72bf6e466_10.lead = .yes ∧
      e.subject check_ded72bf6e466_10.lead = .yes ∧ frameMatches check_ded72bf6e466_10 e = .yes ∧ e.excepted = .no ∧
      found check_ded72bf6e466_10 e true = true ∧ found check_ded72bf6e466_10 e false = false :=
  support_iff check_ded72bf6e466_10 e
example : tests check_ded72bf6e466_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第五条（节选）　自治区非物质文化遗产的保护，应当注重其真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展。
主语或事项与履行记录
-/
def check_2f78473c90f6_5 : Rule :=
  ⟨"自治区非物质文化遗产的保护，", .subject, "应当注重其真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展"⟩
theorem rule_2f78473c90f6_5 (e : Evidence) :
    review check_2f78473c90f6_5 e = .supports ↔ e.scope check_2f78473c90f6_5.lead = .yes ∧
      e.subject check_2f78473c90f6_5.lead = .yes ∧ frameMatches check_2f78473c90f6_5 e = .yes ∧ e.excepted = .no ∧
      found check_2f78473c90f6_5 e true = true ∧ found check_2f78473c90f6_5 e false = false :=
  support_iff check_2f78473c90f6_5 e
example : tests check_2f78473c90f6_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十五条（节选）　县级以上人民政府有关部门管理的公益性城市公园、公共博物馆、纪念馆和爱国主义教育示范基地，应当向社会免费开放。
主语或事项与履行记录
-/
def check_88912db05c36_65 : Rule :=
  ⟨"县级以上人民政府有关部门管理的公益性城市公园、公共博物馆、纪念馆和爱国主义教育示范基地，", .subject, "应当向社会免费开放"⟩
theorem rule_88912db05c36_65 (e : Evidence) :
    review check_88912db05c36_65 e = .supports ↔ e.scope check_88912db05c36_65.lead = .yes ∧
      e.subject check_88912db05c36_65.lead = .yes ∧ frameMatches check_88912db05c36_65 e = .yes ∧ e.excepted = .no ∧
      found check_88912db05c36_65 e true = true ∧ found check_88912db05c36_65 e false = false :=
  support_iff check_88912db05c36_65 e
example : tests check_88912db05c36_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十四条（节选）　对迁出本村的村民、已死亡的村民和依法被剥夺政治权利的人，应当从选民名单上除名。
主语或事项与履行记录
-/
def check_86caae73d734_14 : Rule :=
  ⟨"对迁出本村的村民、已死亡的村民和依法被剥夺政治权利的人，", .subject, "应当从选民名单上除名"⟩
theorem rule_86caae73d734_14 (e : Evidence) :
    review check_86caae73d734_14 e = .supports ↔ e.scope check_86caae73d734_14.lead = .yes ∧
      e.subject check_86caae73d734_14.lead = .yes ∧ frameMatches check_86caae73d734_14 e = .yes ∧ e.excepted = .no ∧
      found check_86caae73d734_14 e true = true ∧ found check_86caae73d734_14 e false = false :=
  support_iff check_86caae73d734_14 e
example : tests check_86caae73d734_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三条（节选）　民族团结进步模范区创建必须毫不动摇地坚持铸牢中华民族共同体意识这条主线。
主语或事项与履行记录
-/
def check_a8e2555458c8_3 : Rule :=
  ⟨"民族团结进步模范区创建", .subject, "必须毫不动摇地坚持铸牢中华民族共同体意识这条主线"⟩
theorem rule_a8e2555458c8_3 (e : Evidence) :
    review check_a8e2555458c8_3 e = .supports ↔ e.scope check_a8e2555458c8_3.lead = .yes ∧
      e.subject check_a8e2555458c8_3.lead = .yes ∧ frameMatches check_a8e2555458c8_3 e = .yes ∧ e.excepted = .no ∧
      found check_a8e2555458c8_3 e true = true ∧ found check_a8e2555458c8_3 e false = false :=
  support_iff check_a8e2555458c8_3 e
example : tests check_a8e2555458c8_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十九条（节选）　各类媒体应当创新传播方式，丰富传播内容，拓宽传播渠道，讲好中华民族共同体故事。
主语或事项与履行记录
-/
def check_a8e2555458c8_29 : Rule :=
  ⟨"各类媒体", .subject, "应当创新传播方式，丰富传播内容，拓宽传播渠道，讲好中华民族共同体故事"⟩
theorem rule_a8e2555458c8_29 (e : Evidence) :
    review check_a8e2555458c8_29 e = .supports ↔ e.scope check_a8e2555458c8_29.lead = .yes ∧
      e.subject check_a8e2555458c8_29.lead = .yes ∧ frameMatches check_a8e2555458c8_29 e = .yes ∧ e.excepted = .no ∧
      found check_a8e2555458c8_29 e true = true ∧ found check_a8e2555458c8_29 e false = false :=
  support_iff check_a8e2555458c8_29 e
example : tests check_a8e2555458c8_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三十二条（节选）　家庭应当注重家庭教育和家风培育，以民族团结进步理念相互教育、相互影响、相互促进，发挥家庭在民族团结进步模范区创建中的积极作用。
主语或事项与履行记录
-/
def check_a8e2555458c8_32 : Rule :=
  ⟨"家庭", .subject, "应当注重家庭教育和家风培育，以民族团结进步理念相互教育、相互影响、相互促进，发挥家庭在民族团结进步模范区创建中的积极作用"⟩
theorem rule_a8e2555458c8_32 (e : Evidence) :
    review check_a8e2555458c8_32 e = .supports ↔ e.scope check_a8e2555458c8_32.lead = .yes ∧
      e.subject check_a8e2555458c8_32.lead = .yes ∧ frameMatches check_a8e2555458c8_32 e = .yes ∧ e.excepted = .no ∧
      found check_a8e2555458c8_32 e true = true ∧ found check_a8e2555458c8_32 e false = false :=
  support_iff check_a8e2555458c8_32 e
example : tests check_a8e2555458c8_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第二十四条（节选）　气候资源开发利用项目，应当依据气候资源区划，科学合理利用气候资源，避免盲目建设。
主语或事项与履行记录
-/
def check_94a51d5fa0e1_24 : Rule :=
  ⟨"气候资源开发利用项目，", .subject, "应当依据气候资源区划，科学合理利用气候资源，避免盲目建设"⟩
theorem rule_94a51d5fa0e1_24 (e : Evidence) :
    review check_94a51d5fa0e1_24 e = .supports ↔ e.scope check_94a51d5fa0e1_24.lead = .yes ∧
      e.subject check_94a51d5fa0e1_24.lead = .yes ∧ frameMatches check_94a51d5fa0e1_24 e = .yes ∧ e.excepted = .no ∧
      found check_94a51d5fa0e1_24 e true = true ∧ found check_94a51d5fa0e1_24 e false = false :=
  support_iff check_94a51d5fa0e1_24 e
example : tests check_94a51d5fa0e1_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十三条（节选）　从事第三十二条规定的气候可行性论证，应当由国务院气象主管机构确认的具备相应论证能力的机构进行。
主语或事项与履行记录
-/
def check_94a51d5fa0e1_33 : Rule :=
  ⟨"从事第三十二条规定的气候可行性论证，", .subject, "应当由国务院气象主管机构确认的具备相应论证能力的机构进行"⟩
theorem rule_94a51d5fa0e1_33 (e : Evidence) :
    review check_94a51d5fa0e1_33 e = .supports ↔ e.scope check_94a51d5fa0e1_33.lead = .yes ∧
      e.subject check_94a51d5fa0e1_33.lead = .yes ∧ frameMatches check_94a51d5fa0e1_33 e = .yes ∧ e.excepted = .no ∧
      found check_94a51d5fa0e1_33 e true = true ∧ found check_94a51d5fa0e1_33 e false = false :=
  support_iff check_94a51d5fa0e1_33 e
example : tests check_94a51d5fa0e1_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，推进水生态治理工程建设，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_1b3607fc53e0_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，推进水生态治理工程建设，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_1b3607fc53e0_3 (e : Evidence) :
    review check_1b3607fc53e0_3 e = .supports ↔ e.scope check_1b3607fc53e0_3.lead = .yes ∧
      e.subject check_1b3607fc53e0_3.lead = .yes ∧ frameMatches check_1b3607fc53e0_3 e = .yes ∧ e.excepted = .no ∧
      found check_1b3607fc53e0_3 e true = true ∧ found check_1b3607fc53e0_3 e false = false :=
  support_iff check_1b3607fc53e0_3 e
example : tests check_1b3607fc53e0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第三条（节选）　发展测绘事业，应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，贯彻新时代党的治藏方略，为西藏长治久安和高质量发展发挥基础性作用。
主语或事项与履行记录
-/
def check_b60c080c7ac0_3 : Rule :=
  ⟨"发展测绘事业，", .subject, "应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，贯彻新时代党的治藏方略，为西藏长治久安和高质量发展发挥基础性作用"⟩
theorem rule_b60c080c7ac0_3 (e : Evidence) :
    review check_b60c080c7ac0_3 e = .supports ↔ e.scope check_b60c080c7ac0_3.lead = .yes ∧
      e.subject check_b60c080c7ac0_3.lead = .yes ∧ frameMatches check_b60c080c7ac0_3 e = .yes ∧ e.excepted = .no ∧
      found check_b60c080c7ac0_3 e true = true ∧ found check_b60c080c7ac0_3 e false = false :=
  support_iff check_b60c080c7ac0_3 e
example : tests check_b60c080c7ac0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第十二条（节选）　使用财政资金建设的永久性测量标志、卫星导航定位基准站等设施，建设单位应当委托当地有关单位或者人员负责保管，签订委托保管协议，并抄送当地乡（镇）人民政府、街道办事处和县级以上人民政府测绘地理信息主管部门。
主语或事项与履行记录
-/
def check_b60c080c7ac0_12 : Rule :=
  ⟨"使用财政资金建设的永久性测量标志、卫星导航定位基准站等设施，建设单位", .subject, "应当委托当地有关单位或者人员负责保管，签订委托保管协议，并抄送当地乡（镇）人民政府、街道办事处和县级以上人民政府测绘地理信息主管部门"⟩
theorem rule_b60c080c7ac0_12 (e : Evidence) :
    review check_b60c080c7ac0_12 e = .supports ↔ e.scope check_b60c080c7ac0_12.lead = .yes ∧
      e.subject check_b60c080c7ac0_12.lead = .yes ∧ frameMatches check_b60c080c7ac0_12 e = .yes ∧ e.excepted = .no ∧
      found check_b60c080c7ac0_12 e true = true ∧ found check_b60c080c7ac0_12 e false = false :=
  support_iff check_b60c080c7ac0_12 e
example : tests check_b60c080c7ac0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十五条（节选）　矿产储量规模适宜由地方开采的零星分散矿产资源，应当优先由符合相应资质条件的当地集体矿山企业和个体采矿者开采。
主语或事项与履行记录
-/
def check_94352a7cabee_45 : Rule :=
  ⟨"矿产储量规模适宜由地方开采的零星分散矿产资源，", .subject, "应当优先由符合相应资质条件的当地集体矿山企业和个体采矿者开采"⟩
theorem rule_94352a7cabee_45 (e : Evidence) :
    review check_94352a7cabee_45 e = .supports ↔ e.scope check_94352a7cabee_45.lead = .yes ∧
      e.subject check_94352a7cabee_45.lead = .yes ∧ frameMatches check_94352a7cabee_45 e = .yes ∧ e.excepted = .no ∧
      found check_94352a7cabee_45 e true = true ∧ found check_94352a7cabee_45 e false = false :=
  support_iff check_94352a7cabee_45 e
example : tests check_94352a7cabee_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十二条（节选）　设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，应当依法报自治区人民代表大会常务委员会批准。
主语或事项与履行记录
-/
def check_53969ad9ee78_52 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，", .subject, "应当依法报自治区人民代表大会常务委员会批准"⟩
theorem rule_53969ad9ee78_52 (e : Evidence) :
    review check_53969ad9ee78_52 e = .supports ↔ e.scope check_53969ad9ee78_52.lead = .yes ∧
      e.subject check_53969ad9ee78_52.lead = .yes ∧ frameMatches check_53969ad9ee78_52 e = .yes ∧ e.excepted = .no ∧
      found check_53969ad9ee78_52 e true = true ∧ found check_53969ad9ee78_52 e false = false :=
  support_iff check_53969ad9ee78_52 e
example : tests check_53969ad9ee78_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第七条（节选）　行政执法监督工作所需经费，应当纳入本级财政预算予以保障。
主语或事项与履行记录
-/
def check_d6e4d08b4c84_7 : Rule :=
  ⟨"行政执法监督工作所需经费，", .subject, "应当纳入本级财政预算予以保障"⟩
theorem rule_d6e4d08b4c84_7 (e : Evidence) :
    review check_d6e4d08b4c84_7 e = .supports ↔ e.scope check_d6e4d08b4c84_7.lead = .yes ∧
      e.subject check_d6e4d08b4c84_7.lead = .yes ∧ frameMatches check_d6e4d08b4c84_7 e = .yes ∧ e.excepted = .no ∧
      found check_d6e4d08b4c84_7 e true = true ∧ found check_d6e4d08b4c84_7 e false = false :=
  support_iff check_d6e4d08b4c84_7 e
example : tests check_d6e4d08b4c84_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第三十四条（节选）　行政执法机关作出补正或者改正，应当采用书面形式。
主语或事项与履行记录
-/
def check_d6e4d08b4c84_34 : Rule :=
  ⟨"行政执法机关作出补正或者改正，", .subject, "应当采用书面形式"⟩
theorem rule_d6e4d08b4c84_34 (e : Evidence) :
    review check_d6e4d08b4c84_34 e = .supports ↔ e.scope check_d6e4d08b4c84_34.lead = .yes ∧
      e.subject check_d6e4d08b4c84_34.lead = .yes ∧ frameMatches check_d6e4d08b4c84_34 e = .yes ∧ e.excepted = .no ∧
      found check_d6e4d08b4c84_34 e true = true ∧ found check_d6e4d08b4c84_34 e false = false :=
  support_iff check_d6e4d08b4c84_34 e
example : tests check_d6e4d08b4c84_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十四条（节选）　决算草案及其报告，应当真实、准确、完整反映预算执行结果。
主语或事项与履行记录
-/
def check_fff913ea8e78_34 : Rule :=
  ⟨"决算草案及其报告，", .subject, "应当真实、准确、完整反映预算执行结果"⟩
theorem rule_fff913ea8e78_34 (e : Evidence) :
    review check_fff913ea8e78_34 e = .supports ↔ e.scope check_fff913ea8e78_34.lead = .yes ∧
      e.subject check_fff913ea8e78_34.lead = .yes ∧ frameMatches check_fff913ea8e78_34 e = .yes ∧ e.excepted = .no ∧
      found check_fff913ea8e78_34 e true = true ∧ found check_fff913ea8e78_34 e false = false :=
  support_iff check_fff913ea8e78_34 e
example : tests check_fff913ea8e78_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
