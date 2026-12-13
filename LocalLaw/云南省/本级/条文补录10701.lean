import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十三条（节选）　自贸试验区应当改革创新通关税费征管方式和担保模式，推行审批服务集中办理和先放行后缴税，逐步取消前置核查，推行先审批后核查、核查审批分离。
主语或事项与履行记录
-/
def check_91637a509686_33 : Rule :=
  ⟨"自贸试验区", .subject, "应当改革创新通关税费征管方式和担保模式，推行审批服务集中办理和先放行后缴税，逐步取消前置核查，推行先审批后核查、核查审批分离"⟩
theorem rule_91637a509686_33 (e : Evidence) :
    review check_91637a509686_33 e = .supports ↔ e.scope check_91637a509686_33.lead = .yes ∧
      e.subject check_91637a509686_33.lead = .yes ∧ frameMatches check_91637a509686_33 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_33 e true = true ∧ found check_91637a509686_33 e false = false :=
  support_iff check_91637a509686_33 e
example : tests check_91637a509686_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十条（节选）　常务委员会组成人员在全体会议、联组会议和分组会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_3160e2171dd0_40 : Rule :=
  ⟨"常务委员会组成人员在全体会议、联组会议和分组会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_3160e2171dd0_40 (e : Evidence) :
    review check_3160e2171dd0_40 e = .supports ↔ e.scope check_3160e2171dd0_40.lead = .yes ∧
      e.subject check_3160e2171dd0_40.lead = .yes ∧ frameMatches check_3160e2171dd0_40 e = .yes ∧ e.excepted = .no ∧
      found check_3160e2171dd0_40 e true = true ∧ found check_3160e2171dd0_40 e false = false :=
  support_iff check_3160e2171dd0_40 e
example : tests check_3160e2171dd0_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十一条（节选）　中国（云南）自由贸易试验区和各类开发区、新区等有条件的地区应当在优化营商环境方面发挥引领示范作用，先行先试有利于优化营商环境的各项措施。
主语或事项与履行记录
-/
def check_dbcf27b4b922_41 : Rule :=
  ⟨"中国（云南）自由贸易试验区和各类开发区、新区等有条件的地区", .subject, "应当在优化营商环境方面发挥引领示范作用，先行先试有利于优化营商环境的各项措施"⟩
theorem rule_dbcf27b4b922_41 (e : Evidence) :
    review check_dbcf27b4b922_41 e = .supports ↔ e.scope check_dbcf27b4b922_41.lead = .yes ∧
      e.subject check_dbcf27b4b922_41.lead = .yes ∧ frameMatches check_dbcf27b4b922_41 e = .yes ∧ e.excepted = .no ∧
      found check_dbcf27b4b922_41 e true = true ∧ found check_dbcf27b4b922_41 e false = false :=
  support_iff check_dbcf27b4b922_41 e
example : tests check_dbcf27b4b922_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十五条（节选）　用电计量装置应当安装在供电设施与用电设施的产权分界处。
主语或事项与履行记录
-/
def check_84dfb87b5f1a_15 : Rule :=
  ⟨"用电计量装置", .subject, "应当安装在供电设施与用电设施的产权分界处"⟩
theorem rule_84dfb87b5f1a_15 (e : Evidence) :
    review check_84dfb87b5f1a_15 e = .supports ↔ e.scope check_84dfb87b5f1a_15.lead = .yes ∧
      e.subject check_84dfb87b5f1a_15.lead = .yes ∧ frameMatches check_84dfb87b5f1a_15 e = .yes ∧ e.excepted = .no ∧
      found check_84dfb87b5f1a_15 e true = true ∧ found check_84dfb87b5f1a_15 e false = false :=
  support_iff check_84dfb87b5f1a_15 e
example : tests check_84dfb87b5f1a_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第二十四条（节选）　基层综合性文化服务中心应当整合、统筹、利用公共文化资源，有效发挥公共文化设施阵地服务功能，打造有特色的公共文化空间，提供丰富多彩、贴近群众需求的产品与服务。
主语或事项与履行记录
-/
def check_e2cb45fe740c_24 : Rule :=
  ⟨"基层综合性文化服务中心", .subject, "应当整合、统筹、利用公共文化资源，有效发挥公共文化设施阵地服务功能，打造有特色的公共文化空间，提供丰富多彩、贴近群众需求的产品与服务"⟩
theorem rule_e2cb45fe740c_24 (e : Evidence) :
    review check_e2cb45fe740c_24 e = .supports ↔ e.scope check_e2cb45fe740c_24.lead = .yes ∧
      e.subject check_e2cb45fe740c_24.lead = .yes ∧ frameMatches check_e2cb45fe740c_24 e = .yes ∧ e.excepted = .no ∧
      found check_e2cb45fe740c_24 e true = true ∧ found check_e2cb45fe740c_24 e false = false :=
  support_iff check_e2cb45fe740c_24 e
example : tests check_e2cb45fe740c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十六条（节选）　农机安全监理人员执行公务，应当着装整齐，佩带标志，持证上岗，文明执法。
主语或事项与履行记录
-/
def check_20cb3e65ad13_16 : Rule :=
  ⟨"农机安全监理人员执行公务，", .subject, "应当着装整齐，佩带标志，持证上岗，文明执法"⟩
theorem rule_20cb3e65ad13_16 (e : Evidence) :
    review check_20cb3e65ad13_16 e = .supports ↔ e.scope check_20cb3e65ad13_16.lead = .yes ∧
      e.subject check_20cb3e65ad13_16.lead = .yes ∧ frameMatches check_20cb3e65ad13_16 e = .yes ∧ e.excepted = .no ∧
      found check_20cb3e65ad13_16 e true = true ∧ found check_20cb3e65ad13_16 e false = false :=
  support_iff check_20cb3e65ad13_16 e
example : tests check_20cb3e65ad13_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第五条（节选）　新闻出版（版权）行政执法人员和从事出版、印刷、复制、发行活动的管理人员、编辑人员、经营人员必须经过培训合格，持证上岗。
主语或事项与履行记录
-/
def check_2599469c35d0_5 : Rule :=
  ⟨"新闻出版（版权）行政执法人员和从事出版、印刷、复制、发行活动的管理人员、编辑人员、经营人员", .subject, "必须经过培训合格，持证上岗"⟩
theorem rule_2599469c35d0_5 (e : Evidence) :
    review check_2599469c35d0_5 e = .supports ↔ e.scope check_2599469c35d0_5.lead = .yes ∧
      e.subject check_2599469c35d0_5.lead = .yes ∧ frameMatches check_2599469c35d0_5 e = .yes ∧ e.excepted = .no ∧
      found check_2599469c35d0_5 e true = true ∧ found check_2599469c35d0_5 e false = false :=
  support_iff check_2599469c35d0_5 e
example : tests check_2599469c35d0_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十六条（节选）　机关、企业、事业单位委托复制制作的内部使用的音像制品、电子出版物，应当持著作权登记证件或者有关证明文件，向省新闻出版行政部门办理审批手续。
主语或事项与履行记录
-/
def check_2599469c35d0_26 : Rule :=
  ⟨"机关、企业、事业单位委托复制制作的内部使用的音像制品、电子出版物，", .subject, "应当持著作权登记证件或者有关证明文件，向省新闻出版行政部门办理审批手续"⟩
theorem rule_2599469c35d0_26 (e : Evidence) :
    review check_2599469c35d0_26 e = .supports ↔ e.scope check_2599469c35d0_26.lead = .yes ∧
      e.subject check_2599469c35d0_26.lead = .yes ∧ frameMatches check_2599469c35d0_26 e = .yes ∧ e.excepted = .no ∧
      found check_2599469c35d0_26 e true = true ∧ found check_2599469c35d0_26 e false = false :=
  support_iff check_2599469c35d0_26 e
example : tests check_2599469c35d0_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第五条（节选）　推广普通话、推行规范汉字应当有利于维护国家主权和民族尊严，有利于国家统一和民族团结，有利于社会主义物质文明、政治文明和精神文明建设。
主语或事项与履行记录
-/
def check_9425964b76fa_5 : Rule :=
  ⟨"推广普通话、推行规范汉字", .subject, "应当有利于维护国家主权和民族尊严，有利于国家统一和民族团结，有利于社会主义物质文明、政治文明和精神文明建设"⟩
theorem rule_9425964b76fa_5 (e : Evidence) :
    review check_9425964b76fa_5 e = .supports ↔ e.scope check_9425964b76fa_5.lead = .yes ∧
      e.subject check_9425964b76fa_5.lead = .yes ∧ frameMatches check_9425964b76fa_5 e = .yes ∧ e.excepted = .no ∧
      found check_9425964b76fa_5 e true = true ∧ found check_9425964b76fa_5 e false = false :=
  support_iff check_9425964b76fa_5 e
example : tests check_9425964b76fa_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十二条（节选）　复垦的土地应当优先用于农业。
主语或事项与履行记录
-/
def check_05f6355fd45e_22 : Rule :=
  ⟨"复垦的土地", .subject, "应当优先用于农业"⟩
theorem rule_05f6355fd45e_22 (e : Evidence) :
    review check_05f6355fd45e_22 e = .supports ↔ e.scope check_05f6355fd45e_22.lead = .yes ∧
      e.subject check_05f6355fd45e_22.lead = .yes ∧ frameMatches check_05f6355fd45e_22 e = .yes ∧ e.excepted = .no ∧
      found check_05f6355fd45e_22 e true = true ∧ found check_05f6355fd45e_22 e false = false :=
  support_iff check_05f6355fd45e_22 e
example : tests check_05f6355fd45e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第八条（节选）　勘查地热水资源，应当根据大、中、小型地热田的埋藏条件、资源特点及热储层特征，按照地热资源地质勘查规范进行。
主语或事项与履行记录
-/
def check_edc736bcaab6_8 : Rule :=
  ⟨"勘查地热水资源，", .subject, "应当根据大、中、小型地热田的埋藏条件、资源特点及热储层特征，按照地热资源地质勘查规范进行"⟩
theorem rule_edc736bcaab6_8 (e : Evidence) :
    review check_edc736bcaab6_8 e = .supports ↔ e.scope check_edc736bcaab6_8.lead = .yes ∧
      e.subject check_edc736bcaab6_8.lead = .yes ∧ frameMatches check_edc736bcaab6_8 e = .yes ∧ e.excepted = .no ∧
      found check_edc736bcaab6_8 e true = true ∧ found check_edc736bcaab6_8 e false = false :=
  support_iff check_edc736bcaab6_8 e
example : tests check_edc736bcaab6_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第十四条（节选）　房地产转让或者变更，应当向不动产登记机构办理不动产变更登记。
主语或事项与履行记录
-/
def check_0b2ce50a859b_14 : Rule :=
  ⟨"房地产转让或者变更，", .subject, "应当向不动产登记机构办理不动产变更登记"⟩
theorem rule_0b2ce50a859b_14 (e : Evidence) :
    review check_0b2ce50a859b_14 e = .supports ↔ e.scope check_0b2ce50a859b_14.lead = .yes ∧
      e.subject check_0b2ce50a859b_14.lead = .yes ∧ frameMatches check_0b2ce50a859b_14 e = .yes ∧ e.excepted = .no ∧
      found check_0b2ce50a859b_14 e true = true ∧ found check_0b2ce50a859b_14 e false = false :=
  support_iff check_0b2ce50a859b_14 e
example : tests check_0b2ce50a859b_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第七条（节选）　根据土地利用总体规划，铁路、公路等交通沿线，城市和村庄、集镇建设用地周边的集中连片的耕地，应当优先划为基本农田保护区。
主语或事项与履行记录
-/
def check_9db4b5cfef9b_7 : Rule :=
  ⟨"根据土地利用总体规划，铁路、公路等交通沿线，城市和村庄、集镇建设用地周边的集中连片的耕地，", .subject, "应当优先划为基本农田保护区"⟩
theorem rule_9db4b5cfef9b_7 (e : Evidence) :
    review check_9db4b5cfef9b_7 e = .supports ↔ e.scope check_9db4b5cfef9b_7.lead = .yes ∧
      e.subject check_9db4b5cfef9b_7.lead = .yes ∧ frameMatches check_9db4b5cfef9b_7 e = .yes ∧ e.excepted = .no ∧
      found check_9db4b5cfef9b_7 e true = true ∧ found check_9db4b5cfef9b_7 e false = false :=
  support_iff check_9db4b5cfef9b_7 e
example : tests check_9db4b5cfef9b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十五条（节选）　有关部门在办理外来投资企业的资质评审、经营权限审批以及项目招标、业务承接等方面，应当与本省同类企业同等对待。
主语或事项与履行记录
-/
def check_29ddc9b31494_25 : Rule :=
  ⟨"有关部门在办理外来投资企业的资质评审、经营权限审批以及项目招标、业务承接等方面，", .subject, "应当与本省同类企业同等对待"⟩
theorem rule_29ddc9b31494_25 (e : Evidence) :
    review check_29ddc9b31494_25 e = .supports ↔ e.scope check_29ddc9b31494_25.lead = .yes ∧
      e.subject check_29ddc9b31494_25.lead = .yes ∧ frameMatches check_29ddc9b31494_25 e = .yes ∧ e.excepted = .no ∧
      found check_29ddc9b31494_25 e true = true ∧ found check_29ddc9b31494_25 e false = false :=
  support_iff check_29ddc9b31494_25 e
example : tests check_29ddc9b31494_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三十六条（节选）　县级以上人民政府对所属部门和下级人民政府，上级行政主管部门对下级行政主管部门执行本条例的情况应当加强督促、检查。
主语或事项与履行记录
-/
def check_29ddc9b31494_36 : Rule :=
  ⟨"县级以上人民政府对所属部门和下级人民政府，上级行政主管部门对下级行政主管部门执行本条例的情况", .subject, "应当加强督促、检查"⟩
theorem rule_29ddc9b31494_36 (e : Evidence) :
    review check_29ddc9b31494_36 e = .supports ↔ e.scope check_29ddc9b31494_36.lead = .yes ∧
      e.subject check_29ddc9b31494_36.lead = .yes ∧ frameMatches check_29ddc9b31494_36 e = .yes ∧ e.excepted = .no ∧
      found check_29ddc9b31494_36 e true = true ∧ found check_29ddc9b31494_36 e false = false :=
  support_iff check_29ddc9b31494_36 e
example : tests check_29ddc9b31494_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十三条（节选）　选举大会必须有应出席会议的人数的过半数，始得举行。
主语或事项与履行记录
-/
def check_ec663dc1983d_13 : Rule :=
  ⟨"选举大会", .subject, "必须有应出席会议的人数的过半数，始得举行"⟩
theorem rule_ec663dc1983d_13 (e : Evidence) :
    review check_ec663dc1983d_13 e = .supports ↔ e.scope check_ec663dc1983d_13.lead = .yes ∧
      e.subject check_ec663dc1983d_13.lead = .yes ∧ frameMatches check_ec663dc1983d_13 e = .yes ∧ e.excepted = .no ∧
      found check_ec663dc1983d_13 e true = true ∧ found check_ec663dc1983d_13 e false = false :=
  support_iff check_ec663dc1983d_13 e
example : tests check_ec663dc1983d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十九条（节选）　归国华侨联合会应当给予支持和帮助。
主语或事项与履行记录
-/
def check_e50a3e8d0d6a_29 : Rule :=
  ⟨"归国华侨联合会", .subject, "应当给予支持和帮助"⟩
theorem rule_e50a3e8d0d6a_29 (e : Evidence) :
    review check_e50a3e8d0d6a_29 e = .supports ↔ e.scope check_e50a3e8d0d6a_29.lead = .yes ∧
      e.subject check_e50a3e8d0d6a_29.lead = .yes ∧ frameMatches check_e50a3e8d0d6a_29 e = .yes ∧ e.excepted = .no ∧
      found check_e50a3e8d0d6a_29 e true = true ∧ found check_e50a3e8d0d6a_29 e false = false :=
  support_iff check_e50a3e8d0d6a_29 e
example : tests check_e50a3e8d0d6a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十五条（节选）　图书馆、科技馆、体育馆、艺术馆、博物馆、纪念馆等公共文化体育设施，应当对教师实行减免收费或者给予其他优待。
主语或事项与履行记录
-/
def check_de55a09ceed6_15 : Rule :=
  ⟨"图书馆、科技馆、体育馆、艺术馆、博物馆、纪念馆等公共文化体育设施，", .subject, "应当对教师实行减免收费或者给予其他优待"⟩
theorem rule_de55a09ceed6_15 (e : Evidence) :
    review check_de55a09ceed6_15 e = .supports ↔ e.scope check_de55a09ceed6_15.lead = .yes ∧
      e.subject check_de55a09ceed6_15.lead = .yes ∧ frameMatches check_de55a09ceed6_15 e = .yes ∧ e.excepted = .no ∧
      found check_de55a09ceed6_15 e true = true ∧ found check_de55a09ceed6_15 e false = false :=
  support_iff check_de55a09ceed6_15 e
example : tests check_de55a09ceed6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十一条（节选）　开展双语教学的小学国家课程和地方课程教科书经费，应当全部纳入义务教育经费保障范围。
主语或事项与履行记录
-/
def check_e0f5dbee46f3_21 : Rule :=
  ⟨"开展双语教学的小学国家课程和地方课程教科书经费，", .subject, "应当全部纳入义务教育经费保障范围"⟩
theorem rule_e0f5dbee46f3_21 (e : Evidence) :
    review check_e0f5dbee46f3_21 e = .supports ↔ e.scope check_e0f5dbee46f3_21.lead = .yes ∧
      e.subject check_e0f5dbee46f3_21.lead = .yes ∧ frameMatches check_e0f5dbee46f3_21 e = .yes ∧ e.excepted = .no ∧
      found check_e0f5dbee46f3_21 e true = true ∧ found check_e0f5dbee46f3_21 e false = false :=
  support_iff check_e0f5dbee46f3_21 e
example : tests check_e0f5dbee46f3_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十七条（节选）　县级以上人民政府安全监管、住房城乡建设、工商或者市场监管部门，县级以上地方总工会、企业联合会、工商业联合会及人民银行，应当协助同级人民政府人力资源社会保障行政部门建立用人单位劳动保障诚信评价体系。
主语或事项与履行记录
-/
def check_b1b055269ebd_27 : Rule :=
  ⟨"县级以上人民政府安全监管、住房城乡建设、工商或者市场监管部门，县级以上地方总工会、企业联合会、工商业联合会及人民银行，", .subject, "应当协助同级人民政府人力资源社会保障行政部门建立用人单位劳动保障诚信评价体系"⟩
theorem rule_b1b055269ebd_27 (e : Evidence) :
    review check_b1b055269ebd_27 e = .supports ↔ e.scope check_b1b055269ebd_27.lead = .yes ∧
      e.subject check_b1b055269ebd_27.lead = .yes ∧ frameMatches check_b1b055269ebd_27 e = .yes ∧ e.excepted = .no ∧
      found check_b1b055269ebd_27 e true = true ∧ found check_b1b055269ebd_27 e false = false :=
  support_iff check_b1b055269ebd_27 e
example : tests check_b1b055269ebd_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十四条（节选）　县级以上人民政府及其有关部门在抚仙湖保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_825220ef7a38_64 : Rule :=
  ⟨"县级以上人民政府及其有关部门在抚仙湖保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_825220ef7a38_64 (e : Evidence) :
    review check_825220ef7a38_64 e = .supports ↔ e.scope check_825220ef7a38_64.lead = .yes ∧
      e.subject check_825220ef7a38_64.lead = .yes ∧ frameMatches check_825220ef7a38_64 e = .yes ∧ e.excepted = .no ∧
      found check_825220ef7a38_64 e true = true ∧ found check_825220ef7a38_64 e false = false :=
  support_iff check_825220ef7a38_64 e
example : tests check_825220ef7a38_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十一条（节选）　接受委托承担接待业务的旅行社，应当依据委托合同向旅游者提供服务质量告知书。
主语或事项与履行记录
-/
def check_2b4b74dd4243_31 : Rule :=
  ⟨"接受委托承担接待业务的旅行社，", .subject, "应当依据委托合同向旅游者提供服务质量告知书"⟩
theorem rule_2b4b74dd4243_31 (e : Evidence) :
    review check_2b4b74dd4243_31 e = .supports ↔ e.scope check_2b4b74dd4243_31.lead = .yes ∧
      e.subject check_2b4b74dd4243_31.lead = .yes ∧ frameMatches check_2b4b74dd4243_31 e = .yes ∧ e.excepted = .no ∧
      found check_2b4b74dd4243_31 e true = true ∧ found check_2b4b74dd4243_31 e false = false :=
  support_iff check_2b4b74dd4243_31 e
example : tests check_2b4b74dd4243_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十六条（节选）　在星云湖生态保护核心区开展科研、考古、影视拍摄、大型水上体育活动，应当报经江川区人民政府湖泊管理机构批准。
主语或事项与履行记录
-/
def check_ca9129c41251_26 : Rule :=
  ⟨"在星云湖生态保护核心区开展科研、考古、影视拍摄、大型水上体育活动，", .subject, "应当报经江川区人民政府湖泊管理机构批准"⟩
theorem rule_ca9129c41251_26 (e : Evidence) :
    review check_ca9129c41251_26 e = .supports ↔ e.scope check_ca9129c41251_26.lead = .yes ∧
      e.subject check_ca9129c41251_26.lead = .yes ∧ frameMatches check_ca9129c41251_26 e = .yes ∧ e.excepted = .no ∧
      found check_ca9129c41251_26 e true = true ∧ found check_ca9129c41251_26 e false = false :=
  support_iff check_ca9129c41251_26 e
example : tests check_ca9129c41251_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十五条（节选）　县级以上人民政府及其有关部门在星云湖保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_ca9129c41251_65 : Rule :=
  ⟨"县级以上人民政府及其有关部门在星云湖保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_ca9129c41251_65 (e : Evidence) :
    review check_ca9129c41251_65 e = .supports ↔ e.scope check_ca9129c41251_65.lead = .yes ∧
      e.subject check_ca9129c41251_65.lead = .yes ∧ frameMatches check_ca9129c41251_65 e = .yes ∧ e.excepted = .no ∧
      found check_ca9129c41251_65 e true = true ∧ found check_ca9129c41251_65 e false = false :=
  support_iff check_ca9129c41251_65 e
example : tests check_ca9129c41251_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十四条（节选）　城市建成区的户外广告、霓虹灯、标语、展示牌、电子显示器、灯箱等设施，应当按照有关标准和规范设置。
主语或事项与履行记录
-/
def check_1b5e79f708cb_24 : Rule :=
  ⟨"城市建成区的户外广告、霓虹灯、标语、展示牌、电子显示器、灯箱等设施，", .subject, "应当按照有关标准和规范设置"⟩
theorem rule_1b5e79f708cb_24 (e : Evidence) :
    review check_1b5e79f708cb_24 e = .supports ↔ e.scope check_1b5e79f708cb_24.lead = .yes ∧
      e.subject check_1b5e79f708cb_24.lead = .yes ∧ frameMatches check_1b5e79f708cb_24 e = .yes ∧ e.excepted = .no ∧
      found check_1b5e79f708cb_24 e true = true ∧ found check_1b5e79f708cb_24 e false = false :=
  support_iff check_1b5e79f708cb_24 e
example : tests check_1b5e79f708cb_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十四条（节选）　县级以上人民政府及其有关部门在杞麓湖保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_3987c82b6028_64 : Rule :=
  ⟨"县级以上人民政府及其有关部门在杞麓湖保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_3987c82b6028_64 (e : Evidence) :
    review check_3987c82b6028_64 e = .supports ↔ e.scope check_3987c82b6028_64.lead = .yes ∧
      e.subject check_3987c82b6028_64.lead = .yes ∧ frameMatches check_3987c82b6028_64 e = .yes ∧ e.excepted = .no ∧
      found check_3987c82b6028_64 e true = true ∧ found check_3987c82b6028_64 e false = false :=
  support_iff check_3987c82b6028_64 e
example : tests check_3987c82b6028_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十三条（节选）　收购珍贵树木种子和省人民政府限制收购的林木种子，应当经省人民政府林业主管部门批准。
主语或事项与履行记录
-/
def check_b940776861cd_23 : Rule :=
  ⟨"收购珍贵树木种子和省人民政府限制收购的林木种子，", .subject, "应当经省人民政府林业主管部门批准"⟩
theorem rule_b940776861cd_23 (e : Evidence) :
    review check_b940776861cd_23 e = .supports ↔ e.scope check_b940776861cd_23.lead = .yes ∧
      e.subject check_b940776861cd_23.lead = .yes ∧ frameMatches check_b940776861cd_23 e = .yes ∧ e.excepted = .no ∧
      found check_b940776861cd_23 e true = true ∧ found check_b940776861cd_23 e false = false :=
  support_iff check_b940776861cd_23 e
example : tests check_b940776861cd_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十二条（节选）　国家档案馆应当配备与其职责和规模相适应的专业人员。
主语或事项与履行记录
-/
def check_771023c484ae_12 : Rule :=
  ⟨"国家档案馆", .subject, "应当配备与其职责和规模相适应的专业人员"⟩
theorem rule_771023c484ae_12 (e : Evidence) :
    review check_771023c484ae_12 e = .supports ↔ e.scope check_771023c484ae_12.lead = .yes ∧
      e.subject check_771023c484ae_12.lead = .yes ∧ frameMatches check_771023c484ae_12 e = .yes ∧ e.excepted = .no ∧
      found check_771023c484ae_12 e true = true ∧ found check_771023c484ae_12 e false = false :=
  support_iff check_771023c484ae_12 e
example : tests check_771023c484ae_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十六条（节选）　档案馆和其他档案保管单位提供利用的档案，应当以数字、缩微以及其他形式的档案复制件代替原件。
主语或事项与履行记录
-/
def check_771023c484ae_36 : Rule :=
  ⟨"档案馆和其他档案保管单位提供利用的档案，", .subject, "应当以数字、缩微以及其他形式的档案复制件代替原件"⟩
theorem rule_771023c484ae_36 (e : Evidence) :
    review check_771023c484ae_36 e = .supports ↔ e.scope check_771023c484ae_36.lead = .yes ∧
      e.subject check_771023c484ae_36.lead = .yes ∧ frameMatches check_771023c484ae_36 e = .yes ∧ e.excepted = .no ∧
      found check_771023c484ae_36 e true = true ∧ found check_771023c484ae_36 e false = false :=
  support_iff check_771023c484ae_36 e
example : tests check_771023c484ae_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十四条（节选）　电子档案应当来源可靠、程序规范、要素合规。
主语或事项与履行记录
-/
def check_771023c484ae_44 : Rule :=
  ⟨"电子档案", .subject, "应当来源可靠、程序规范、要素合规"⟩
theorem rule_771023c484ae_44 (e : Evidence) :
    review check_771023c484ae_44 e = .supports ↔ e.scope check_771023c484ae_44.lead = .yes ∧
      e.subject check_771023c484ae_44.lead = .yes ∧ frameMatches check_771023c484ae_44 e = .yes ∧ e.excepted = .no ∧
      found check_771023c484ae_44 e true = true ∧ found check_771023c484ae_44 e false = false :=
  support_iff check_771023c484ae_44 e
example : tests check_771023c484ae_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第八条（节选）　在主席团成员中，应当有建立民族乡的民族的公民。
主语或事项与履行记录
-/
def check_31b103bfedbe_8 : Rule :=
  ⟨"在主席团成员中，", .subject, "应当有建立民族乡的民族的公民"⟩
theorem rule_31b103bfedbe_8 (e : Evidence) :
    review check_31b103bfedbe_8 e = .supports ↔ e.scope check_31b103bfedbe_8.lead = .yes ∧
      e.subject check_31b103bfedbe_8.lead = .yes ∧ frameMatches check_31b103bfedbe_8 e = .yes ∧ e.excepted = .no ∧
      found check_31b103bfedbe_8 e true = true ∧ found check_31b103bfedbe_8 e false = false :=
  support_iff check_31b103bfedbe_8 e
example : tests check_31b103bfedbe_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四条（节选）　示范区建设应当以社会主义核心价值观为引领，增进各民族对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，加强各民族交往交流交融，构建各民族共有精神家园，铸牢中华民族共同体意识，创造共居、共学、共事、共乐的社会环境。
主语或事项与履行记录
-/
def check_2591f34581ed_4 : Rule :=
  ⟨"示范区建设", .subject, "应当以社会主义核心价值观为引领，增进各民族对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，加强各民族交往交流交融，构建各民族共有精神家园，铸牢中华民族共同体意识，创造共居、共学、共事、共乐的社会环境"⟩
theorem rule_2591f34581ed_4 (e : Evidence) :
    review check_2591f34581ed_4 e = .supports ↔ e.scope check_2591f34581ed_4.lead = .yes ∧
      e.subject check_2591f34581ed_4.lead = .yes ∧ frameMatches check_2591f34581ed_4 e = .yes ∧ e.excepted = .no ∧
      found check_2591f34581ed_4 e true = true ∧ found check_2591f34581ed_4 e false = false :=
  support_iff check_2591f34581ed_4 e
set_option maxRecDepth 4096 in
example : tests check_2591f34581ed_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第八条（节选）　水利工程应当明晰产权。
主语或事项与履行记录
-/
def check_9b95c1a0a03f_8 : Rule :=
  ⟨"水利工程", .subject, "应当明晰产权"⟩
theorem rule_9b95c1a0a03f_8 (e : Evidence) :
    review check_9b95c1a0a03f_8 e = .supports ↔ e.scope check_9b95c1a0a03f_8.lead = .yes ∧
      e.subject check_9b95c1a0a03f_8.lead = .yes ∧ frameMatches check_9b95c1a0a03f_8 e = .yes ∧ e.excepted = .no ∧
      found check_9b95c1a0a03f_8 e true = true ∧ found check_9b95c1a0a03f_8 e false = false :=
  support_iff check_9b95c1a0a03f_8 e
example : tests check_9b95c1a0a03f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十三条（节选）　市、县人民政府应当建立泸沽湖流域山水林田湖草沙一体化保护和系统治理的协同推进工作机制，实行自然恢复为主、自然恢复和人工修复相结合的系统治理，以天然林保护、面山植被恢复或者修复、荒漠化石漠化综合治理、河道生态构建、环湖湿地提升、湖内生态修复为重点，提升生态环境质量，防止水土流失，维护流域生态安全。
主语或事项与履行记录
-/
def check_73344a18beca_43 : Rule :=
  ⟨"市、县人民政府", .subject, "应当建立泸沽湖流域山水林田湖草沙一体化保护和系统治理的协同推进工作机制，实行自然恢复为主、自然恢复和人工修复相结合的系统治理，以天然林保护、面山植被恢复或者修复、荒漠化石漠化综合治理、河道生态构建、环湖湿地提升、湖内生态修复为重点，提升生态环境质量，防止水土流失，维护流域生态安全"⟩
theorem rule_73344a18beca_43 (e : Evidence) :
    review check_73344a18beca_43 e = .supports ↔ e.scope check_73344a18beca_43.lead = .yes ∧
      e.subject check_73344a18beca_43.lead = .yes ∧ frameMatches check_73344a18beca_43 e = .yes ∧ e.excepted = .no ∧
      found check_73344a18beca_43 e true = true ∧ found check_73344a18beca_43 e false = false :=
  support_iff check_73344a18beca_43 e
set_option maxRecDepth 4096 in
example : tests check_73344a18beca_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十一条（节选）　省、市制定涉及泸沽湖保护的地方性法规、政府规章，应当加强与四川省在立项、起草、调研、论证和实施等各个环节的沟通与协作，为协同保护泸沽湖提供法治保障。
主语或事项与履行记录
-/
def check_73344a18beca_61 : Rule :=
  ⟨"省、市制定涉及泸沽湖保护的地方性法规、政府规章，", .subject, "应当加强与四川省在立项、起草、调研、论证和实施等各个环节的沟通与协作，为协同保护泸沽湖提供法治保障"⟩
theorem rule_73344a18beca_61 (e : Evidence) :
    review check_73344a18beca_61 e = .supports ↔ e.scope check_73344a18beca_61.lead = .yes ∧
      e.subject check_73344a18beca_61.lead = .yes ∧ frameMatches check_73344a18beca_61 e = .yes ∧ e.excepted = .no ∧
      found check_73344a18beca_61 e true = true ∧ found check_73344a18beca_61 e false = false :=
  support_iff check_73344a18beca_61 e
example : tests check_73344a18beca_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十六条（节选）　县级以上人民政府及其有关部门在滇池保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_d6c95ee6fdca_76 : Rule :=
  ⟨"县级以上人民政府及其有关部门在滇池保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_d6c95ee6fdca_76 (e : Evidence) :
    review check_d6c95ee6fdca_76 e = .supports ↔ e.scope check_d6c95ee6fdca_76.lead = .yes ∧
      e.subject check_d6c95ee6fdca_76.lead = .yes ∧ frameMatches check_d6c95ee6fdca_76 e = .yes ∧ e.excepted = .no ∧
      found check_d6c95ee6fdca_76 e true = true ∧ found check_d6c95ee6fdca_76 e false = false :=
  support_iff check_d6c95ee6fdca_76 e
example : tests check_d6c95ee6fdca_76 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第十七条（节选）　在保护范围内应当推广使用电、气、太阳能等清洁能源，推进污水、烟尘达标排放，生活垃圾无害化处理。
主语或事项与履行记录
-/
def check_f3783eef4937_17 : Rule :=
  ⟨"在保护范围内", .subject, "应当推广使用电、气、太阳能等清洁能源，推进污水、烟尘达标排放，生活垃圾无害化处理"⟩
theorem rule_f3783eef4937_17 (e : Evidence) :
    review check_f3783eef4937_17 e = .supports ↔ e.scope check_f3783eef4937_17.lead = .yes ∧
      e.subject check_f3783eef4937_17.lead = .yes ∧ frameMatches check_f3783eef4937_17 e = .yes ∧ e.excepted = .no ∧
      found check_f3783eef4937_17 e true = true ∧ found check_f3783eef4937_17 e false = false :=
  support_iff check_f3783eef4937_17 e
example : tests check_f3783eef4937_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十九条（节选）　城市绿化应当因地制宜，实行平面绿化与墙面、屋顶等立体绿化相结合，推广应用节水、节地、节材新技术。
主语或事项与履行记录
-/
def check_b9e686adc1df_29 : Rule :=
  ⟨"城市绿化", .subject, "应当因地制宜，实行平面绿化与墙面、屋顶等立体绿化相结合，推广应用节水、节地、节材新技术"⟩
theorem rule_b9e686adc1df_29 (e : Evidence) :
    review check_b9e686adc1df_29 e = .supports ↔ e.scope check_b9e686adc1df_29.lead = .yes ∧
      e.subject check_b9e686adc1df_29.lead = .yes ∧ frameMatches check_b9e686adc1df_29 e = .yes ∧ e.excepted = .no ∧
      found check_b9e686adc1df_29 e true = true ∧ found check_b9e686adc1df_29 e false = false :=
  support_iff check_b9e686adc1df_29 e
example : tests check_b9e686adc1df_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第八条（节选）　运输珍贵树种，必须持有省林业行政主管部门或者其授权单位核发的特种运输证件。
主语或事项与履行记录
-/
def check_6f346e22ed29_8 : Rule :=
  ⟨"运输珍贵树种，", .subject, "必须持有省林业行政主管部门或者其授权单位核发的特种运输证件"⟩
theorem rule_6f346e22ed29_8 (e : Evidence) :
    review check_6f346e22ed29_8 e = .supports ↔ e.scope check_6f346e22ed29_8.lead = .yes ∧
      e.subject check_6f346e22ed29_8.lead = .yes ∧ frameMatches check_6f346e22ed29_8 e = .yes ∧ e.excepted = .no ∧
      found check_6f346e22ed29_8 e true = true ∧ found check_6f346e22ed29_8 e false = false :=
  support_iff check_6f346e22ed29_8 e
example : tests check_6f346e22ed29_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十条（节选）　地方性法规规定严重失信主体名单制度，应当同时规定名单认定标准。
主语或事项与履行记录
-/
def check_646339c1cae0_30 : Rule :=
  ⟨"地方性法规规定严重失信主体名单制度，", .subject, "应当同时规定名单认定标准"⟩
theorem rule_646339c1cae0_30 (e : Evidence) :
    review check_646339c1cae0_30 e = .supports ↔ e.scope check_646339c1cae0_30.lead = .yes ∧
      e.subject check_646339c1cae0_30.lead = .yes ∧ frameMatches check_646339c1cae0_30 e = .yes ∧ e.excepted = .no ∧
      found check_646339c1cae0_30 e true = true ∧ found check_646339c1cae0_30 e false = false :=
  support_iff check_646339c1cae0_30 e
example : tests check_646339c1cae0_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四条（节选）　补入程海的水资源，其水质应当达到或者优于国家地表水Ⅲ类水标准。
主语或事项与履行记录
-/
def check_aa0082819e1f_4 : Rule :=
  ⟨"补入程海的水资源，其水质", .subject, "应当达到或者优于国家地表水Ⅲ类水标准"⟩
theorem rule_aa0082819e1f_4 (e : Evidence) :
    review check_aa0082819e1f_4 e = .supports ↔ e.scope check_aa0082819e1f_4.lead = .yes ∧
      e.subject check_aa0082819e1f_4.lead = .yes ∧ frameMatches check_aa0082819e1f_4 e = .yes ∧ e.excepted = .no ∧
      found check_aa0082819e1f_4 e true = true ∧ found check_aa0082819e1f_4 e false = false :=
  support_iff check_aa0082819e1f_4 e
example : tests check_aa0082819e1f_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十四条（节选）　县级以上人民政府及其有关部门在程海保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_aa0082819e1f_64 : Rule :=
  ⟨"县级以上人民政府及其有关部门在程海保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_aa0082819e1f_64 (e : Evidence) :
    review check_aa0082819e1f_64 e = .supports ↔ e.scope check_aa0082819e1f_64.lead = .yes ∧
      e.subject check_aa0082819e1f_64.lead = .yes ∧ frameMatches check_aa0082819e1f_64 e = .yes ∧ e.excepted = .no ∧
      found check_aa0082819e1f_64 e true = true ∧ found check_aa0082819e1f_64 e false = false :=
  support_iff check_aa0082819e1f_64 e
example : tests check_aa0082819e1f_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第五条（节选）　在全省应当建立、健全职业学校教育与职业培训并举，初等、中等、高等职业教育相互衔接，并与其他教育相互沟通、协调发展的职业教育体系。
主语或事项与履行记录
-/
def check_89cfef37425b_5 : Rule :=
  ⟨"在全省", .subject, "应当建立、健全职业学校教育与职业培训并举，初等、中等、高等职业教育相互衔接，并与其他教育相互沟通、协调发展的职业教育体系"⟩
theorem rule_89cfef37425b_5 (e : Evidence) :
    review check_89cfef37425b_5 e = .supports ↔ e.scope check_89cfef37425b_5.lead = .yes ∧
      e.subject check_89cfef37425b_5.lead = .yes ∧ frameMatches check_89cfef37425b_5 e = .yes ∧ e.excepted = .no ∧
      found check_89cfef37425b_5 e true = true ∧ found check_89cfef37425b_5 e false = false :=
  support_iff check_89cfef37425b_5 e
example : tests check_89cfef37425b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十一条（节选）　职业学校和职业培训机构发布招生广告，应当报经批准其设立的教育或者劳动行政部门办理审批手续。
主语或事项与履行记录
-/
def check_89cfef37425b_11 : Rule :=
  ⟨"职业学校和职业培训机构发布招生广告，", .subject, "应当报经批准其设立的教育或者劳动行政部门办理审批手续"⟩
theorem rule_89cfef37425b_11 (e : Evidence) :
    review check_89cfef37425b_11 e = .supports ↔ e.scope check_89cfef37425b_11.lead = .yes ∧
      e.subject check_89cfef37425b_11.lead = .yes ∧ frameMatches check_89cfef37425b_11 e = .yes ∧ e.excepted = .no ∧
      found check_89cfef37425b_11 e true = true ∧ found check_89cfef37425b_11 e false = false :=
  support_iff check_89cfef37425b_11 e
example : tests check_89cfef37425b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十四条（节选）　行业协会修改章程，应当将章程修改决议或者决定和经法定代表人签署的章程修改草案报登记管理机关核准。
主语或事项与履行记录
-/
def check_a92ef30ec1ab_14 : Rule :=
  ⟨"行业协会修改章程，", .subject, "应当将章程修改决议或者决定和经法定代表人签署的章程修改草案报登记管理机关核准"⟩
theorem rule_a92ef30ec1ab_14 (e : Evidence) :
    review check_a92ef30ec1ab_14 e = .supports ↔ e.scope check_a92ef30ec1ab_14.lead = .yes ∧
      e.subject check_a92ef30ec1ab_14.lead = .yes ∧ frameMatches check_a92ef30ec1ab_14 e = .yes ∧ e.excepted = .no ∧
      found check_a92ef30ec1ab_14 e true = true ∧ found check_a92ef30ec1ab_14 e false = false :=
  support_iff check_a92ef30ec1ab_14 e
example : tests check_a92ef30ec1ab_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十三条（节选）　行业协会的机构、人事、资产、财务，应当与国家机关、企业事业单位和会员单位分开。
主语或事项与履行记录
-/
def check_a92ef30ec1ab_33 : Rule :=
  ⟨"行业协会的机构、人事、资产、财务，", .subject, "应当与国家机关、企业事业单位和会员单位分开"⟩
theorem rule_a92ef30ec1ab_33 (e : Evidence) :
    review check_a92ef30ec1ab_33 e = .supports ↔ e.scope check_a92ef30ec1ab_33.lead = .yes ∧
      e.subject check_a92ef30ec1ab_33.lead = .yes ∧ frameMatches check_a92ef30ec1ab_33 e = .yes ∧ e.excepted = .no ∧
      found check_a92ef30ec1ab_33 e true = true ∧ found check_a92ef30ec1ab_33 e false = false :=
  support_iff check_a92ef30ec1ab_33 e
example : tests check_a92ef30ec1ab_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第八条（节选）　选票应当按姓名笔划为序排列。
主语或事项与履行记录
-/
def check_e154f41831cd_8 : Rule :=
  ⟨"选票", .subject, "应当按姓名笔划为序排列"⟩
theorem rule_e154f41831cd_8 (e : Evidence) :
    review check_e154f41831cd_8 e = .supports ↔ e.scope check_e154f41831cd_8.lead = .yes ∧
      e.subject check_e154f41831cd_8.lead = .yes ∧ frameMatches check_e154f41831cd_8 e = .yes ∧ e.excepted = .no ∧
      found check_e154f41831cd_8 e true = true ∧ found check_e154f41831cd_8 e false = false :=
  support_iff check_e154f41831cd_8 e
example : tests check_e154f41831cd_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十二条（节选）　法律、法规规定限运和凭证运输的货物，应当办理准运手续，并随车携带准运凭证。
主语或事项与履行记录
-/
def check_6110da471c08_22 : Rule :=
  ⟨"法律、法规规定限运和凭证运输的货物，", .subject, "应当办理准运手续，并随车携带准运凭证"⟩
theorem rule_6110da471c08_22 (e : Evidence) :
    review check_6110da471c08_22 e = .supports ↔ e.scope check_6110da471c08_22.lead = .yes ∧
      e.subject check_6110da471c08_22.lead = .yes ∧ frameMatches check_6110da471c08_22 e = .yes ∧ e.excepted = .no ∧
      found check_6110da471c08_22 e true = true ∧ found check_6110da471c08_22 e false = false :=
  support_iff check_6110da471c08_22 e
example : tests check_6110da471c08_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第九条（节选）　城市新区和村镇建设、旧城改造，机场、车站、港口、高等院校、城市社区、风景名胜区等，应当按照城乡规划、邮政普遍服务和特殊服务专项规划的要求，同步建设或者设置邮政服务设施。
主语或事项与履行记录
-/
def check_5332dcce0624_9 : Rule :=
  ⟨"城市新区和村镇建设、旧城改造，机场、车站、港口、高等院校、城市社区、风景名胜区等，", .subject, "应当按照城乡规划、邮政普遍服务和特殊服务专项规划的要求，同步建设或者设置邮政服务设施"⟩
theorem rule_5332dcce0624_9 (e : Evidence) :
    review check_5332dcce0624_9 e = .supports ↔ e.scope check_5332dcce0624_9.lead = .yes ∧
      e.subject check_5332dcce0624_9.lead = .yes ∧ frameMatches check_5332dcce0624_9 e = .yes ∧ e.excepted = .no ∧
      found check_5332dcce0624_9 e true = true ∧ found check_5332dcce0624_9 e false = false :=
  support_iff check_5332dcce0624_9 e
example : tests check_5332dcce0624_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第四条（节选）　入湖河道水质应当严格管控，按照水功能区水质目标实施分类保护，以保护水资源、防治水污染、改善水环境、修复水生态为重点，打造入湖清水通道，保障湖泊水质和生态安全。
主语或事项与履行记录
-/
def check_4579c6346962_4 : Rule :=
  ⟨"入湖河道水质", .subject, "应当严格管控，按照水功能区水质目标实施分类保护，以保护水资源、防治水污染、改善水环境、修复水生态为重点，打造入湖清水通道，保障湖泊水质和生态安全"⟩
theorem rule_4579c6346962_4 (e : Evidence) :
    review check_4579c6346962_4 e = .supports ↔ e.scope check_4579c6346962_4.lead = .yes ∧
      e.subject check_4579c6346962_4.lead = .yes ∧ frameMatches check_4579c6346962_4 e = .yes ∧ e.excepted = .no ∧
      found check_4579c6346962_4 e true = true ∧ found check_4579c6346962_4 e false = false :=
  support_iff check_4579c6346962_4 e
example : tests check_4579c6346962_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十六条（节选）　县级以上人民政府及其有关部门、管理机构在阳宗海保护治理工作中，应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用。
主语或事项与履行记录
-/
def check_a6c1c93fcfac_66 : Rule :=
  ⟨"县级以上人民政府及其有关部门、管理机构在阳宗海保护治理工作中，", .subject, "应当自觉接受生态环境保护督察、巡视巡察、人大监督、民主监督、河（湖）长制工作督察等监督，落实监督整改要求，强化监督结果运用"⟩
theorem rule_a6c1c93fcfac_66 (e : Evidence) :
    review check_a6c1c93fcfac_66 e = .supports ↔ e.scope check_a6c1c93fcfac_66.lead = .yes ∧
      e.subject check_a6c1c93fcfac_66.lead = .yes ∧ frameMatches check_a6c1c93fcfac_66 e = .yes ∧ e.excepted = .no ∧
      found check_a6c1c93fcfac_66 e true = true ∧ found check_a6c1c93fcfac_66 e false = false :=
  support_iff check_a6c1c93fcfac_66 e
example : tests check_a6c1c93fcfac_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十五条（节选）　签订或者履行集体合同发生争议时，双方应当维护正常的生产和工作秩序。
办理场合与履行记录
-/
def check_400fe869816a_25 : Rule :=
  ⟨"签订或者履行集体合同发生争议时，双方", .event, "应当维护正常的生产和工作秩序"⟩
theorem rule_400fe869816a_25 (e : Evidence) :
    review check_400fe869816a_25 e = .supports ↔ e.scope check_400fe869816a_25.lead = .yes ∧
      e.subject check_400fe869816a_25.lead = .yes ∧ frameMatches check_400fe869816a_25 e = .yes ∧ e.excepted = .no ∧
      found check_400fe869816a_25 e true = true ∧ found check_400fe869816a_25 e false = false :=
  support_iff check_400fe869816a_25 e
example : tests check_400fe869816a_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
