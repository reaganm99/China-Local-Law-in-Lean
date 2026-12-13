import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十三条（节选）　自贸试验区应当拓展服务外包、软件开发、工业设计、信息管理等服务贸易新领域，搭建服务贸易公共服务平台。
主语或事项与履行记录
-/
def check_15853e7aa7af_33 : Rule :=
  ⟨"自贸试验区", .subject, "应当拓展服务外包、软件开发、工业设计、信息管理等服务贸易新领域，搭建服务贸易公共服务平台"⟩
theorem rule_15853e7aa7af_33 (e : Evidence) :
    review check_15853e7aa7af_33 e = .supports ↔ e.scope check_15853e7aa7af_33.lead = .yes ∧
      e.subject check_15853e7aa7af_33.lead = .yes ∧ frameMatches check_15853e7aa7af_33 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_33 e true = true ∧ found check_15853e7aa7af_33 e false = false :=
  support_iff check_15853e7aa7af_33 e
example : tests check_15853e7aa7af_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十九条（节选）　自贸试验区应当扩大对港澳航运业开放，建设粤港澳航运服务示范区，推动粤港澳航运物流服务自由化。
主语或事项与履行记录
-/
def check_15853e7aa7af_49 : Rule :=
  ⟨"自贸试验区", .subject, "应当扩大对港澳航运业开放，建设粤港澳航运服务示范区，推动粤港澳航运物流服务自由化"⟩
theorem rule_15853e7aa7af_49 (e : Evidence) :
    review check_15853e7aa7af_49 e = .supports ↔ e.scope check_15853e7aa7af_49.lead = .yes ∧
      e.subject check_15853e7aa7af_49.lead = .yes ∧ frameMatches check_15853e7aa7af_49 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_49 e true = true ∧ found check_15853e7aa7af_49 e false = false :=
  support_iff check_15853e7aa7af_49 e
example : tests check_15853e7aa7af_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十条（节选）　自贸试验区应当建立与粤港澳商贸、科技、旅游、物流、信息等服务贸易自由化相适应的金融服务体系。
主语或事项与履行记录
-/
def check_15853e7aa7af_50 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立与粤港澳商贸、科技、旅游、物流、信息等服务贸易自由化相适应的金融服务体系"⟩
theorem rule_15853e7aa7af_50 (e : Evidence) :
    review check_15853e7aa7af_50 e = .supports ↔ e.scope check_15853e7aa7af_50.lead = .yes ∧
      e.subject check_15853e7aa7af_50.lead = .yes ∧ frameMatches check_15853e7aa7af_50 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_50 e true = true ∧ found check_15853e7aa7af_50 e false = false :=
  support_iff check_15853e7aa7af_50 e
example : tests check_15853e7aa7af_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十三条（节选）　自贸试验区应当发展与港澳地区保险服务贸易，探索与港澳地区保险产品互认、资金互通、市场互联的机制。
主语或事项与履行记录
-/
def check_15853e7aa7af_53 : Rule :=
  ⟨"自贸试验区", .subject, "应当发展与港澳地区保险服务贸易，探索与港澳地区保险产品互认、资金互通、市场互联的机制"⟩
theorem rule_15853e7aa7af_53 (e : Evidence) :
    review check_15853e7aa7af_53 e = .supports ↔ e.scope check_15853e7aa7af_53.lead = .yes ∧
      e.subject check_15853e7aa7af_53.lead = .yes ∧ frameMatches check_15853e7aa7af_53 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_53 e true = true ∧ found check_15853e7aa7af_53 e false = false :=
  support_iff check_15853e7aa7af_53 e
example : tests check_15853e7aa7af_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十四条（节选）　自贸试验区应当加强与港澳在项目对接、投资拓展、信息交流、人才培训等方面的合作，共同到境外开展基础设施建设和能源资源开发。
主语或事项与履行记录
-/
def check_15853e7aa7af_54 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与港澳在项目对接、投资拓展、信息交流、人才培训等方面的合作，共同到境外开展基础设施建设和能源资源开发"⟩
theorem rule_15853e7aa7af_54 (e : Evidence) :
    review check_15853e7aa7af_54 e = .supports ↔ e.scope check_15853e7aa7af_54.lead = .yes ∧
      e.subject check_15853e7aa7af_54.lead = .yes ∧ frameMatches check_15853e7aa7af_54 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_54 e true = true ∧ found check_15853e7aa7af_54 e false = false :=
  support_iff check_15853e7aa7af_54 e
example : tests check_15853e7aa7af_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十五条（节选）　自贸试验区应当积极借鉴在市场运行规则、管理模式等方面的国际通行规则和国际惯例，营造国际化、市场化、法治化营商环境。
主语或事项与履行记录
-/
def check_15853e7aa7af_75 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极借鉴在市场运行规则、管理模式等方面的国际通行规则和国际惯例，营造国际化、市场化、法治化营商环境"⟩
theorem rule_15853e7aa7af_75 (e : Evidence) :
    review check_15853e7aa7af_75 e = .supports ↔ e.scope check_15853e7aa7af_75.lead = .yes ∧
      e.subject check_15853e7aa7af_75.lead = .yes ∧ frameMatches check_15853e7aa7af_75 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_75 e true = true ∧ found check_15853e7aa7af_75 e false = false :=
  support_iff check_15853e7aa7af_75 e
example : tests check_15853e7aa7af_75 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第十六条（节选）　施教机构从事继续教育活动，应当有与继续教育项目相适应的教学场所、设施、设备和与继续教育任务相适应的教学、管理人员。
主语或事项与履行记录
-/
def check_b2edb1bc5388_16 : Rule :=
  ⟨"施教机构从事继续教育活动，", .subject, "应当有与继续教育项目相适应的教学场所、设施、设备和与继续教育任务相适应的教学、管理人员"⟩
theorem rule_b2edb1bc5388_16 (e : Evidence) :
    review check_b2edb1bc5388_16 e = .supports ↔ e.scope check_b2edb1bc5388_16.lead = .yes ∧
      e.subject check_b2edb1bc5388_16.lead = .yes ∧ frameMatches check_b2edb1bc5388_16 e = .yes ∧ e.excepted = .no ∧
      found check_b2edb1bc5388_16 e true = true ∧ found check_b2edb1bc5388_16 e false = false :=
  support_iff check_b2edb1bc5388_16 e
example : tests check_b2edb1bc5388_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十九条（节选）　专利行政部门办理专利侵权纠纷案件，应当指定三名以上单数承办人员处理该专利侵权纠纷案件。
主语或事项与履行记录
-/
def check_507b1c70ffe5_29 : Rule :=
  ⟨"专利行政部门办理专利侵权纠纷案件，", .subject, "应当指定三名以上单数承办人员处理该专利侵权纠纷案件"⟩
theorem rule_507b1c70ffe5_29 (e : Evidence) :
    review check_507b1c70ffe5_29 e = .supports ↔ e.scope check_507b1c70ffe5_29.lead = .yes ∧
      e.subject check_507b1c70ffe5_29.lead = .yes ∧ frameMatches check_507b1c70ffe5_29 e = .yes ∧ e.excepted = .no ∧
      found check_507b1c70ffe5_29 e true = true ∧ found check_507b1c70ffe5_29 e false = false :=
  support_iff check_507b1c70ffe5_29 e
example : tests check_507b1c70ffe5_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十八条（节选）　专利行政部门对查获的假冒专利产品和标识应当予以销毁。
主语或事项与履行记录
-/
def check_507b1c70ffe5_38 : Rule :=
  ⟨"专利行政部门对查获的假冒专利产品和标识", .subject, "应当予以销毁"⟩
theorem rule_507b1c70ffe5_38 (e : Evidence) :
    review check_507b1c70ffe5_38 e = .supports ↔ e.scope check_507b1c70ffe5_38.lead = .yes ∧
      e.subject check_507b1c70ffe5_38.lead = .yes ∧ frameMatches check_507b1c70ffe5_38 e = .yes ∧ e.excepted = .no ∧
      found check_507b1c70ffe5_38 e true = true ∧ found check_507b1c70ffe5_38 e false = false :=
  support_iff check_507b1c70ffe5_38 e
example : tests check_507b1c70ffe5_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第五条（节选）　开发、利用、节约、保护水资源和防治水害，应当按照流域、区域统一制定规划。
主语或事项与履行记录
-/
def check_7ddfa9096da2_5 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，", .subject, "应当按照流域、区域统一制定规划"⟩
theorem rule_7ddfa9096da2_5 (e : Evidence) :
    review check_7ddfa9096da2_5 e = .supports ↔ e.scope check_7ddfa9096da2_5.lead = .yes ∧
      e.subject check_7ddfa9096da2_5.lead = .yes ∧ frameMatches check_7ddfa9096da2_5 e = .yes ∧ e.excepted = .no ∧
      found check_7ddfa9096da2_5 e true = true ∧ found check_7ddfa9096da2_5 e false = false :=
  support_iff check_7ddfa9096da2_5 e
example : tests check_7ddfa9096da2_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三条（节选）　乡镇人民代表大会应当坚持党的领导，围绕中心、服务大局，坚持民主集中制，从实际出发，依法行使职权，维护本地区广大人民群众根本利益。
主语或事项与履行记录
-/
def check_771f7932214d_3 : Rule :=
  ⟨"乡镇人民代表大会", .subject, "应当坚持党的领导，围绕中心、服务大局，坚持民主集中制，从实际出发，依法行使职权，维护本地区广大人民群众根本利益"⟩
theorem rule_771f7932214d_3 (e : Evidence) :
    review check_771f7932214d_3 e = .supports ↔ e.scope check_771f7932214d_3.lead = .yes ∧
      e.subject check_771f7932214d_3.lead = .yes ∧ frameMatches check_771f7932214d_3 e = .yes ∧ e.excepted = .no ∧
      found check_771f7932214d_3 e true = true ∧ found check_771f7932214d_3 e false = false :=
  support_iff check_771f7932214d_3 e
example : tests check_771f7932214d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第二十二条（节选）　人才引进应当以经济社会发展需求为导向，优先引进高层次创新型科技人才和紧缺急需人才。
主语或事项与履行记录
-/
def check_e065a9c9c60c_22 : Rule :=
  ⟨"人才引进", .subject, "应当以经济社会发展需求为导向，优先引进高层次创新型科技人才和紧缺急需人才"⟩
theorem rule_e065a9c9c60c_22 (e : Evidence) :
    review check_e065a9c9c60c_22 e = .supports ↔ e.scope check_e065a9c9c60c_22.lead = .yes ∧
      e.subject check_e065a9c9c60c_22.lead = .yes ∧ frameMatches check_e065a9c9c60c_22 e = .yes ∧ e.excepted = .no ∧
      found check_e065a9c9c60c_22 e true = true ∧ found check_e065a9c9c60c_22 e false = false :=
  support_iff check_e065a9c9c60c_22 e
example : tests check_e065a9c9c60c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十七条（节选）　常务委员会组成人员在全体会议、联组会议和分组会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_b244498400a5_47 : Rule :=
  ⟨"常务委员会组成人员在全体会议、联组会议和分组会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_b244498400a5_47 (e : Evidence) :
    review check_b244498400a5_47 e = .supports ↔ e.scope check_b244498400a5_47.lead = .yes ∧
      e.subject check_b244498400a5_47.lead = .yes ∧ frameMatches check_b244498400a5_47 e = .yes ∧ e.excepted = .no ∧
      found check_b244498400a5_47 e true = true ∧ found check_b244498400a5_47 e false = false :=
  support_iff check_b244498400a5_47 e
example : tests check_b244498400a5_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十七条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_716516e12e56_57 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_716516e12e56_57 (e : Evidence) :
    review check_716516e12e56_57 e = .supports ↔ e.scope check_716516e12e56_57.lead = .yes ∧
      e.subject check_716516e12e56_57.lead = .yes ∧ frameMatches check_716516e12e56_57 e = .yes ∧ e.excepted = .no ∧
      found check_716516e12e56_57 e true = true ∧ found check_716516e12e56_57 e false = false :=
  support_iff check_716516e12e56_57 e
example : tests check_716516e12e56_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十二条（节选）　国家机关、社会团体、学校、企业事业组织和个人兴办体育设施，应当向所在地体育行政部门办理备案手续。
主语或事项与履行记录
-/
def check_0000635c91b0_12 : Rule :=
  ⟨"国家机关、社会团体、学校、企业事业组织和个人兴办体育设施，", .subject, "应当向所在地体育行政部门办理备案手续"⟩
theorem rule_0000635c91b0_12 (e : Evidence) :
    review check_0000635c91b0_12 e = .supports ↔ e.scope check_0000635c91b0_12.lead = .yes ∧
      e.subject check_0000635c91b0_12.lead = .yes ∧ frameMatches check_0000635c91b0_12 e = .yes ∧ e.excepted = .no ∧
      found check_0000635c91b0_12 e true = true ∧ found check_0000635c91b0_12 e false = false :=
  support_iff check_0000635c91b0_12 e
example : tests check_0000635c91b0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第十二条（节选）　省、地级以上市人民政府及有关部门应当培育发展海洋新兴产业，推动海洋传统产业提质增效，拓展提升海洋服务业，推进海洋产业数字化、智能化转型，以龙头企业为引领培育壮大海洋产业链，打造海洋特色品牌，构建具有国际竞争力的现代海洋产业体系。
主语或事项与履行记录
-/
def check_16d08a6506ba_12 : Rule :=
  ⟨"省、地级以上市人民政府及有关部门", .subject, "应当培育发展海洋新兴产业，推动海洋传统产业提质增效，拓展提升海洋服务业，推进海洋产业数字化、智能化转型，以龙头企业为引领培育壮大海洋产业链，打造海洋特色品牌，构建具有国际竞争力的现代海洋产业体系"⟩
theorem rule_16d08a6506ba_12 (e : Evidence) :
    review check_16d08a6506ba_12 e = .supports ↔ e.scope check_16d08a6506ba_12.lead = .yes ∧
      e.subject check_16d08a6506ba_12.lead = .yes ∧ frameMatches check_16d08a6506ba_12 e = .yes ∧ e.excepted = .no ∧
      found check_16d08a6506ba_12 e true = true ∧ found check_16d08a6506ba_12 e false = false :=
  support_iff check_16d08a6506ba_12 e
example : tests check_16d08a6506ba_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第十九条（节选）　省人民政府相关主管部门管理的产业类和创新类发展专项资金在同等条件下应当倾斜支持革命老区。
主语或事项与履行记录
-/
def check_559d4d0ca74f_19 : Rule :=
  ⟨"省人民政府相关主管部门管理的产业类和创新类发展专项资金在同等条件下", .subject, "应当倾斜支持革命老区"⟩
theorem rule_559d4d0ca74f_19 (e : Evidence) :
    review check_559d4d0ca74f_19 e = .supports ↔ e.scope check_559d4d0ca74f_19.lead = .yes ∧
      e.subject check_559d4d0ca74f_19.lead = .yes ∧ frameMatches check_559d4d0ca74f_19 e = .yes ∧ e.excepted = .no ∧
      found check_559d4d0ca74f_19 e true = true ∧ found check_559d4d0ca74f_19 e false = false :=
  support_iff check_559d4d0ca74f_19 e
example : tests check_559d4d0ca74f_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三十九条（节选）　县级以上人民政府测绘地理信息、交通运输等主管部门制作城乡地图、建设公共交通站台以及相应报站系统、设置道路交通标志和道路标牌、开发公众服务平台等，应当将公共文化设施分布情况或者相关信息列入其中。
主语或事项与履行记录
-/
def check_984b277318d8_39 : Rule :=
  ⟨"县级以上人民政府测绘地理信息、交通运输等主管部门制作城乡地图、建设公共交通站台以及相应报站系统、设置道路交通标志和道路标牌、开发公众服务平台等，", .subject, "应当将公共文化设施分布情况或者相关信息列入其中"⟩
theorem rule_984b277318d8_39 (e : Evidence) :
    review check_984b277318d8_39 e = .supports ↔ e.scope check_984b277318d8_39.lead = .yes ∧
      e.subject check_984b277318d8_39.lead = .yes ∧ frameMatches check_984b277318d8_39 e = .yes ∧ e.excepted = .no ∧
      found check_984b277318d8_39 e true = true ∧ found check_984b277318d8_39 e false = false :=
  support_iff check_984b277318d8_39 e
example : tests check_984b277318d8_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十三条（节选）　依照本条例发放牌证收取工本费，应当严格执行国家和省规定的收费项目和标准。
主语或事项与履行记录
-/
def check_4180d4cc159d_23 : Rule :=
  ⟨"依照本条例发放牌证收取工本费，", .subject, "应当严格执行国家和省规定的收费项目和标准"⟩
theorem rule_4180d4cc159d_23 (e : Evidence) :
    review check_4180d4cc159d_23 e = .supports ↔ e.scope check_4180d4cc159d_23.lead = .yes ∧
      e.subject check_4180d4cc159d_23.lead = .yes ∧ frameMatches check_4180d4cc159d_23 e = .yes ∧ e.excepted = .no ∧
      found check_4180d4cc159d_23 e true = true ∧ found check_4180d4cc159d_23 e false = false :=
  support_iff check_4180d4cc159d_23 e
example : tests check_4180d4cc159d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第十五条（节选）　实习、见习人员管理台账应当至少保存至实习、见习结束后两年。
主语或事项与履行记录
-/
def check_65bb8addd3c0_15 : Rule :=
  ⟨"实习、见习人员管理台账", .subject, "应当至少保存至实习、见习结束后两年"⟩
theorem rule_65bb8addd3c0_15 (e : Evidence) :
    review check_65bb8addd3c0_15 e = .supports ↔ e.scope check_65bb8addd3c0_15.lead = .yes ∧
      e.subject check_65bb8addd3c0_15.lead = .yes ∧ frameMatches check_65bb8addd3c0_15 e = .yes ∧ e.excepted = .no ∧
      found check_65bb8addd3c0_15 e true = true ∧ found check_65bb8addd3c0_15 e false = false :=
  support_iff check_65bb8addd3c0_15 e
example : tests check_65bb8addd3c0_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第十三条（节选）　司法鉴定机构负责人应当由本机构司法鉴定人担任。
主语或事项与履行记录
-/
def check_30a0141263f9_13 : Rule :=
  ⟨"司法鉴定机构负责人", .subject, "应当由本机构司法鉴定人担任"⟩
theorem rule_30a0141263f9_13 (e : Evidence) :
    review check_30a0141263f9_13 e = .supports ↔ e.scope check_30a0141263f9_13.lead = .yes ∧
      e.subject check_30a0141263f9_13.lead = .yes ∧ frameMatches check_30a0141263f9_13 e = .yes ∧ e.excepted = .no ∧
      found check_30a0141263f9_13 e true = true ∧ found check_30a0141263f9_13 e false = false :=
  support_iff check_30a0141263f9_13 e
example : tests check_30a0141263f9_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十四条（节选）　人大常委会讨论、决定重大事项，应当重点加强合法性审查，确保不与宪法、法律、法规和上级人大及其常委会决定决议相抵触，维护法制统一。
主语或事项与履行记录
-/
def check_5feec32a7dcd_14 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", .subject, "应当重点加强合法性审查，确保不与宪法、法律、法规和上级人大及其常委会决定决议相抵触，维护法制统一"⟩
theorem rule_5feec32a7dcd_14 (e : Evidence) :
    review check_5feec32a7dcd_14 e = .supports ↔ e.scope check_5feec32a7dcd_14.lead = .yes ∧
      e.subject check_5feec32a7dcd_14.lead = .yes ∧ frameMatches check_5feec32a7dcd_14 e = .yes ∧ e.excepted = .no ∧
      found check_5feec32a7dcd_14 e true = true ∧ found check_5feec32a7dcd_14 e false = false :=
  support_iff check_5feec32a7dcd_14 e
example : tests check_5feec32a7dcd_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十九条（节选）　选区划分应当方便选民参加选举活动和了解代表候选人，方便代表联系选民和选民对代表的监督。
主语或事项与履行记录
-/
def check_de57a38d7235_19 : Rule :=
  ⟨"选区划分", .subject, "应当方便选民参加选举活动和了解代表候选人，方便代表联系选民和选民对代表的监督"⟩
theorem rule_de57a38d7235_19 (e : Evidence) :
    review check_de57a38d7235_19 e = .supports ↔ e.scope check_de57a38d7235_19.lead = .yes ∧
      e.subject check_de57a38d7235_19.lead = .yes ∧ frameMatches check_de57a38d7235_19 e = .yes ∧ e.excepted = .no ∧
      found check_de57a38d7235_19 e true = true ∧ found check_de57a38d7235_19 e false = false :=
  support_iff check_de57a38d7235_19 e
example : tests check_de57a38d7235_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十五条（节选）　罢免案应当写明罢免的对象和理由。
主语或事项与履行记录
-/
def check_de57a38d7235_55 : Rule :=
  ⟨"罢免案", .subject, "应当写明罢免的对象和理由"⟩
theorem rule_de57a38d7235_55 (e : Evidence) :
    review check_de57a38d7235_55 e = .supports ↔ e.scope check_de57a38d7235_55.lead = .yes ∧
      e.subject check_de57a38d7235_55.lead = .yes ∧ frameMatches check_de57a38d7235_55 e = .yes ∧ e.excepted = .no ∧
      found check_de57a38d7235_55 e true = true ∧ found check_de57a38d7235_55 e false = false :=
  support_iff check_de57a38d7235_55 e
example : tests check_de57a38d7235_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第七条（节选）　因城市建设需要拆除与人民群众生活密切相关的粮油、肉菜、副食品市场，应当按规划给予复建或者就近重建。
主语或事项与履行记录
-/
def check_a240eddbb710_7 : Rule :=
  ⟨"因城市建设需要拆除与人民群众生活密切相关的粮油、肉菜、副食品市场，", .subject, "应当按规划给予复建或者就近重建"⟩
theorem rule_a240eddbb710_7 (e : Evidence) :
    review check_a240eddbb710_7 e = .supports ↔ e.scope check_a240eddbb710_7.lead = .yes ∧
      e.subject check_a240eddbb710_7.lead = .yes ∧ frameMatches check_a240eddbb710_7 e = .yes ∧ e.excepted = .no ∧
      found check_a240eddbb710_7 e true = true ∧ found check_a240eddbb710_7 e false = false :=
  support_iff check_a240eddbb710_7 e
example : tests check_a240eddbb710_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第四条（节选）　人民政府调处土地权属纠纷，必须坚持以事实为依据，以法律为准绳，尊重历史，照顾现实，充分协商，妥善调处。
主语或事项与履行记录
-/
def check_b7e614c390f1_4 : Rule :=
  ⟨"人民政府调处土地权属纠纷，", .subject, "必须坚持以事实为依据，以法律为准绳，尊重历史，照顾现实，充分协商，妥善调处"⟩
theorem rule_b7e614c390f1_4 (e : Evidence) :
    review check_b7e614c390f1_4 e = .supports ↔ e.scope check_b7e614c390f1_4.lead = .yes ∧
      e.subject check_b7e614c390f1_4.lead = .yes ∧ frameMatches check_b7e614c390f1_4 e = .yes ∧ e.excepted = .no ∧
      found check_b7e614c390f1_4 e true = true ∧ found check_b7e614c390f1_4 e false = false :=
  support_iff check_b7e614c390f1_4 e
example : tests check_b7e614c390f1_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十九条（节选）　国有土地使用权需要分割转让的，原规划条件或者经批准的修建性详细规划、建设工程设计方案总平面图确定的道路、广场、公共绿地、市政公用设施、公共服务设施等建设项目，应当在分割转让合同中明确各受让方的实施责任。
前件与履行记录
-/
def check_af315c3996bd_39 : Rule :=
  ⟨"国有土地使用权需要分割转让的，原规划条件或者经批准的修建性详细规划、建设工程设计方案总平面图确定的道路、广场、公共绿地、市政公用设施、公共服务设施等建设项目，", .condition, "应当在分割转让合同中明确各受让方的实施责任"⟩
theorem rule_af315c3996bd_39 (e : Evidence) :
    review check_af315c3996bd_39 e = .supports ↔ e.scope check_af315c3996bd_39.lead = .yes ∧
      e.subject check_af315c3996bd_39.lead = .yes ∧ frameMatches check_af315c3996bd_39 e = .yes ∧ e.excepted = .no ∧
      found check_af315c3996bd_39 e true = true ∧ found check_af315c3996bd_39 e false = false :=
  support_iff check_af315c3996bd_39 e
example : tests check_af315c3996bd_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第七条（节选）　各级人民政府及其教育行政部门、有关部门和学校应当采取措施，提高教师队伍的学历层次，逐步使高等学校教师具有硕士研究生学历或者博士研究生学历，高级中学、中等职业技术学校教师具有大学本科或者研究生学历，初级中学教师具有大学本科学历，小学教师具有大学专科以上学历，幼儿园教师具有幼儿师范学校毕业及其以上学历。
主语或事项与履行记录
-/
def check_af53c6979373_7 : Rule :=
  ⟨"各级人民政府及其教育行政部门、有关部门和学校", .subject, "应当采取措施，提高教师队伍的学历层次，逐步使高等学校教师具有硕士研究生学历或者博士研究生学历，高级中学、中等职业技术学校教师具有大学本科或者研究生学历，初级中学教师具有大学本科学历，小学教师具有大学专科以上学历，幼儿园教师具有幼儿师范学校毕业及其以上学历"⟩
theorem rule_af53c6979373_7 (e : Evidence) :
    review check_af53c6979373_7 e = .supports ↔ e.scope check_af53c6979373_7.lead = .yes ∧
      e.subject check_af53c6979373_7.lead = .yes ∧ frameMatches check_af53c6979373_7 e = .yes ∧ e.excepted = .no ∧
      found check_af53c6979373_7 e true = true ∧ found check_af53c6979373_7 e false = false :=
  support_iff check_af53c6979373_7 e
set_option maxRecDepth 4096 in
example : tests check_af53c6979373_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十三条（节选）　地级以上市残疾人联合会应当举办集中安排残疾人就业的单位，承接由政府及其有关部门确定的适合残疾人生产、经营的产品和服务。
主语或事项与履行记录
-/
def check_effc2d126e0f_43 : Rule :=
  ⟨"地级以上市残疾人联合会", .subject, "应当举办集中安排残疾人就业的单位，承接由政府及其有关部门确定的适合残疾人生产、经营的产品和服务"⟩
theorem rule_effc2d126e0f_43 (e : Evidence) :
    review check_effc2d126e0f_43 e = .supports ↔ e.scope check_effc2d126e0f_43.lead = .yes ∧
      e.subject check_effc2d126e0f_43.lead = .yes ∧ frameMatches check_effc2d126e0f_43 e = .yes ∧ e.excepted = .no ∧
      found check_effc2d126e0f_43 e true = true ∧ found check_effc2d126e0f_43 e false = false :=
  support_iff check_effc2d126e0f_43 e
example : tests check_effc2d126e0f_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十五条（节选）　地级以上市应当至少在一所公共图书馆建立盲人阅览室，提供有声读物、盲文图书和阅听设备。
主语或事项与履行记录
-/
def check_effc2d126e0f_45 : Rule :=
  ⟨"地级以上市", .subject, "应当至少在一所公共图书馆建立盲人阅览室，提供有声读物、盲文图书和阅听设备"⟩
theorem rule_effc2d126e0f_45 (e : Evidence) :
    review check_effc2d126e0f_45 e = .supports ↔ e.scope check_effc2d126e0f_45.lead = .yes ∧
      e.subject check_effc2d126e0f_45.lead = .yes ∧ frameMatches check_effc2d126e0f_45 e = .yes ∧ e.excepted = .no ∧
      found check_effc2d126e0f_45 e true = true ∧ found check_effc2d126e0f_45 e false = false :=
  support_iff check_effc2d126e0f_45 e
example : tests check_effc2d126e0f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十六条（节选）　各级人民政府有关部门和残疾人联合会应当组织和扶持残疾人开展群众性文化、体育、娱乐活动，举办残疾人文艺演出和残疾人体育运动会，鼓励残疾人参加国内、国际残疾人文化、体育交流和比赛。
主语或事项与履行记录
-/
def check_effc2d126e0f_46 : Rule :=
  ⟨"各级人民政府有关部门和残疾人联合会", .subject, "应当组织和扶持残疾人开展群众性文化、体育、娱乐活动，举办残疾人文艺演出和残疾人体育运动会，鼓励残疾人参加国内、国际残疾人文化、体育交流和比赛"⟩
theorem rule_effc2d126e0f_46 (e : Evidence) :
    review check_effc2d126e0f_46 e = .supports ↔ e.scope check_effc2d126e0f_46.lead = .yes ∧
      e.subject check_effc2d126e0f_46.lead = .yes ∧ frameMatches check_effc2d126e0f_46 e = .yes ∧ e.excepted = .no ∧
      found check_effc2d126e0f_46 e true = true ∧ found check_effc2d126e0f_46 e false = false :=
  support_iff check_effc2d126e0f_46 e
example : tests check_effc2d126e0f_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第六十五条（节选）　民用航空器、客运列车、客运船舶、公共汽车、城市轨道交通车辆等公共交通工具，应当按照国家和省的有关规定逐步达到无障碍设施的要求。
主语或事项与履行记录
-/
def check_effc2d126e0f_65 : Rule :=
  ⟨"民用航空器、客运列车、客运船舶、公共汽车、城市轨道交通车辆等公共交通工具，", .subject, "应当按照国家和省的有关规定逐步达到无障碍设施的要求"⟩
theorem rule_effc2d126e0f_65 (e : Evidence) :
    review check_effc2d126e0f_65 e = .supports ↔ e.scope check_effc2d126e0f_65.lead = .yes ∧
      e.subject check_effc2d126e0f_65.lead = .yes ∧ frameMatches check_effc2d126e0f_65 e = .yes ∧ e.excepted = .no ∧
      found check_effc2d126e0f_65 e true = true ∧ found check_effc2d126e0f_65 e false = false :=
  support_iff check_effc2d126e0f_65 e
example : tests check_effc2d126e0f_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十七条（节选）　辅助器具应当限于辅助日常生活及生产劳动之必需，并采用国内市场的普及型产品。
主语或事项与履行记录
-/
def check_bc79c915c2e6_27 : Rule :=
  ⟨"辅助器具", .subject, "应当限于辅助日常生活及生产劳动之必需，并采用国内市场的普及型产品"⟩
theorem rule_bc79c915c2e6_27 (e : Evidence) :
    review check_bc79c915c2e6_27 e = .supports ↔ e.scope check_bc79c915c2e6_27.lead = .yes ∧
      e.subject check_bc79c915c2e6_27.lead = .yes ∧ frameMatches check_bc79c915c2e6_27 e = .yes ∧ e.excepted = .no ∧
      found check_bc79c915c2e6_27 e true = true ∧ found check_bc79c915c2e6_27 e false = false :=
  support_iff check_bc79c915c2e6_27 e
example : tests check_bc79c915c2e6_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十二条（节选）　在法定休假日安排劳动者工作的，用人单位应当依照本条例第二十条第（三）项的规定支付工资。
前件与履行记录
-/
def check_f9550d03b971_22 : Rule :=
  ⟨"在法定休假日安排劳动者工作的，用人单位", .condition, "应当依照本条例第二十条第（三）项的规定支付工资"⟩
theorem rule_f9550d03b971_22 (e : Evidence) :
    review check_f9550d03b971_22 e = .supports ↔ e.scope check_f9550d03b971_22.lead = .yes ∧
      e.subject check_f9550d03b971_22.lead = .yes ∧ frameMatches check_f9550d03b971_22 e = .yes ∧ e.excepted = .no ∧
      found check_f9550d03b971_22 e true = true ∧ found check_f9550d03b971_22 e false = false :=
  support_iff check_f9550d03b971_22 e
example : tests check_f9550d03b971_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十二条（节选）　开发经营企业对依法取得使用权的土地进行转让的，其投入开发资金必须达到项目投资总额（不含地价款）20％以上。
前件与履行记录
-/
def check_b412aa7e86aa_12 : Rule :=
  ⟨"开发经营企业对依法取得使用权的土地进行转让的，其投入开发资金", .condition, "必须达到项目投资总额（不含地价款）20％以上"⟩
theorem rule_b412aa7e86aa_12 (e : Evidence) :
    review check_b412aa7e86aa_12 e = .supports ↔ e.scope check_b412aa7e86aa_12.lead = .yes ∧
      e.subject check_b412aa7e86aa_12.lead = .yes ∧ frameMatches check_b412aa7e86aa_12 e = .yes ∧ e.excepted = .no ∧
      found check_b412aa7e86aa_12 e true = true ∧ found check_b412aa7e86aa_12 e false = false :=
  support_iff check_b412aa7e86aa_12 e
example : tests check_b412aa7e86aa_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二十一条（节选）　村民委员会成员候选人人数应当多于应选名额。
主语或事项与履行记录
-/
def check_d7af62f10d57_21 : Rule :=
  ⟨"村民委员会成员候选人人数", .subject, "应当多于应选名额"⟩
theorem rule_d7af62f10d57_21 (e : Evidence) :
    review check_d7af62f10d57_21 e = .supports ↔ e.scope check_d7af62f10d57_21.lead = .yes ∧
      e.subject check_d7af62f10d57_21.lead = .yes ∧ frameMatches check_d7af62f10d57_21 e = .yes ∧ e.excepted = .no ∧
      found check_d7af62f10d57_21 e true = true ∧ found check_d7af62f10d57_21 e false = false :=
  support_iff check_d7af62f10d57_21 e
example : tests check_d7af62f10d57_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第四十九条（节选）　辖有村的街道办事处，在村民委员会选举中履行本办法规定的应当由乡、民族乡、镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_d7af62f10d57_49 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举中履行本办法规定的", .subject, "应当由乡、民族乡、镇人民政府履行的职责"⟩
theorem rule_d7af62f10d57_49 (e : Evidence) :
    review check_d7af62f10d57_49 e = .supports ↔ e.scope check_d7af62f10d57_49.lead = .yes ∧
      e.subject check_d7af62f10d57_49.lead = .yes ∧ frameMatches check_d7af62f10d57_49 e = .yes ∧ e.excepted = .no ∧
      found check_d7af62f10d57_49 e true = true ∧ found check_d7af62f10d57_49 e false = false :=
  support_iff check_d7af62f10d57_49 e
example : tests check_d7af62f10d57_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十一条（节选）　对于散存在国外、境外的本地区有关重要历史档案，应当采取措施收购或者征购进馆。
主语或事项与履行记录
-/
def check_a0809deadbb0_21 : Rule :=
  ⟨"对于散存在国外、境外的本地区有关重要历史档案，", .subject, "应当采取措施收购或者征购进馆"⟩
theorem rule_a0809deadbb0_21 (e : Evidence) :
    review check_a0809deadbb0_21 e = .supports ↔ e.scope check_a0809deadbb0_21.lead = .yes ∧
      e.subject check_a0809deadbb0_21.lead = .yes ∧ frameMatches check_a0809deadbb0_21 e = .yes ∧ e.excepted = .no ∧
      found check_a0809deadbb0_21 e true = true ∧ found check_a0809deadbb0_21 e false = false :=
  support_iff check_a0809deadbb0_21 e
example : tests check_a0809deadbb0_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十四条（节选）　利用重要、珍贵档案，档案馆应当以复制件代替原件。
主语或事项与履行记录
-/
def check_a0809deadbb0_34 : Rule :=
  ⟨"利用重要、珍贵档案，档案馆", .subject, "应当以复制件代替原件"⟩
theorem rule_a0809deadbb0_34 (e : Evidence) :
    review check_a0809deadbb0_34 e = .supports ↔ e.scope check_a0809deadbb0_34.lead = .yes ∧
      e.subject check_a0809deadbb0_34.lead = .yes ∧ frameMatches check_a0809deadbb0_34 e = .yes ∧ e.excepted = .no ∧
      found check_a0809deadbb0_34 e true = true ∧ found check_a0809deadbb0_34 e false = false :=
  support_iff check_a0809deadbb0_34 e
example : tests check_a0809deadbb0_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处或者森林、林木、林地经营单位，至少每三百三十三公顷林地应当聘用一名专职或者兼职护林员。
主语或事项与履行记录
-/
def check_c93d9065b1c4_23 : Rule :=
  ⟨"乡镇人民政府、街道办事处或者森林、林木、林地经营单位，至少每三百三十三公顷林地", .subject, "应当聘用一名专职或者兼职护林员"⟩
theorem rule_c93d9065b1c4_23 (e : Evidence) :
    review check_c93d9065b1c4_23 e = .supports ↔ e.scope check_c93d9065b1c4_23.lead = .yes ∧
      e.subject check_c93d9065b1c4_23.lead = .yes ∧ frameMatches check_c93d9065b1c4_23 e = .yes ∧ e.excepted = .no ∧
      found check_c93d9065b1c4_23 e true = true ∧ found check_c93d9065b1c4_23 e false = false :=
  support_iff check_c93d9065b1c4_23 e
example : tests check_c93d9065b1c4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十一条（节选）　集中交易市场开办者、柜台出租者和展销会举办者应当查验并留存入场销售者的社会信用代码或者身份证复印件，明确水产品销售者安全管理责任，并按照市场监督管理部门的要求提供并公开水产品质量安全数据信息。
主语或事项与履行记录
-/
def check_60ca16bfb4cf_31 : Rule :=
  ⟨"集中交易市场开办者、柜台出租者和展销会举办者", .subject, "应当查验并留存入场销售者的社会信用代码或者身份证复印件，明确水产品销售者安全管理责任，并按照市场监督管理部门的要求提供并公开水产品质量安全数据信息"⟩
theorem rule_60ca16bfb4cf_31 (e : Evidence) :
    review check_60ca16bfb4cf_31 e = .supports ↔ e.scope check_60ca16bfb4cf_31.lead = .yes ∧
      e.subject check_60ca16bfb4cf_31.lead = .yes ∧ frameMatches check_60ca16bfb4cf_31 e = .yes ∧ e.excepted = .no ∧
      found check_60ca16bfb4cf_31 e true = true ∧ found check_60ca16bfb4cf_31 e false = false :=
  support_iff check_60ca16bfb4cf_31 e
example : tests check_60ca16bfb4cf_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业农村污染、船舶污染，加强入河排污口设置和管理，积极推进生态环境治理工程建设，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_fa0ffd2b5a0f_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持预防为主、防治结合、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业农村污染、船舶污染，加强入河排污口设置和管理，积极推进生态环境治理工程建设，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_fa0ffd2b5a0f_3 (e : Evidence) :
    review check_fa0ffd2b5a0f_3 e = .supports ↔ e.scope check_fa0ffd2b5a0f_3.lead = .yes ∧
      e.subject check_fa0ffd2b5a0f_3.lead = .yes ∧ frameMatches check_fa0ffd2b5a0f_3 e = .yes ∧ e.excepted = .no ∧
      found check_fa0ffd2b5a0f_3 e true = true ∧ found check_fa0ffd2b5a0f_3 e false = false :=
  support_iff check_fa0ffd2b5a0f_3 e
set_option maxRecDepth 4096 in
example : tests check_fa0ffd2b5a0f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十条（节选）　新建、改建、扩建的农村集中供水工程，应当同步开展饮用水水源保护区的划定工作。
主语或事项与履行记录
-/
def check_fa0ffd2b5a0f_40 : Rule :=
  ⟨"新建、改建、扩建的农村集中供水工程，", .subject, "应当同步开展饮用水水源保护区的划定工作"⟩
theorem rule_fa0ffd2b5a0f_40 (e : Evidence) :
    review check_fa0ffd2b5a0f_40 e = .supports ↔ e.scope check_fa0ffd2b5a0f_40.lead = .yes ∧
      e.subject check_fa0ffd2b5a0f_40.lead = .yes ∧ frameMatches check_fa0ffd2b5a0f_40 e = .yes ∧ e.excepted = .no ∧
      found check_fa0ffd2b5a0f_40 e true = true ∧ found check_fa0ffd2b5a0f_40 e false = false :=
  support_iff check_fa0ffd2b5a0f_40 e
example : tests check_fa0ffd2b5a0f_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十八条（节选）　法律援助机构受理法律援助申请，应当进行登记，接收申请材料，出具接收凭证。
主语或事项与履行记录
-/
def check_722b769ff7dd_28 : Rule :=
  ⟨"法律援助机构受理法律援助申请，", .subject, "应当进行登记，接收申请材料，出具接收凭证"⟩
theorem rule_722b769ff7dd_28 (e : Evidence) :
    review check_722b769ff7dd_28 e = .supports ↔ e.scope check_722b769ff7dd_28.lead = .yes ∧
      e.subject check_722b769ff7dd_28.lead = .yes ∧ frameMatches check_722b769ff7dd_28 e = .yes ∧ e.excepted = .no ∧
      found check_722b769ff7dd_28 e true = true ∧ found check_722b769ff7dd_28 e false = false :=
  support_iff check_722b769ff7dd_28 e
example : tests check_722b769ff7dd_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十六条（节选）　合作区应当支持和引导社会力量参与社会事务管理，在反映利益诉求、化解社会矛盾、增强社会活力、促进社会发展等方面发挥作用，推动社会治理多元化。
主语或事项与履行记录
-/
def check_4b047e1ff6a9_36 : Rule :=
  ⟨"合作区", .subject, "应当支持和引导社会力量参与社会事务管理，在反映利益诉求、化解社会矛盾、增强社会活力、促进社会发展等方面发挥作用，推动社会治理多元化"⟩
theorem rule_4b047e1ff6a9_36 (e : Evidence) :
    review check_4b047e1ff6a9_36 e = .supports ↔ e.scope check_4b047e1ff6a9_36.lead = .yes ∧
      e.subject check_4b047e1ff6a9_36.lead = .yes ∧ frameMatches check_4b047e1ff6a9_36 e = .yes ∧ e.excepted = .no ∧
      found check_4b047e1ff6a9_36 e true = true ∧ found check_4b047e1ff6a9_36 e false = false :=
  support_iff check_4b047e1ff6a9_36 e
example : tests check_4b047e1ff6a9_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十七条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序，业主委员会的组成、成员任期及职务终止等事项作出约定。
主语或事项与履行记录
-/
def check_ed8512bba398_17 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序，业主委员会的组成、成员任期及职务终止等事项作出约定"⟩
theorem rule_ed8512bba398_17 (e : Evidence) :
    review check_ed8512bba398_17 e = .supports ↔ e.scope check_ed8512bba398_17.lead = .yes ∧
      e.subject check_ed8512bba398_17.lead = .yes ∧ frameMatches check_ed8512bba398_17 e = .yes ∧ e.excepted = .no ∧
      found check_ed8512bba398_17 e true = true ∧ found check_ed8512bba398_17 e false = false :=
  support_iff check_ed8512bba398_17 e
example : tests check_ed8512bba398_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十六条（节选）　企业从事经营活动，应当遵守法律法规，遵守社会公德、商业道德，诚实守信，接受政府和社会公众的监督。
主语或事项与履行记录
-/
def check_ddb64f830ec8_26 : Rule :=
  ⟨"企业从事经营活动，", .subject, "应当遵守法律法规，遵守社会公德、商业道德，诚实守信，接受政府和社会公众的监督"⟩
theorem rule_ddb64f830ec8_26 (e : Evidence) :
    review check_ddb64f830ec8_26 e = .supports ↔ e.scope check_ddb64f830ec8_26.lead = .yes ∧
      e.subject check_ddb64f830ec8_26.lead = .yes ∧ frameMatches check_ddb64f830ec8_26 e = .yes ∧ e.excepted = .no ∧
      found check_ddb64f830ec8_26 e true = true ∧ found check_ddb64f830ec8_26 e false = false :=
  support_iff check_ddb64f830ec8_26 e
example : tests check_ddb64f830ec8_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十条（节选）　本省每年举办社会科学普及周活动，县级以上人民政府及其有关部门、社会各界应当围绕社会科学普及规划和年度计划确定的主题，采用多种形式开展社会科学普及活动。
主语或事项与履行记录
-/
def check_c2e25f8bfe74_10 : Rule :=
  ⟨"本省每年举办社会科学普及周活动，县级以上人民政府及其有关部门、社会各界", .subject, "应当围绕社会科学普及规划和年度计划确定的主题，采用多种形式开展社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_10 (e : Evidence) :
    review check_c2e25f8bfe74_10 e = .supports ↔ e.scope check_c2e25f8bfe74_10.lead = .yes ∧
      e.subject check_c2e25f8bfe74_10.lead = .yes ∧ frameMatches check_c2e25f8bfe74_10 e = .yes ∧ e.excepted = .no ∧
      found check_c2e25f8bfe74_10 e true = true ∧ found check_c2e25f8bfe74_10 e false = false :=
  support_iff check_c2e25f8bfe74_10 e
example : tests check_c2e25f8bfe74_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十二条（节选）　国家机关、企事业单位及社会各界应当结合各自工作，组织开展多种形式的社会科学普及活动。
主语或事项与履行记录
-/
def check_c2e25f8bfe74_12 : Rule :=
  ⟨"国家机关、企事业单位及社会各界", .subject, "应当结合各自工作，组织开展多种形式的社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_12 (e : Evidence) :
    review check_c2e25f8bfe74_12 e = .supports ↔ e.scope check_c2e25f8bfe74_12.lead = .yes ∧
      e.subject check_c2e25f8bfe74_12.lead = .yes ∧ frameMatches check_c2e25f8bfe74_12 e = .yes ∧ e.excepted = .no ∧
      found check_c2e25f8bfe74_12 e true = true ∧ found check_c2e25f8bfe74_12 e false = false :=
  support_iff check_c2e25f8bfe74_12 e
example : tests check_c2e25f8bfe74_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十八条（节选）　利用财政性资金建设的流动科技馆，应当重点支持欠发达地区的科普工作。
主语或事项与履行记录
-/
def check_f0bfc5e30677_38 : Rule :=
  ⟨"利用财政性资金建设的流动科技馆，", .subject, "应当重点支持欠发达地区的科普工作"⟩
theorem rule_f0bfc5e30677_38 (e : Evidence) :
    review check_f0bfc5e30677_38 e = .supports ↔ e.scope check_f0bfc5e30677_38.lead = .yes ∧
      e.subject check_f0bfc5e30677_38.lead = .yes ∧ frameMatches check_f0bfc5e30677_38 e = .yes ∧ e.excepted = .no ∧
      found check_f0bfc5e30677_38 e true = true ∧ found check_f0bfc5e30677_38 e false = false :=
  support_iff check_f0bfc5e30677_38 e
example : tests check_f0bfc5e30677_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十二条（节选）　企业的合并或者分立，应当由股东大会作出决议，并通知债权人。
主语或事项与履行记录
-/
def check_6cddcc966663_42 : Rule :=
  ⟨"企业的合并或者分立，", .subject, "应当由股东大会作出决议，并通知债权人"⟩
theorem rule_6cddcc966663_42 (e : Evidence) :
    review check_6cddcc966663_42 e = .supports ↔ e.scope check_6cddcc966663_42.lead = .yes ∧
      e.subject check_6cddcc966663_42.lead = .yes ∧ frameMatches check_6cddcc966663_42 e = .yes ∧ e.excepted = .no ∧
      found check_6cddcc966663_42 e true = true ∧ found check_6cddcc966663_42 e false = false :=
  support_iff check_6cddcc966663_42 e
example : tests check_6cddcc966663_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十五条（节选）　收取行政事业性收费应当开具非税收入票据或者国家规定的其他凭证。
主语或事项与履行记录
-/
def check_89d8cbfbea7f_15 : Rule :=
  ⟨"收取行政事业性收费", .subject, "应当开具非税收入票据或者国家规定的其他凭证"⟩
theorem rule_89d8cbfbea7f_15 (e : Evidence) :
    review check_89d8cbfbea7f_15 e = .supports ↔ e.scope check_89d8cbfbea7f_15.lead = .yes ∧
      e.subject check_89d8cbfbea7f_15.lead = .yes ∧ frameMatches check_89d8cbfbea7f_15 e = .yes ∧ e.excepted = .no ∧
      found check_89d8cbfbea7f_15 e true = true ∧ found check_89d8cbfbea7f_15 e false = false :=
  support_iff check_89d8cbfbea7f_15 e
example : tests check_89d8cbfbea7f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十九条（节选）　行政机关实施行政许可，应当公开其行政许可职责、行政许可监督制度、获得授权或者委托的依据和举报、投诉方式。
主语或事项与履行记录
-/
def check_dcb392ab084b_29 : Rule :=
  ⟨"行政机关实施行政许可，", .subject, "应当公开其行政许可职责、行政许可监督制度、获得授权或者委托的依据和举报、投诉方式"⟩
theorem rule_dcb392ab084b_29 (e : Evidence) :
    review check_dcb392ab084b_29 e = .supports ↔ e.scope check_dcb392ab084b_29.lead = .yes ∧
      e.subject check_dcb392ab084b_29.lead = .yes ∧ frameMatches check_dcb392ab084b_29 e = .yes ∧ e.excepted = .no ∧
      found check_dcb392ab084b_29 e true = true ∧ found check_dcb392ab084b_29 e false = false :=
  support_iff check_dcb392ab084b_29 e
example : tests check_dcb392ab084b_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十八条（节选）　人民代表大会批准预算的决议和决议中同意的有关专门委员会或者常务委员会的审查结果报告，应当一并向社会公布。
主语或事项与履行记录
-/
def check_591612901918_18 : Rule :=
  ⟨"人民代表大会批准预算的决议和决议中同意的有关专门委员会或者常务委员会的审查结果报告，", .subject, "应当一并向社会公布"⟩
theorem rule_591612901918_18 (e : Evidence) :
    review check_591612901918_18 e = .supports ↔ e.scope check_591612901918_18.lead = .yes ∧
      e.subject check_591612901918_18.lead = .yes ∧ frameMatches check_591612901918_18 e = .yes ∧ e.excepted = .no ∧
      found check_591612901918_18 e true = true ∧ found check_591612901918_18 e false = false :=
  support_iff check_591612901918_18 e
example : tests check_591612901918_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十七条（节选）　对难以包装和标识的食品，应当在食品小作坊登记证中予以明确。
主语或事项与履行记录
-/
def check_3a2b557dc59b_17 : Rule :=
  ⟨"对难以包装和标识的食品，", .subject, "应当在食品小作坊登记证中予以明确"⟩
theorem rule_3a2b557dc59b_17 (e : Evidence) :
    review check_3a2b557dc59b_17 e = .supports ↔ e.scope check_3a2b557dc59b_17.lead = .yes ∧
      e.subject check_3a2b557dc59b_17.lead = .yes ∧ frameMatches check_3a2b557dc59b_17 e = .yes ∧ e.excepted = .no ∧
      found check_3a2b557dc59b_17 e true = true ∧ found check_3a2b557dc59b_17 e false = false :=
  support_iff check_3a2b557dc59b_17 e
example : tests check_3a2b557dc59b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第十七条（节选）　报刊、广播、电视、网络等媒体应当广泛宣传见习制度和企业事业单位开展见习的经验做法，形成社会普遍关注、各方共同参与的良好氛围。
主语或事项与履行记录
-/
def check_ba9d2c273243_17 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", .subject, "应当广泛宣传见习制度和企业事业单位开展见习的经验做法，形成社会普遍关注、各方共同参与的良好氛围"⟩
theorem rule_ba9d2c273243_17 (e : Evidence) :
    review check_ba9d2c273243_17 e = .supports ↔ e.scope check_ba9d2c273243_17.lead = .yes ∧
      e.subject check_ba9d2c273243_17.lead = .yes ∧ frameMatches check_ba9d2c273243_17 e = .yes ∧ e.excepted = .no ∧
      found check_ba9d2c273243_17 e true = true ∧ found check_ba9d2c273243_17 e false = false :=
  support_iff check_ba9d2c273243_17 e
example : tests check_ba9d2c273243_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
