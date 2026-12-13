import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第十条（节选）　各有关主管部门对其所属或者使用的苏州园林及遗址，应当依照本条例负责保护和管理，业务上受园林主管部门指导。
主语或事项与履行记录
-/
def check_86ca08137400_10 : Rule :=
  ⟨"各有关主管部门对其所属或者使用的苏州园林及遗址，", .subject, "应当依照本条例负责保护和管理，业务上受园林主管部门指导"⟩
theorem rule_86ca08137400_10 (e : Evidence) :
    review check_86ca08137400_10 e = .supports ↔ e.scope check_86ca08137400_10.lead = .yes ∧
      e.subject check_86ca08137400_10.lead = .yes ∧ frameMatches check_86ca08137400_10 e = .yes ∧ e.excepted = .no ∧
      found check_86ca08137400_10 e true = true ∧ found check_86ca08137400_10 e false = false :=
  support_iff check_86ca08137400_10 e
example : tests check_86ca08137400_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十条（节选）　学生父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，贯彻科学教育理念，关注学生的生理、心理状况和情感需求，学习心理健康和家庭教育知识，加强与学校沟通，接受家庭教育指导。
主语或事项与履行记录
-/
def check_fc0418839e1d_30 : Rule :=
  ⟨"学生父母或者其他监护人", .subject, "应当树立家庭是第一个课堂、家长是第一任老师的责任意识，贯彻科学教育理念，关注学生的生理、心理状况和情感需求，学习心理健康和家庭教育知识，加强与学校沟通，接受家庭教育指导"⟩
theorem rule_fc0418839e1d_30 (e : Evidence) :
    review check_fc0418839e1d_30 e = .supports ↔ e.scope check_fc0418839e1d_30.lead = .yes ∧
      e.subject check_fc0418839e1d_30.lead = .yes ∧ frameMatches check_fc0418839e1d_30 e = .yes ∧ e.excepted = .no ∧
      found check_fc0418839e1d_30 e true = true ∧ found check_fc0418839e1d_30 e false = false :=
  support_iff check_fc0418839e1d_30 e
example : tests check_fc0418839e1d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十六条（节选）　乡村风貌应当基于本地自然地理环境和历史人文传统形成的景观特征和文化内涵，尊重农村生产生活方式，综合体现村庄山、水、林、田、湖、路、房、院等风貌要素，展现江南水乡特色。
主语或事项与履行记录
-/
def check_c2dd2bc45fb5_16 : Rule :=
  ⟨"乡村风貌", .subject, "应当基于本地自然地理环境和历史人文传统形成的景观特征和文化内涵，尊重农村生产生活方式，综合体现村庄山、水、林、田、湖、路、房、院等风貌要素，展现江南水乡特色"⟩
theorem rule_c2dd2bc45fb5_16 (e : Evidence) :
    review check_c2dd2bc45fb5_16 e = .supports ↔ e.scope check_c2dd2bc45fb5_16.lead = .yes ∧
      e.subject check_c2dd2bc45fb5_16.lead = .yes ∧ frameMatches check_c2dd2bc45fb5_16 e = .yes ∧ e.excepted = .no ∧
      found check_c2dd2bc45fb5_16 e true = true ∧ found check_c2dd2bc45fb5_16 e false = false :=
  support_iff check_c2dd2bc45fb5_16 e
example : tests check_c2dd2bc45fb5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第四十七条（节选）　市、县级市（区）人民政府应当编制并严格执行生态环境保护规划，打造国家生态文明建设示范区、世界级湖区和太湖生态岛，提升生态环境竞争力，建设更高水平的生态之城，推动生态优势转化为发展优势，打造适宜人居和创新创业的环境。
主语或事项与履行记录
-/
def check_2395f509a9ed_47 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当编制并严格执行生态环境保护规划，打造国家生态文明建设示范区、世界级湖区和太湖生态岛，提升生态环境竞争力，建设更高水平的生态之城，推动生态优势转化为发展优势，打造适宜人居和创新创业的环境"⟩
theorem rule_2395f509a9ed_47 (e : Evidence) :
    review check_2395f509a9ed_47 e = .supports ↔ e.scope check_2395f509a9ed_47.lead = .yes ∧
      e.subject check_2395f509a9ed_47.lead = .yes ∧ frameMatches check_2395f509a9ed_47 e = .yes ∧ e.excepted = .no ∧
      found check_2395f509a9ed_47 e true = true ∧ found check_2395f509a9ed_47 e false = false :=
  support_iff check_2395f509a9ed_47 e
example : tests check_2395f509a9ed_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十条（节选）　船舶应当尽可能沿本船右舷一侧航道航行。
主语或事项与履行记录
-/
def check_633b3e8c3d07_10 : Rule :=
  ⟨"船舶", .subject, "应当尽可能沿本船右舷一侧航道航行"⟩
theorem rule_633b3e8c3d07_10 (e : Evidence) :
    review check_633b3e8c3d07_10 e = .supports ↔ e.scope check_633b3e8c3d07_10.lead = .yes ∧
      e.subject check_633b3e8c3d07_10.lead = .yes ∧ frameMatches check_633b3e8c3d07_10 e = .yes ∧ e.excepted = .no ∧
      found check_633b3e8c3d07_10 e true = true ∧ found check_633b3e8c3d07_10 e false = false :=
  support_iff check_633b3e8c3d07_10 e
example : tests check_633b3e8c3d07_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十三条（节选）　因历史城区、历史文化街区、历史地段内的城市更新活动需要，市、县级市（区）人民政府应当按照有关规定组织编制防火安全保障方案，作为管理的依据。
主语或事项与履行记录
-/
def check_58fa8103b34b_43 : Rule :=
  ⟨"因历史城区、历史文化街区、历史地段内的城市更新活动需要，市、县级市（区）人民政府", .subject, "应当按照有关规定组织编制防火安全保障方案，作为管理的依据"⟩
theorem rule_58fa8103b34b_43 (e : Evidence) :
    review check_58fa8103b34b_43 e = .supports ↔ e.scope check_58fa8103b34b_43.lead = .yes ∧
      e.subject check_58fa8103b34b_43.lead = .yes ∧ frameMatches check_58fa8103b34b_43 e = .yes ∧ e.excepted = .no ∧
      found check_58fa8103b34b_43 e true = true ∧ found check_58fa8103b34b_43 e false = false :=
  support_iff check_58fa8103b34b_43 e
example : tests check_58fa8103b34b_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第十一条（节选）　市、县级市（区）人民代表大会常务委员会组成人员以及镇人民代表大会主席团组成人员中，应当有适当数量的女性。
主语或事项与履行记录
-/
def check_d1d6580b7926_11 : Rule :=
  ⟨"市、县级市（区）人民代表大会常务委员会组成人员以及镇人民代表大会主席团组成人员中，", .subject, "应当有适当数量的女性"⟩
theorem rule_d1d6580b7926_11 (e : Evidence) :
    review check_d1d6580b7926_11 e = .supports ↔ e.scope check_d1d6580b7926_11.lead = .yes ∧
      e.subject check_d1d6580b7926_11.lead = .yes ∧ frameMatches check_d1d6580b7926_11 e = .yes ∧ e.excepted = .no ∧
      found check_d1d6580b7926_11 e true = true ∧ found check_d1d6580b7926_11 e false = false :=
  support_iff check_d1d6580b7926_11 e
example : tests check_d1d6580b7926_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十四条（节选）　科学技术研究、技术改造、新产品开发、重要设备更新等项目的档案工作，应当与项目立项、工作进度、验收评审同步进行。
主语或事项与履行记录
-/
def check_3bcc3d766935_24 : Rule :=
  ⟨"科学技术研究、技术改造、新产品开发、重要设备更新等项目的档案工作，", .subject, "应当与项目立项、工作进度、验收评审同步进行"⟩
theorem rule_3bcc3d766935_24 (e : Evidence) :
    review check_3bcc3d766935_24 e = .supports ↔ e.scope check_3bcc3d766935_24.lead = .yes ∧
      e.subject check_3bcc3d766935_24.lead = .yes ∧ frameMatches check_3bcc3d766935_24 e = .yes ∧ e.excepted = .no ∧
      found check_3bcc3d766935_24 e true = true ∧ found check_3bcc3d766935_24 e false = false :=
  support_iff check_3bcc3d766935_24 e
example : tests check_3bcc3d766935_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十一条（节选）　档案馆（室）应当依法定期对归档文件材料和保管到期的档案进行鉴定、解密、销毁。
主语或事项与履行记录
-/
def check_3bcc3d766935_31 : Rule :=
  ⟨"档案馆（室）", .subject, "应当依法定期对归档文件材料和保管到期的档案进行鉴定、解密、销毁"⟩
theorem rule_3bcc3d766935_31 (e : Evidence) :
    review check_3bcc3d766935_31 e = .supports ↔ e.scope check_3bcc3d766935_31.lead = .yes ∧
      e.subject check_3bcc3d766935_31.lead = .yes ∧ frameMatches check_3bcc3d766935_31 e = .yes ∧ e.excepted = .no ∧
      found check_3bcc3d766935_31 e true = true ∧ found check_3bcc3d766935_31 e false = false :=
  support_iff check_3bcc3d766935_31 e
example : tests check_3bcc3d766935_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十六条（节选）　市场监管（知识产权）、科学技术、工业和信息化等部门应当围绕专利密集型产业，通过支持企业设立研发机构、推进建设专利转化平台，加速核心技术专利布局和转化，提升产业竞争力。
主语或事项与履行记录
-/
def check_8b84fdd07b63_26 : Rule :=
  ⟨"市场监管（知识产权）、科学技术、工业和信息化等部门", .subject, "应当围绕专利密集型产业，通过支持企业设立研发机构、推进建设专利转化平台，加速核心技术专利布局和转化，提升产业竞争力"⟩
theorem rule_8b84fdd07b63_26 (e : Evidence) :
    review check_8b84fdd07b63_26 e = .supports ↔ e.scope check_8b84fdd07b63_26.lead = .yes ∧
      e.subject check_8b84fdd07b63_26.lead = .yes ∧ frameMatches check_8b84fdd07b63_26 e = .yes ∧ e.excepted = .no ∧
      found check_8b84fdd07b63_26 e true = true ∧ found check_8b84fdd07b63_26 e false = false :=
  support_iff check_8b84fdd07b63_26 e
example : tests check_8b84fdd07b63_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十五条（节选）　市、县级市（区）人民政府应当围绕重大科学前沿、重大科技任务和大科学工程，推进纳米技术、电子信息、脑科学、先进材料等领域重大科技基础设施建设，参与长三角重大科技基础设施共建共享，提高利用效率和开放共享水平。
主语或事项与履行记录
-/
def check_89dce6e46fe9_25 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当围绕重大科学前沿、重大科技任务和大科学工程，推进纳米技术、电子信息、脑科学、先进材料等领域重大科技基础设施建设，参与长三角重大科技基础设施共建共享，提高利用效率和开放共享水平"⟩
theorem rule_89dce6e46fe9_25 (e : Evidence) :
    review check_89dce6e46fe9_25 e = .supports ↔ e.scope check_89dce6e46fe9_25.lead = .yes ∧
      e.subject check_89dce6e46fe9_25.lead = .yes ∧ frameMatches check_89dce6e46fe9_25 e = .yes ∧ e.excepted = .no ∧
      found check_89dce6e46fe9_25 e true = true ∧ found check_89dce6e46fe9_25 e false = false :=
  support_iff check_89dce6e46fe9_25 e
example : tests check_89dce6e46fe9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十六条（节选）　图书馆、博物馆、美术馆、文化馆、科技馆、体育场馆、青少年活动中心、妇女儿童活动中心、工人文化宫、残疾人文化活动中心等场所，应当根据市民需求，通过举办讲座、展览展示、科普教育和组织读书会等多种方式开展终身学习活动。
主语或事项与履行记录
-/
def check_20e22f94e454_26 : Rule :=
  ⟨"图书馆、博物馆、美术馆、文化馆、科技馆、体育场馆、青少年活动中心、妇女儿童活动中心、工人文化宫、残疾人文化活动中心等场所，", .subject, "应当根据市民需求，通过举办讲座、展览展示、科普教育和组织读书会等多种方式开展终身学习活动"⟩
theorem rule_20e22f94e454_26 (e : Evidence) :
    review check_20e22f94e454_26 e = .supports ↔ e.scope check_20e22f94e454_26.lead = .yes ∧
      e.subject check_20e22f94e454_26.lead = .yes ∧ frameMatches check_20e22f94e454_26 e = .yes ∧ e.excepted = .no ∧
      found check_20e22f94e454_26 e true = true ∧ found check_20e22f94e454_26 e false = false :=
  support_iff check_20e22f94e454_26 e
example : tests check_20e22f94e454_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第三十条（节选）　规划用地面积二万平方米以上的新建项目，应当配套建设雨水净化、渗透和收集利用设施。
主语或事项与履行记录
-/
def check_768ada05973f_30 : Rule :=
  ⟨"规划用地面积二万平方米以上的新建项目，", .subject, "应当配套建设雨水净化、渗透和收集利用设施"⟩
theorem rule_768ada05973f_30 (e : Evidence) :
    review check_768ada05973f_30 e = .supports ↔ e.scope check_768ada05973f_30.lead = .yes ∧
      e.subject check_768ada05973f_30.lead = .yes ∧ frameMatches check_768ada05973f_30 e = .yes ∧ e.excepted = .no ∧
      found check_768ada05973f_30 e true = true ∧ found check_768ada05973f_30 e false = false :=
  support_iff check_768ada05973f_30 e
example : tests check_768ada05973f_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
