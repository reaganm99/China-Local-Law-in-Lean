import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四条（节选）　片区应当根据自身特色和国家规定的功能定位，实现优势互补、错位发展，合作联动、协同开放，相互促进。
主语或事项与履行记录
-/
def check_3add263d9e0c_4 : Rule :=
  ⟨"片区", .subject, "应当根据自身特色和国家规定的功能定位，实现优势互补、错位发展，合作联动、协同开放，相互促进"⟩
theorem rule_3add263d9e0c_4 (e : Evidence) :
    review check_3add263d9e0c_4 e = .supports ↔ e.scope check_3add263d9e0c_4.lead = .yes ∧
      e.subject check_3add263d9e0c_4.lead = .yes ∧ frameMatches check_3add263d9e0c_4 e = .yes ∧ e.excepted = .no ∧
      found check_3add263d9e0c_4 e true = true ∧ found check_3add263d9e0c_4 e false = false :=
  support_iff check_3add263d9e0c_4 e
example : tests check_3add263d9e0c_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十四条（节选）　自贸试验区应当借鉴市场运行、管理模式等方面的国际通行规则和国际惯例，坚持运用法治思维、法治方式，开展管理体制、投资、贸易等领域的改革创新，为自贸试验区建设提供优质、高效的法治保障。
主语或事项与履行记录
-/
def check_3add263d9e0c_64 : Rule :=
  ⟨"自贸试验区", .subject, "应当借鉴市场运行、管理模式等方面的国际通行规则和国际惯例，坚持运用法治思维、法治方式，开展管理体制、投资、贸易等领域的改革创新，为自贸试验区建设提供优质、高效的法治保障"⟩
theorem rule_3add263d9e0c_64 (e : Evidence) :
    review check_3add263d9e0c_64 e = .supports ↔ e.scope check_3add263d9e0c_64.lead = .yes ∧
      e.subject check_3add263d9e0c_64.lead = .yes ∧ frameMatches check_3add263d9e0c_64 e = .yes ∧ e.excepted = .no ∧
      found check_3add263d9e0c_64 e true = true ∧ found check_3add263d9e0c_64 e false = false :=
  support_iff check_3add263d9e0c_64 e
example : tests check_3add263d9e0c_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十九条（节选）　自贸试验区应当优化监管方式，科学合理设定监管执法检查频次，降低企业合规成本。
主语或事项与履行记录
-/
def check_3add263d9e0c_69 : Rule :=
  ⟨"自贸试验区", .subject, "应当优化监管方式，科学合理设定监管执法检查频次，降低企业合规成本"⟩
theorem rule_3add263d9e0c_69 (e : Evidence) :
    review check_3add263d9e0c_69 e = .supports ↔ e.scope check_3add263d9e0c_69.lead = .yes ∧
      e.subject check_3add263d9e0c_69.lead = .yes ∧ frameMatches check_3add263d9e0c_69 e = .yes ∧ e.excepted = .no ∧
      found check_3add263d9e0c_69 e true = true ∧ found check_3add263d9e0c_69 e false = false :=
  support_iff check_3add263d9e0c_69 e
example : tests check_3add263d9e0c_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十二条（节选）　试验区应当加快落实长江三角洲区域一体化发展等国家战略，加强与长江三角洲等区域在资本、技术、人才、市场等方面的合作，推动发展规划、基础设施、公共服务、创新要素等方面衔接互通，实现试验区资源要素的优化配置。
主语或事项与履行记录
-/
def check_7fc69fc23cde_12 : Rule :=
  ⟨"试验区", .subject, "应当加快落实长江三角洲区域一体化发展等国家战略，加强与长江三角洲等区域在资本、技术、人才、市场等方面的合作，推动发展规划、基础设施、公共服务、创新要素等方面衔接互通，实现试验区资源要素的优化配置"⟩
theorem rule_7fc69fc23cde_12 (e : Evidence) :
    review check_7fc69fc23cde_12 e = .supports ↔ e.scope check_7fc69fc23cde_12.lead = .yes ∧
      e.subject check_7fc69fc23cde_12.lead = .yes ∧ frameMatches check_7fc69fc23cde_12 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_12 e true = true ∧ found check_7fc69fc23cde_12 e false = false :=
  support_iff check_7fc69fc23cde_12 e
example : tests check_7fc69fc23cde_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十五条（节选）　试验区应当深化与台湾地区在文化、旅游、体育和宗教等领域的交流合作。
主语或事项与履行记录
-/
def check_7fc69fc23cde_45 : Rule :=
  ⟨"试验区", .subject, "应当深化与台湾地区在文化、旅游、体育和宗教等领域的交流合作"⟩
theorem rule_7fc69fc23cde_45 (e : Evidence) :
    review check_7fc69fc23cde_45 e = .supports ↔ e.scope check_7fc69fc23cde_45.lead = .yes ∧
      e.subject check_7fc69fc23cde_45.lead = .yes ∧ frameMatches check_7fc69fc23cde_45 e = .yes ∧ e.excepted = .no ∧
      found check_7fc69fc23cde_45 e true = true ∧ found check_7fc69fc23cde_45 e false = false :=
  support_iff check_7fc69fc23cde_45 e
example : tests check_7fc69fc23cde_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十条（节选）　县级以上地方人民政府支持企业发展的其他相关专项资金，应当适当向中小企业倾斜，主要用于中小企业，重点扶持中小企业技术创新、经营创新、服务创新以及循环经济、节能减排和清洁生产等活动。
主语或事项与履行记录
-/
def check_9d2013bf8d66_10 : Rule :=
  ⟨"县级以上地方人民政府支持企业发展的其他相关专项资金，", .subject, "应当适当向中小企业倾斜，主要用于中小企业，重点扶持中小企业技术创新、经营创新、服务创新以及循环经济、节能减排和清洁生产等活动"⟩
theorem rule_9d2013bf8d66_10 (e : Evidence) :
    review check_9d2013bf8d66_10 e = .supports ↔ e.scope check_9d2013bf8d66_10.lead = .yes ∧
      e.subject check_9d2013bf8d66_10.lead = .yes ∧ frameMatches check_9d2013bf8d66_10 e = .yes ∧ e.excepted = .no ∧
      found check_9d2013bf8d66_10 e true = true ∧ found check_9d2013bf8d66_10 e false = false :=
  support_iff check_9d2013bf8d66_10 e
example : tests check_9d2013bf8d66_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第九条（节选）　人口与计划生育实施方案应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，加强母婴保健和婴幼儿照护服务，促进家庭发展的具体措施。
主语或事项与履行记录
-/
def check_eb2e8e50a99c_9 : Rule :=
  ⟨"人口与计划生育实施方案", .subject, "应当规定调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，加强母婴保健和婴幼儿照护服务，促进家庭发展的具体措施"⟩
theorem rule_eb2e8e50a99c_9 (e : Evidence) :
    review check_eb2e8e50a99c_9 e = .supports ↔ e.scope check_eb2e8e50a99c_9.lead = .yes ∧
      e.subject check_eb2e8e50a99c_9.lead = .yes ∧ frameMatches check_eb2e8e50a99c_9 e = .yes ∧ e.excepted = .no ∧
      found check_eb2e8e50a99c_9 e true = true ∧ found check_eb2e8e50a99c_9 e false = false :=
  support_iff check_eb2e8e50a99c_9 e
example : tests check_eb2e8e50a99c_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十六条（节选）　城市应当依托社区，建立属地管理、单位负责、居民自治、社区服务的人口与计划生育工作管理机制，将人口与计划生育工作纳入社区管理和服务体系。
主语或事项与履行记录
-/
def check_eb2e8e50a99c_16 : Rule :=
  ⟨"城市", .subject, "应当依托社区，建立属地管理、单位负责、居民自治、社区服务的人口与计划生育工作管理机制，将人口与计划生育工作纳入社区管理和服务体系"⟩
theorem rule_eb2e8e50a99c_16 (e : Evidence) :
    review check_eb2e8e50a99c_16 e = .supports ↔ e.scope check_eb2e8e50a99c_16.lead = .yes ∧
      e.subject check_eb2e8e50a99c_16.lead = .yes ∧ frameMatches check_eb2e8e50a99c_16 e = .yes ∧ e.excepted = .no ∧
      found check_eb2e8e50a99c_16 e true = true ∧ found check_eb2e8e50a99c_16 e false = false :=
  support_iff check_eb2e8e50a99c_16 e
example : tests check_eb2e8e50a99c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第八条（节选）　专门委员会的组成人员中，应当有一定数量的常务委员会组成人员。
主语或事项与履行记录
-/
def check_e2fabd448f96_8 : Rule :=
  ⟨"专门委员会的组成人员中，", .subject, "应当有一定数量的常务委员会组成人员"⟩
theorem rule_e2fabd448f96_8 (e : Evidence) :
    review check_e2fabd448f96_8 e = .supports ↔ e.scope check_e2fabd448f96_8.lead = .yes ∧
      e.subject check_e2fabd448f96_8.lead = .yes ∧ frameMatches check_e2fabd448f96_8 e = .yes ∧ e.excepted = .no ∧
      found check_e2fabd448f96_8 e true = true ∧ found check_e2fabd448f96_8 e false = false :=
  support_iff check_e2fabd448f96_8 e
example : tests check_e2fabd448f96_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十条（节选）　常务委员会通过的人事任免事项，应当印送有关机关。
主语或事项与履行记录
-/
def check_4ed353778875_60 : Rule :=
  ⟨"常务委员会通过的人事任免事项，", .subject, "应当印送有关机关"⟩
theorem rule_4ed353778875_60 (e : Evidence) :
    review check_4ed353778875_60 e = .supports ↔ e.scope check_4ed353778875_60.lead = .yes ∧
      e.subject check_4ed353778875_60.lead = .yes ∧ frameMatches check_4ed353778875_60 e = .yes ∧ e.excepted = .no ∧
      found check_4ed353778875_60 e true = true ∧ found check_4ed353778875_60 e false = false :=
  support_iff check_4ed353778875_60 e
example : tests check_4ed353778875_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第六十六条（节选）　常务委员会会议文件、常务委员会组成人员审议发言记录、会议简报、表决结果、选举得票情况、审议意见、满意度测评结果等，应当存入档案。
主语或事项与履行记录
-/
def check_4ed353778875_66 : Rule :=
  ⟨"常务委员会会议文件、常务委员会组成人员审议发言记录、会议简报、表决结果、选举得票情况、审议意见、满意度测评结果等，", .subject, "应当存入档案"⟩
theorem rule_4ed353778875_66 (e : Evidence) :
    review check_4ed353778875_66 e = .supports ↔ e.scope check_4ed353778875_66.lead = .yes ∧
      e.subject check_4ed353778875_66.lead = .yes ∧ frameMatches check_4ed353778875_66 e = .yes ∧ e.excepted = .no ∧
      found check_4ed353778875_66 e true = true ∧ found check_4ed353778875_66 e false = false :=
  support_iff check_4ed353778875_66 e
example : tests check_4ed353778875_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十二条（节选）　代表在省人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_294b2a91c307_62 : Rule :=
  ⟨"代表在省人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_294b2a91c307_62 (e : Evidence) :
    review check_294b2a91c307_62 e = .supports ↔ e.scope check_294b2a91c307_62.lead = .yes ∧
      e.subject check_294b2a91c307_62.lead = .yes ∧ frameMatches check_294b2a91c307_62 e = .yes ∧ e.excepted = .no ∧
      found check_294b2a91c307_62 e true = true ∧ found check_294b2a91c307_62 e false = false :=
  support_iff check_294b2a91c307_62 e
example : tests check_294b2a91c307_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十八条（节选）　税务机关应当依法精简办税资料和流程，拓展线上、移动、邮寄、自助等服务方式，推广使用电子发票和全程网上办税，按照国家统一部署有序推行相关税费合并申报及缴纳，推动申报缴税、社保缴费、企业开办迁移注销清税等税费业务智能化服务，压减纳税次数和缴纳税费时间，持续提升税收服务质量和效率。
主语或事项与履行记录
-/
def check_db1269d466ad_48 : Rule :=
  ⟨"税务机关", .subject, "应当依法精简办税资料和流程，拓展线上、移动、邮寄、自助等服务方式，推广使用电子发票和全程网上办税，按照国家统一部署有序推行相关税费合并申报及缴纳，推动申报缴税、社保缴费、企业开办迁移注销清税等税费业务智能化服务，压减纳税次数和缴纳税费时间，持续提升税收服务质量和效率"⟩
theorem rule_db1269d466ad_48 (e : Evidence) :
    review check_db1269d466ad_48 e = .supports ↔ e.scope check_db1269d466ad_48.lead = .yes ∧
      e.subject check_db1269d466ad_48.lead = .yes ∧ frameMatches check_db1269d466ad_48 e = .yes ∧ e.excepted = .no ∧
      found check_db1269d466ad_48 e true = true ∧ found check_db1269d466ad_48 e false = false :=
  support_iff check_db1269d466ad_48 e
set_option maxRecDepth 4096 in
example : tests check_db1269d466ad_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十七条（节选）　一体化在线政务服务平台应当为行政机关和申请人提供统一的电子签名、电子印章、电子证照、电子档案服务。
主语或事项与履行记录
-/
def check_7f9882335c0b_17 : Rule :=
  ⟨"一体化在线政务服务平台", .subject, "应当为行政机关和申请人提供统一的电子签名、电子印章、电子证照、电子档案服务"⟩
theorem rule_7f9882335c0b_17 (e : Evidence) :
    review check_7f9882335c0b_17 e = .supports ↔ e.scope check_7f9882335c0b_17.lead = .yes ∧
      e.subject check_7f9882335c0b_17.lead = .yes ∧ frameMatches check_7f9882335c0b_17 e = .yes ∧ e.excepted = .no ∧
      found check_7f9882335c0b_17 e true = true ∧ found check_7f9882335c0b_17 e false = false :=
  support_iff check_7f9882335c0b_17 e
example : tests check_7f9882335c0b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十三条（节选）　国家机关办理信访事项应当事实清楚、证据确凿、程序合法、处理恰当、手续完备。
主语或事项与履行记录
-/
def check_b6b5b679d27a_33 : Rule :=
  ⟨"国家机关办理信访事项", .subject, "应当事实清楚、证据确凿、程序合法、处理恰当、手续完备"⟩
theorem rule_b6b5b679d27a_33 (e : Evidence) :
    review check_b6b5b679d27a_33 e = .supports ↔ e.scope check_b6b5b679d27a_33.lead = .yes ∧
      e.subject check_b6b5b679d27a_33.lead = .yes ∧ frameMatches check_b6b5b679d27a_33 e = .yes ∧ e.excepted = .no ∧
      found check_b6b5b679d27a_33 e true = true ∧ found check_b6b5b679d27a_33 e false = false :=
  support_iff check_b6b5b679d27a_33 e
example : tests check_b6b5b679d27a_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十九条（节选）　政府设立的公共图书馆应当根据老年人、残疾人等群体的特点配置适合其需要的文献信息，配备无障碍设施设备，开设老年人、视力障碍残疾人阅览区（室），提供盲文图书以及有声读物、语音读屏、大字阅读等设备和软件，畅通网络、电话和人工预约等渠道，提供人工帮扶服务。
主语或事项与履行记录
-/
def check_4e288de2f90d_29 : Rule :=
  ⟨"政府设立的公共图书馆", .subject, "应当根据老年人、残疾人等群体的特点配置适合其需要的文献信息，配备无障碍设施设备，开设老年人、视力障碍残疾人阅览区（室），提供盲文图书以及有声读物、语音读屏、大字阅读等设备和软件，畅通网络、电话和人工预约等渠道，提供人工帮扶服务"⟩
theorem rule_4e288de2f90d_29 (e : Evidence) :
    review check_4e288de2f90d_29 e = .supports ↔ e.scope check_4e288de2f90d_29.lead = .yes ∧
      e.subject check_4e288de2f90d_29.lead = .yes ∧ frameMatches check_4e288de2f90d_29 e = .yes ∧ e.excepted = .no ∧
      found check_4e288de2f90d_29 e true = true ∧ found check_4e288de2f90d_29 e false = false :=
  support_iff check_4e288de2f90d_29 e
set_option maxRecDepth 4096 in
example : tests check_4e288de2f90d_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十三条（节选）　政府设立的公共图书馆应当立足馆藏资源，依托非物质文化遗产、红色资源等文献信息举办主题展览和讲座，开发文创产品，开展研学旅游等活动，推进文化和旅游融合发展。
主语或事项与履行记录
-/
def check_4e288de2f90d_33 : Rule :=
  ⟨"政府设立的公共图书馆", .subject, "应当立足馆藏资源，依托非物质文化遗产、红色资源等文献信息举办主题展览和讲座，开发文创产品，开展研学旅游等活动，推进文化和旅游融合发展"⟩
theorem rule_4e288de2f90d_33 (e : Evidence) :
    review check_4e288de2f90d_33 e = .supports ↔ e.scope check_4e288de2f90d_33.lead = .yes ∧
      e.subject check_4e288de2f90d_33.lead = .yes ∧ frameMatches check_4e288de2f90d_33 e = .yes ∧ e.excepted = .no ∧
      found check_4e288de2f90d_33 e true = true ∧ found check_4e288de2f90d_33 e false = false :=
  support_iff check_4e288de2f90d_33 e
example : tests check_4e288de2f90d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十九条（节选）　公路建设单位进行公路建设，应当与承担公路勘察设计、施工、监理、咨询等单位依法分别签订合同，明确双方的权利和义务。
主语或事项与履行记录
-/
def check_e1ae4f51926f_19 : Rule :=
  ⟨"公路建设单位进行公路建设，", .subject, "应当与承担公路勘察设计、施工、监理、咨询等单位依法分别签订合同，明确双方的权利和义务"⟩
theorem rule_e1ae4f51926f_19 (e : Evidence) :
    review check_e1ae4f51926f_19 e = .supports ↔ e.scope check_e1ae4f51926f_19.lead = .yes ∧
      e.subject check_e1ae4f51926f_19.lead = .yes ∧ frameMatches check_e1ae4f51926f_19 e = .yes ∧ e.excepted = .no ∧
      found check_e1ae4f51926f_19 e true = true ∧ found check_e1ae4f51926f_19 e false = false :=
  support_iff check_e1ae4f51926f_19 e
example : tests check_e1ae4f51926f_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十六条（节选）　依法筹集的公路养护资金，应当专项用于公路的日常养护、养护工程和养护管理。
主语或事项与履行记录
-/
def check_e1ae4f51926f_26 : Rule :=
  ⟨"依法筹集的公路养护资金，", .subject, "应当专项用于公路的日常养护、养护工程和养护管理"⟩
theorem rule_e1ae4f51926f_26 (e : Evidence) :
    review check_e1ae4f51926f_26 e = .supports ↔ e.scope check_e1ae4f51926f_26.lead = .yes ∧
      e.subject check_e1ae4f51926f_26.lead = .yes ∧ frameMatches check_e1ae4f51926f_26 e = .yes ∧ e.excepted = .no ∧
      found check_e1ae4f51926f_26 e true = true ∧ found check_e1ae4f51926f_26 e false = false :=
  support_iff check_e1ae4f51926f_26 e
example : tests check_e1ae4f51926f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十九条（节选）　公路交通标志、标线应当清晰、准确、易于识别。
主语或事项与履行记录
-/
def check_e1ae4f51926f_29 : Rule :=
  ⟨"公路交通标志、标线", .subject, "应当清晰、准确、易于识别"⟩
theorem rule_e1ae4f51926f_29 (e : Evidence) :
    review check_e1ae4f51926f_29 e = .supports ↔ e.scope check_e1ae4f51926f_29.lead = .yes ∧
      e.subject check_e1ae4f51926f_29.lead = .yes ∧ frameMatches check_e1ae4f51926f_29 e = .yes ∧ e.excepted = .no ∧
      found check_e1ae4f51926f_29 e true = true ∧ found check_e1ae4f51926f_29 e false = false :=
  support_iff check_e1ae4f51926f_29 e
example : tests check_e1ae4f51926f_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第七条（节选）　推广农业机械新技术和新机具，应当坚持试验、鉴定、示范、培训、推广的程序。
主语或事项与履行记录
-/
def check_6b293e4f4efd_7 : Rule :=
  ⟨"推广农业机械新技术和新机具，", .subject, "应当坚持试验、鉴定、示范、培训、推广的程序"⟩
theorem rule_6b293e4f4efd_7 (e : Evidence) :
    review check_6b293e4f4efd_7 e = .supports ↔ e.scope check_6b293e4f4efd_7.lead = .yes ∧
      e.subject check_6b293e4f4efd_7.lead = .yes ∧ frameMatches check_6b293e4f4efd_7 e = .yes ∧ e.excepted = .no ∧
      found check_6b293e4f4efd_7 e true = true ∧ found check_6b293e4f4efd_7 e false = false :=
  support_iff check_6b293e4f4efd_7 e
example : tests check_6b293e4f4efd_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第七条（节选）　农民专业合作社应当为党组织的活动提供必要条件。
主语或事项与履行记录
-/
def check_fdf7ffda665f_7 : Rule :=
  ⟨"农民专业合作社", .subject, "应当为党组织的活动提供必要条件"⟩
theorem rule_fdf7ffda665f_7 (e : Evidence) :
    review check_fdf7ffda665f_7 e = .supports ↔ e.scope check_fdf7ffda665f_7.lead = .yes ∧
      e.subject check_fdf7ffda665f_7.lead = .yes ∧ frameMatches check_fdf7ffda665f_7 e = .yes ∧ e.excepted = .no ∧
      found check_fdf7ffda665f_7 e true = true ∧ found check_fdf7ffda665f_7 e false = false :=
  support_iff check_fdf7ffda665f_7 e
example : tests check_fdf7ffda665f_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十一条（节选）　缴费费率的确定和调整，应当报省人民政府批准。
主语或事项与履行记录
-/
def check_270edf5e71bd_11 : Rule :=
  ⟨"缴费费率的确定和调整，", .subject, "应当报省人民政府批准"⟩
theorem rule_270edf5e71bd_11 (e : Evidence) :
    review check_270edf5e71bd_11 e = .supports ↔ e.scope check_270edf5e71bd_11.lead = .yes ∧
      e.subject check_270edf5e71bd_11.lead = .yes ∧ frameMatches check_270edf5e71bd_11 e = .yes ∧ e.excepted = .no ∧
      found check_270edf5e71bd_11 e true = true ∧ found check_270edf5e71bd_11 e false = false :=
  support_iff check_270edf5e71bd_11 e
example : tests check_270edf5e71bd_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十六条（节选）　编制发展规划以及专项规划、区域规划，应当对征求意见、专家论证等过程中收集到的意见进行研究，合理的予以采纳。
主语或事项与履行记录
-/
def check_e55bd150b552_16 : Rule :=
  ⟨"编制发展规划以及专项规划、区域规划，", .subject, "应当对征求意见、专家论证等过程中收集到的意见进行研究，合理的予以采纳"⟩
theorem rule_e55bd150b552_16 (e : Evidence) :
    review check_e55bd150b552_16 e = .supports ↔ e.scope check_e55bd150b552_16.lead = .yes ∧
      e.subject check_e55bd150b552_16.lead = .yes ∧ frameMatches check_e55bd150b552_16 e = .yes ∧ e.excepted = .no ∧
      found check_e55bd150b552_16 e true = true ∧ found check_e55bd150b552_16 e false = false :=
  support_iff check_e55bd150b552_16 e
example : tests check_e55bd150b552_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第九条（节选）　省自然科学基金、重大科技支撑与自主创新专项引导资金，应当逐年按照一定比例增加，重点支持高新技术基础研究和应用基础研究及前沿先导技术、共性关键技术和重要技术标准的研究。
主语或事项与履行记录
-/
def check_84326c0042c0_9 : Rule :=
  ⟨"省自然科学基金、重大科技支撑与自主创新专项引导资金，", .subject, "应当逐年按照一定比例增加，重点支持高新技术基础研究和应用基础研究及前沿先导技术、共性关键技术和重要技术标准的研究"⟩
theorem rule_84326c0042c0_9 (e : Evidence) :
    review check_84326c0042c0_9 e = .supports ↔ e.scope check_84326c0042c0_9.lead = .yes ∧
      e.subject check_84326c0042c0_9.lead = .yes ∧ frameMatches check_84326c0042c0_9 e = .yes ∧ e.excepted = .no ∧
      found check_84326c0042c0_9 e true = true ∧ found check_84326c0042c0_9 e false = false :=
  support_iff check_84326c0042c0_9 e
example : tests check_84326c0042c0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第五条（节选）　代表资格审查委员会主任委员、副主任委员和委员的人选，应当从本级人大常委会组成人员中产生。
主语或事项与履行记录
-/
def check_b945cfbd49e3_5 : Rule :=
  ⟨"代表资格审查委员会主任委员、副主任委员和委员的人选，", .subject, "应当从本级人大常委会组成人员中产生"⟩
theorem rule_b945cfbd49e3_5 (e : Evidence) :
    review check_b945cfbd49e3_5 e = .supports ↔ e.scope check_b945cfbd49e3_5.lead = .yes ∧
      e.subject check_b945cfbd49e3_5.lead = .yes ∧ frameMatches check_b945cfbd49e3_5 e = .yes ∧ e.excepted = .no ∧
      found check_b945cfbd49e3_5 e true = true ∧ found check_b945cfbd49e3_5 e false = false :=
  support_iff check_b945cfbd49e3_5 e
example : tests check_b945cfbd49e3_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十九条（节选）　人事任免案及其说明，被提请任命人员考察材料或者简历等，应当印发人大常委会组成人员。
主语或事项与履行记录
-/
def check_b945cfbd49e3_19 : Rule :=
  ⟨"人事任免案及其说明，被提请任命人员考察材料或者简历等，", .subject, "应当印发人大常委会组成人员"⟩
theorem rule_b945cfbd49e3_19 (e : Evidence) :
    review check_b945cfbd49e3_19 e = .supports ↔ e.scope check_b945cfbd49e3_19.lead = .yes ∧
      e.subject check_b945cfbd49e3_19.lead = .yes ∧ frameMatches check_b945cfbd49e3_19 e = .yes ∧ e.excepted = .no ∧
      found check_b945cfbd49e3_19 e true = true ∧ found check_b945cfbd49e3_19 e false = false :=
  support_iff check_b945cfbd49e3_19 e
example : tests check_b945cfbd49e3_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十六条（节选）　选举县级人民代表大会代表和选举乡级人民代表大会代表的选区，一般应当分别划分。
主语或事项与履行记录
-/
def check_85a0262c198f_26 : Rule :=
  ⟨"选举县级人民代表大会代表和选举乡级人民代表大会代表的选区，一般", .subject, "应当分别划分"⟩
theorem rule_85a0262c198f_26 (e : Evidence) :
    review check_85a0262c198f_26 e = .supports ↔ e.scope check_85a0262c198f_26.lead = .yes ∧
      e.subject check_85a0262c198f_26.lead = .yes ∧ frameMatches check_85a0262c198f_26 e = .yes ∧ e.excepted = .no ∧
      found check_85a0262c198f_26 e true = true ∧ found check_85a0262c198f_26 e false = false :=
  support_iff check_85a0262c198f_26 e
example : tests check_85a0262c198f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第九条（节选）　新型智库应当以战略问题和公共政策为主要研究对象，以服务科学民主依法决策为宗旨，从事非营利性研究咨询活动。
主语或事项与履行记录
-/
def check_2d0a2d9c3018_9 : Rule :=
  ⟨"新型智库", .subject, "应当以战略问题和公共政策为主要研究对象，以服务科学民主依法决策为宗旨，从事非营利性研究咨询活动"⟩
theorem rule_2d0a2d9c3018_9 (e : Evidence) :
    review check_2d0a2d9c3018_9 e = .supports ↔ e.scope check_2d0a2d9c3018_9.lead = .yes ∧
      e.subject check_2d0a2d9c3018_9.lead = .yes ∧ frameMatches check_2d0a2d9c3018_9 e = .yes ∧ e.excepted = .no ∧
      found check_2d0a2d9c3018_9 e true = true ∧ found check_2d0a2d9c3018_9 e false = false :=
  support_iff check_2d0a2d9c3018_9 e
example : tests check_2d0a2d9c3018_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十条（节选）　基本农田保护区内的作物种植，应当因地制宜，合理布局。
主语或事项与履行记录
-/
def check_34af40edb745_20 : Rule :=
  ⟨"基本农田保护区内的作物种植，", .subject, "应当因地制宜，合理布局"⟩
theorem rule_34af40edb745_20 (e : Evidence) :
    review check_34af40edb745_20 e = .supports ↔ e.scope check_34af40edb745_20.lead = .yes ∧
      e.subject check_34af40edb745_20.lead = .yes ∧ frameMatches check_34af40edb745_20 e = .yes ∧ e.excepted = .no ∧
      found check_34af40edb745_20 e true = true ∧ found check_34af40edb745_20 e false = false :=
  support_iff check_34af40edb745_20 e
example : tests check_34af40edb745_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十二条（节选）　基本农田保护区的范围因基本农田被占用或再造以及其他原因必需进行调整的，调整方案应当报原批准机关审批。
前件与履行记录
-/
def check_34af40edb745_22 : Rule :=
  ⟨"基本农田保护区的范围因基本农田被占用或再造以及其他原因必需进行调整的，调整方案", .condition, "应当报原批准机关审批"⟩
theorem rule_34af40edb745_22 (e : Evidence) :
    review check_34af40edb745_22 e = .supports ↔ e.scope check_34af40edb745_22.lead = .yes ∧
      e.subject check_34af40edb745_22.lead = .yes ∧ frameMatches check_34af40edb745_22 e = .yes ∧ e.excepted = .no ∧
      found check_34af40edb745_22 e true = true ∧ found check_34af40edb745_22 e false = false :=
  support_iff check_34af40edb745_22 e
example : tests check_34af40edb745_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第九条（节选）　省人民政府应当按照国务院的规定削减和控制本省的重点大气污染物排放总量，在综合考虑环境容量等因素的基础上，将重点大气污染物排放总量控制指标分解落实到设区的市、县（市）人民政府。
主语或事项与履行记录
-/
def check_30fd59594ff7_9 : Rule :=
  ⟨"省人民政府", .subject, "应当按照国务院的规定削减和控制本省的重点大气污染物排放总量，在综合考虑环境容量等因素的基础上，将重点大气污染物排放总量控制指标分解落实到设区的市、县（市）人民政府"⟩
theorem rule_30fd59594ff7_9 (e : Evidence) :
    review check_30fd59594ff7_9 e = .supports ↔ e.scope check_30fd59594ff7_9.lead = .yes ∧
      e.subject check_30fd59594ff7_9.lead = .yes ∧ frameMatches check_30fd59594ff7_9 e = .yes ∧ e.excepted = .no ∧
      found check_30fd59594ff7_9 e true = true ∧ found check_30fd59594ff7_9 e false = false :=
  support_iff check_30fd59594ff7_9 e
example : tests check_30fd59594ff7_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十八条（节选）　见义勇为称号获得者应当珍视荣誉，自觉维护见义勇为称号的声誉。
主语或事项与履行记录
-/
def check_2e4bcff4c1f2_18 : Rule :=
  ⟨"见义勇为称号获得者", .subject, "应当珍视荣誉，自觉维护见义勇为称号的声誉"⟩
theorem rule_2e4bcff4c1f2_18 (e : Evidence) :
    review check_2e4bcff4c1f2_18 e = .supports ↔ e.scope check_2e4bcff4c1f2_18.lead = .yes ∧
      e.subject check_2e4bcff4c1f2_18.lead = .yes ∧ frameMatches check_2e4bcff4c1f2_18 e = .yes ∧ e.excepted = .no ∧
      found check_2e4bcff4c1f2_18 e true = true ∧ found check_2e4bcff4c1f2_18 e false = false :=
  support_iff check_2e4bcff4c1f2_18 e
example : tests check_2e4bcff4c1f2_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十九条（节选）　女方在离婚时生活困难的，有负担能力的男方应当给予适当帮助。
前件与履行记录
-/
def check_d09616cdb5f5_49 : Rule :=
  ⟨"女方在离婚时生活困难的，有负担能力的男方", .condition, "应当给予适当帮助"⟩
theorem rule_d09616cdb5f5_49 (e : Evidence) :
    review check_d09616cdb5f5_49 e = .supports ↔ e.scope check_d09616cdb5f5_49.lead = .yes ∧
      e.subject check_d09616cdb5f5_49.lead = .yes ∧ frameMatches check_d09616cdb5f5_49 e = .yes ∧ e.excepted = .no ∧
      found check_d09616cdb5f5_49 e true = true ∧ found check_d09616cdb5f5_49 e false = false :=
  support_iff check_d09616cdb5f5_49 e
example : tests check_d09616cdb5f5_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十条（节选）　议案应当有案由、案据和方案。
主语或事项与履行记录
-/
def check_082aca1a2496_10 : Rule :=
  ⟨"议案", .subject, "应当有案由、案据和方案"⟩
theorem rule_082aca1a2496_10 (e : Evidence) :
    review check_082aca1a2496_10 e = .supports ↔ e.scope check_082aca1a2496_10.lead = .yes ∧
      e.subject check_082aca1a2496_10.lead = .yes ∧ frameMatches check_082aca1a2496_10 e = .yes ∧ e.excepted = .no ∧
      found check_082aca1a2496_10 e true = true ∧ found check_082aca1a2496_10 e false = false :=
  support_iff check_082aca1a2496_10 e
example : tests check_082aca1a2496_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第五条（节选）　省人民代表大会以及归侨、侨眷人数较多的市、县（市、区）的人民代表大会，应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_1b8f62231854_5 : Rule :=
  ⟨"省人民代表大会以及归侨、侨眷人数较多的市、县（市、区）的人民代表大会，", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_1b8f62231854_5 (e : Evidence) :
    review check_1b8f62231854_5 e = .supports ↔ e.scope check_1b8f62231854_5.lead = .yes ∧
      e.subject check_1b8f62231854_5.lead = .yes ∧ frameMatches check_1b8f62231854_5 e = .yes ∧ e.excepted = .no ∧
      found check_1b8f62231854_5 e true = true ∧ found check_1b8f62231854_5 e false = false :=
  support_iff check_1b8f62231854_5 e
example : tests check_1b8f62231854_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十三条（节选）　对归侨的最低生活保障标准应当高于当地标准百分之十。
主语或事项与履行记录
-/
def check_1b8f62231854_23 : Rule :=
  ⟨"对归侨的最低生活保障标准", .subject, "应当高于当地标准百分之十"⟩
theorem rule_1b8f62231854_23 (e : Evidence) :
    review check_1b8f62231854_23 e = .supports ↔ e.scope check_1b8f62231854_23.lead = .yes ∧
      e.subject check_1b8f62231854_23.lead = .yes ∧ frameMatches check_1b8f62231854_23 e = .yes ∧ e.excepted = .no ∧
      found check_1b8f62231854_23 e true = true ∧ found check_1b8f62231854_23 e false = false :=
  support_iff check_1b8f62231854_23 e
example : tests check_1b8f62231854_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十三条（节选）　各级财政部门对教师工资应当足额预算，及时拨付。
主语或事项与履行记录
-/
def check_59e9445b233c_23 : Rule :=
  ⟨"各级财政部门对教师工资", .subject, "应当足额预算，及时拨付"⟩
theorem rule_59e9445b233c_23 (e : Evidence) :
    review check_59e9445b233c_23 e = .supports ↔ e.scope check_59e9445b233c_23.lead = .yes ∧
      e.subject check_59e9445b233c_23.lead = .yes ∧ frameMatches check_59e9445b233c_23 e = .yes ∧ e.excepted = .no ∧
      found check_59e9445b233c_23 e true = true ∧ found check_59e9445b233c_23 e false = false :=
  support_iff check_59e9445b233c_23 e
example : tests check_59e9445b233c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十九条（节选）　辖有村的街道办事处，履行本办法规定的应当由乡镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_390bd60ff713_39 : Rule :=
  ⟨"辖有村的街道办事处，履行本办法规定的", .subject, "应当由乡镇人民政府履行的职责"⟩
theorem rule_390bd60ff713_39 (e : Evidence) :
    review check_390bd60ff713_39 e = .supports ↔ e.scope check_390bd60ff713_39.lead = .yes ∧
      e.subject check_390bd60ff713_39.lead = .yes ∧ frameMatches check_390bd60ff713_39 e = .yes ∧ e.excepted = .no ∧
      found check_390bd60ff713_39 e true = true ∧ found check_390bd60ff713_39 e false = false :=
  support_iff check_390bd60ff713_39 e
example : tests check_390bd60ff713_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第六条（节选）　人力资源社会保障部门、总工会和企业方面代表组成的协调劳动关系三方，应当共同研究解决有关工会劳动法律监督的重大问题。
主语或事项与履行记录
-/
def check_9ceba6c05c3d_6 : Rule :=
  ⟨"人力资源社会保障部门、总工会和企业方面代表组成的协调劳动关系三方，", .subject, "应当共同研究解决有关工会劳动法律监督的重大问题"⟩
theorem rule_9ceba6c05c3d_6 (e : Evidence) :
    review check_9ceba6c05c3d_6 e = .supports ↔ e.scope check_9ceba6c05c3d_6.lead = .yes ∧
      e.subject check_9ceba6c05c3d_6.lead = .yes ∧ frameMatches check_9ceba6c05c3d_6 e = .yes ∧ e.excepted = .no ∧
      found check_9ceba6c05c3d_6 e true = true ∧ found check_9ceba6c05c3d_6 e false = false :=
  support_iff check_9ceba6c05c3d_6 e
example : tests check_9ceba6c05c3d_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第九条（节选）　对开发区列入省级年度投资重大项目的产业项目，应当在土地利用年度计划中优先安排建设用地。
主语或事项与履行记录
-/
def check_4b9c0512a750_9 : Rule :=
  ⟨"对开发区列入省级年度投资重大项目的产业项目，", .subject, "应当在土地利用年度计划中优先安排建设用地"⟩
theorem rule_4b9c0512a750_9 (e : Evidence) :
    review check_4b9c0512a750_9 e = .supports ↔ e.scope check_4b9c0512a750_9.lead = .yes ∧
      e.subject check_4b9c0512a750_9.lead = .yes ∧ frameMatches check_4b9c0512a750_9 e = .yes ∧ e.excepted = .no ∧
      found check_4b9c0512a750_9 e true = true ∧ found check_4b9c0512a750_9 e false = false :=
  support_iff check_4b9c0512a750_9 e
example : tests check_4b9c0512a750_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十条（节选）　开发区应当加快转型升级，增强内生发展动力，提高改革创新能力，提升资源配置和使用效益，率先实现质量变革、效率变革、动力变革。
主语或事项与履行记录
-/
def check_4b9c0512a750_20 : Rule :=
  ⟨"开发区", .subject, "应当加快转型升级，增强内生发展动力，提高改革创新能力，提升资源配置和使用效益，率先实现质量变革、效率变革、动力变革"⟩
theorem rule_4b9c0512a750_20 (e : Evidence) :
    review check_4b9c0512a750_20 e = .supports ↔ e.scope check_4b9c0512a750_20.lead = .yes ∧
      e.subject check_4b9c0512a750_20.lead = .yes ∧ frameMatches check_4b9c0512a750_20 e = .yes ∧ e.excepted = .no ∧
      found check_4b9c0512a750_20 e true = true ∧ found check_4b9c0512a750_20 e false = false :=
  support_iff check_4b9c0512a750_20 e
example : tests check_4b9c0512a750_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十九条（节选）　政府还贷公路所收取的车辆通行费应当全部存入财政专户，严格实行收支两条线管理。
主语或事项与履行记录
-/
def check_1fe930c4113d_29 : Rule :=
  ⟨"政府还贷公路所收取的车辆通行费", .subject, "应当全部存入财政专户，严格实行收支两条线管理"⟩
theorem rule_1fe930c4113d_29 (e : Evidence) :
    review check_1fe930c4113d_29 e = .supports ↔ e.scope check_1fe930c4113d_29.lead = .yes ∧
      e.subject check_1fe930c4113d_29.lead = .yes ∧ frameMatches check_1fe930c4113d_29 e = .yes ∧ e.excepted = .no ∧
      found check_1fe930c4113d_29 e true = true ∧ found check_1fe930c4113d_29 e false = false :=
  support_iff check_1fe930c4113d_29 e
example : tests check_1fe930c4113d_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第二十八条（节选）　县级以上地方人民政府以及有关部门应当按照全省数字产业发展要求，结合本地区实际，通过规划引导、政策支持等方式，在集成电路、物联网、工业机器人、新型显示、智能终端、光电缆、通信设备、核心电子元器件以及设备制造等特色优势领域，加快重大项目推进、产业链上下游对接配套、骨干龙头企业培育，打造具有国际竞争力的产业高地。
主语或事项与履行记录
-/
def check_fbaa91550a49_28 : Rule :=
  ⟨"县级以上地方人民政府以及有关部门", .subject, "应当按照全省数字产业发展要求，结合本地区实际，通过规划引导、政策支持等方式，在集成电路、物联网、工业机器人、新型显示、智能终端、光电缆、通信设备、核心电子元器件以及设备制造等特色优势领域，加快重大项目推进、产业链上下游对接配套、骨干龙头企业培育，打造具有国际竞争力的产业高地"⟩
theorem rule_fbaa91550a49_28 (e : Evidence) :
    review check_fbaa91550a49_28 e = .supports ↔ e.scope check_fbaa91550a49_28.lead = .yes ∧
      e.subject check_fbaa91550a49_28.lead = .yes ∧ frameMatches check_fbaa91550a49_28 e = .yes ∧ e.excepted = .no ∧
      found check_fbaa91550a49_28 e true = true ∧ found check_fbaa91550a49_28 e false = false :=
  support_iff check_fbaa91550a49_28 e
set_option maxRecDepth 4096 in
example : tests check_fbaa91550a49_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第五十一条（节选）　辖有村的街道办事处，在村民委员会选举中履行本办法规定的应当由乡镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_64d5cea611c1_51 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举中履行本办法规定的", .subject, "应当由乡镇人民政府履行的职责"⟩
theorem rule_64d5cea611c1_51 (e : Evidence) :
    review check_64d5cea611c1_51 e = .supports ↔ e.scope check_64d5cea611c1_51.lead = .yes ∧
      e.subject check_64d5cea611c1_51.lead = .yes ∧ frameMatches check_64d5cea611c1_51 e = .yes ∧ e.excepted = .no ∧
      found check_64d5cea611c1_51 e true = true ∧ found check_64d5cea611c1_51 e false = false :=
  support_iff check_64d5cea611c1_51 e
example : tests check_64d5cea611c1_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第五条（节选）　气候资源保护和开发利用，应当遵循自然生态规律，坚持保护优先、合理开发利用、趋利避害的原则，防止和减轻人类活动对气候及自然生态的不利影响，积极应对气候变化。
主语或事项与履行记录
-/
def check_e79c9ce463b2_5 : Rule :=
  ⟨"气候资源保护和开发利用，", .subject, "应当遵循自然生态规律，坚持保护优先、合理开发利用、趋利避害的原则，防止和减轻人类活动对气候及自然生态的不利影响，积极应对气候变化"⟩
theorem rule_e79c9ce463b2_5 (e : Evidence) :
    review check_e79c9ce463b2_5 e = .supports ↔ e.scope check_e79c9ce463b2_5.lead = .yes ∧
      e.subject check_e79c9ce463b2_5.lead = .yes ∧ frameMatches check_e79c9ce463b2_5 e = .yes ∧ e.excepted = .no ∧
      found check_e79c9ce463b2_5 e true = true ∧ found check_e79c9ce463b2_5 e false = false :=
  support_iff check_e79c9ce463b2_5 e
example : tests check_e79c9ce463b2_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十六条（节选）　水上险情发生水域附近的船舶、设施、航空器及其人员获悉水上险情信息时，在不严重危及自身安全的情况下，应当尽力搜寻救助遇险人员。
办理场合与履行记录
-/
def check_87c1b1e47fd8_26 : Rule :=
  ⟨"水上险情发生水域附近的船舶、设施、航空器及其人员获悉水上险情信息时，在不严重危及自身安全的情况下，", .event, "应当尽力搜寻救助遇险人员"⟩
theorem rule_87c1b1e47fd8_26 (e : Evidence) :
    review check_87c1b1e47fd8_26 e = .supports ↔ e.scope check_87c1b1e47fd8_26.lead = .yes ∧
      e.subject check_87c1b1e47fd8_26.lead = .yes ∧ frameMatches check_87c1b1e47fd8_26 e = .yes ∧ e.excepted = .no ∧
      found check_87c1b1e47fd8_26 e true = true ∧ found check_87c1b1e47fd8_26 e false = false :=
  support_iff check_87c1b1e47fd8_26 e
example : tests check_87c1b1e47fd8_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十六条（节选）　城市市区水土流失治理，应当以生态措施为主，采取植树、种草、固坡和雨水蓄渗、雨水洪水利用等措施，恢复和提高生态系统功能，减轻水土流失，防止河道淤积。
主语或事项与履行记录
-/
def check_b711265250c9_26 : Rule :=
  ⟨"城市市区水土流失治理，", .subject, "应当以生态措施为主，采取植树、种草、固坡和雨水蓄渗、雨水洪水利用等措施，恢复和提高生态系统功能，减轻水土流失，防止河道淤积"⟩
theorem rule_b711265250c9_26 (e : Evidence) :
    review check_b711265250c9_26 e = .supports ↔ e.scope check_b711265250c9_26.lead = .yes ∧
      e.subject check_b711265250c9_26.lead = .yes ∧ frameMatches check_b711265250c9_26 e = .yes ∧ e.excepted = .no ∧
      found check_b711265250c9_26 e true = true ∧ found check_b711265250c9_26 e false = false :=
  support_iff check_b711265250c9_26 e
example : tests check_b711265250c9_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十七条（节选）　在江河、湖泊新设、改设或者扩大排污口，应当报经有管辖权的生态环境主管部门或者流域生态环境监督管理机构同意。
主语或事项与履行记录
-/
def check_2ec49ccdef84_27 : Rule :=
  ⟨"在江河、湖泊新设、改设或者扩大排污口，", .subject, "应当报经有管辖权的生态环境主管部门或者流域生态环境监督管理机构同意"⟩
theorem rule_2ec49ccdef84_27 (e : Evidence) :
    review check_2ec49ccdef84_27 e = .supports ↔ e.scope check_2ec49ccdef84_27.lead = .yes ∧
      e.subject check_2ec49ccdef84_27.lead = .yes ∧ frameMatches check_2ec49ccdef84_27 e = .yes ∧ e.excepted = .no ∧
      found check_2ec49ccdef84_27 e true = true ∧ found check_2ec49ccdef84_27 e false = false :=
  support_iff check_2ec49ccdef84_27 e
example : tests check_2ec49ccdef84_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十八条（节选）　在内河通航水域从事水上游览经营活动的船舶，应当按照核定的航线或者在划定的水域范围内行驶。
主语或事项与履行记录
-/
def check_cea0c0e1bcaa_48 : Rule :=
  ⟨"在内河通航水域从事水上游览经营活动的船舶，", .subject, "应当按照核定的航线或者在划定的水域范围内行驶"⟩
theorem rule_cea0c0e1bcaa_48 (e : Evidence) :
    review check_cea0c0e1bcaa_48 e = .supports ↔ e.scope check_cea0c0e1bcaa_48.lead = .yes ∧
      e.subject check_cea0c0e1bcaa_48.lead = .yes ∧ frameMatches check_cea0c0e1bcaa_48 e = .yes ∧ e.excepted = .no ∧
      found check_cea0c0e1bcaa_48 e true = true ∧ found check_cea0c0e1bcaa_48 e false = false :=
  support_iff check_cea0c0e1bcaa_48 e
example : tests check_cea0c0e1bcaa_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十条（节选）　沿海设区的市、县（市、区）人民政府应当根据海洋主体功能定位，实现海陆主体功能对接，加强海岸线功能管控，完善区域规划政策，规范海域和海岸带开发时序和强度。
主语或事项与履行记录
-/
def check_0a7fe08d0cdf_30 : Rule :=
  ⟨"沿海设区的市、县（市、区）人民政府", .subject, "应当根据海洋主体功能定位，实现海陆主体功能对接，加强海岸线功能管控，完善区域规划政策，规范海域和海岸带开发时序和强度"⟩
theorem rule_0a7fe08d0cdf_30 (e : Evidence) :
    review check_0a7fe08d0cdf_30 e = .supports ↔ e.scope check_0a7fe08d0cdf_30.lead = .yes ∧
      e.subject check_0a7fe08d0cdf_30.lead = .yes ∧ frameMatches check_0a7fe08d0cdf_30 e = .yes ∧ e.excepted = .no ∧
      found check_0a7fe08d0cdf_30 e true = true ∧ found check_0a7fe08d0cdf_30 e false = false :=
  support_iff check_0a7fe08d0cdf_30 e
example : tests check_0a7fe08d0cdf_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十五条（节选）　燃气场站、市政中高压燃气管道、成片开发建设住宅小区内的燃气管道和根据国家规定要求实行监理的其他燃气设施建设工程，应当实行监理。
主语或事项与履行记录
-/
def check_bd58f25bb91e_15 : Rule :=
  ⟨"燃气场站、市政中高压燃气管道、成片开发建设住宅小区内的燃气管道和根据国家规定要求实行监理的其他燃气设施建设工程，", .subject, "应当实行监理"⟩
theorem rule_bd58f25bb91e_15 (e : Evidence) :
    review check_bd58f25bb91e_15 e = .supports ↔ e.scope check_bd58f25bb91e_15.lead = .yes ∧
      e.subject check_bd58f25bb91e_15.lead = .yes ∧ frameMatches check_bd58f25bb91e_15 e = .yes ∧ e.excepted = .no ∧
      found check_bd58f25bb91e_15 e true = true ∧ found check_bd58f25bb91e_15 e false = false :=
  support_iff check_bd58f25bb91e_15 e
example : tests check_bd58f25bb91e_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十九条（节选）　约谈以及整改情况应当向社会公开。
主语或事项与履行记录
-/
def check_494db03361b4_19 : Rule :=
  ⟨"约谈以及整改情况", .subject, "应当向社会公开"⟩
theorem rule_494db03361b4_19 (e : Evidence) :
    review check_494db03361b4_19 e = .supports ↔ e.scope check_494db03361b4_19.lead = .yes ∧
      e.subject check_494db03361b4_19.lead = .yes ∧ frameMatches check_494db03361b4_19 e = .yes ∧ e.excepted = .no ∧
      found check_494db03361b4_19 e true = true ∧ found check_494db03361b4_19 e false = false :=
  support_iff check_494db03361b4_19 e
example : tests check_494db03361b4_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十六条（节选）　现制现售饮用水应当以符合国家生活饮用水卫生标准的城乡供水为原水。
主语或事项与履行记录
-/
def check_9ee561c83228_16 : Rule :=
  ⟨"现制现售饮用水", .subject, "应当以符合国家生活饮用水卫生标准的城乡供水为原水"⟩
theorem rule_9ee561c83228_16 (e : Evidence) :
    review check_9ee561c83228_16 e = .supports ↔ e.scope check_9ee561c83228_16.lead = .yes ∧
      e.subject check_9ee561c83228_16.lead = .yes ∧ frameMatches check_9ee561c83228_16 e = .yes ∧ e.excepted = .no ∧
      found check_9ee561c83228_16 e true = true ∧ found check_9ee561c83228_16 e false = false :=
  support_iff check_9ee561c83228_16 e
example : tests check_9ee561c83228_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十条（节选）　地方性法规规定严重失信主体名单制度，应当同时规定名单认定标准。
主语或事项与履行记录
-/
def check_1e7b9c7ee0a1_30 : Rule :=
  ⟨"地方性法规规定严重失信主体名单制度，", .subject, "应当同时规定名单认定标准"⟩
theorem rule_1e7b9c7ee0a1_30 (e : Evidence) :
    review check_1e7b9c7ee0a1_30 e = .supports ↔ e.scope check_1e7b9c7ee0a1_30.lead = .yes ∧
      e.subject check_1e7b9c7ee0a1_30.lead = .yes ∧ frameMatches check_1e7b9c7ee0a1_30 e = .yes ∧ e.excepted = .no ∧
      found check_1e7b9c7ee0a1_30 e true = true ∧ found check_1e7b9c7ee0a1_30 e false = false :=
  support_iff check_1e7b9c7ee0a1_30 e
example : tests check_1e7b9c7ee0a1_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十三条（节选）　省共享服务平台应当与长三角区域大型科学仪器、设施的共享服务平台互联互通，为长三角区域其他省市提供大型科学仪器、设施跨区域共享服务。
主语或事项与履行记录
-/
def check_1ee820d50066_53 : Rule :=
  ⟨"省共享服务平台", .subject, "应当与长三角区域大型科学仪器、设施的共享服务平台互联互通，为长三角区域其他省市提供大型科学仪器、设施跨区域共享服务"⟩
theorem rule_1ee820d50066_53 (e : Evidence) :
    review check_1ee820d50066_53 e = .supports ↔ e.scope check_1ee820d50066_53.lead = .yes ∧
      e.subject check_1ee820d50066_53.lead = .yes ∧ frameMatches check_1ee820d50066_53 e = .yes ∧ e.excepted = .no ∧
      found check_1ee820d50066_53 e true = true ∧ found check_1ee820d50066_53 e false = false :=
  support_iff check_1ee820d50066_53 e
example : tests check_1ee820d50066_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第二十八条（节选）　集中供暖、供冷、供热水系统等用能设备，应当由专业技术人员或者受委托的专业服务企业管理和维护。
主语或事项与履行记录
-/
def check_8714c60de370_28 : Rule :=
  ⟨"集中供暖、供冷、供热水系统等用能设备，", .subject, "应当由专业技术人员或者受委托的专业服务企业管理和维护"⟩
theorem rule_8714c60de370_28 (e : Evidence) :
    review check_8714c60de370_28 e = .supports ↔ e.scope check_8714c60de370_28.lead = .yes ∧
      e.subject check_8714c60de370_28.lead = .yes ∧ frameMatches check_8714c60de370_28 e = .yes ∧ e.excepted = .no ∧
      found check_8714c60de370_28 e true = true ∧ found check_8714c60de370_28 e false = false :=
  support_iff check_8714c60de370_28 e
example : tests check_8714c60de370_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十八条（节选）　新建的政府投资公共建筑、大型公共建筑应当至少利用一种可再生能源。
主语或事项与履行记录
-/
def check_8714c60de370_38 : Rule :=
  ⟨"新建的政府投资公共建筑、大型公共建筑", .subject, "应当至少利用一种可再生能源"⟩
theorem rule_8714c60de370_38 (e : Evidence) :
    review check_8714c60de370_38 e = .supports ↔ e.scope check_8714c60de370_38.lead = .yes ∧
      e.subject check_8714c60de370_38.lead = .yes ∧ frameMatches check_8714c60de370_38 e = .yes ∧ e.excepted = .no ∧
      found check_8714c60de370_38 e true = true ∧ found check_8714c60de370_38 e false = false :=
  support_iff check_8714c60de370_38 e
example : tests check_8714c60de370_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三条（节选）　全社会应当重视和支持艾滋病防治工作。
主语或事项与履行记录
-/
def check_bad29c58b597_3 : Rule :=
  ⟨"全社会", .subject, "应当重视和支持艾滋病防治工作"⟩
theorem rule_bad29c58b597_3 (e : Evidence) :
    review check_bad29c58b597_3 e = .supports ↔ e.scope check_bad29c58b597_3.lead = .yes ∧
      e.subject check_bad29c58b597_3.lead = .yes ∧ frameMatches check_bad29c58b597_3 e = .yes ∧ e.excepted = .no ∧
      found check_bad29c58b597_3 e true = true ∧ found check_bad29c58b597_3 e false = false :=
  support_iff check_bad29c58b597_3 e
example : tests check_bad29c58b597_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十四条（节选）　行政机关实施重大行政指导，应当采取公布草案、听证会、座谈会等方式，广泛听取公民、法人或者其他组织的意见。
主语或事项与履行记录
-/
def check_9058c6e11002_114 : Rule :=
  ⟨"行政机关实施重大行政指导，", .subject, "应当采取公布草案、听证会、座谈会等方式，广泛听取公民、法人或者其他组织的意见"⟩
theorem rule_9058c6e11002_114 (e : Evidence) :
    review check_9058c6e11002_114 e = .supports ↔ e.scope check_9058c6e11002_114.lead = .yes ∧
      e.subject check_9058c6e11002_114.lead = .yes ∧ frameMatches check_9058c6e11002_114 e = .yes ∧ e.excepted = .no ∧
      found check_9058c6e11002_114 e true = true ∧ found check_9058c6e11002_114 e false = false :=
  support_iff check_9058c6e11002_114 e
example : tests check_9058c6e11002_114 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第十条（节选）　省人民政府和沿江地区县级以上人民政府及其有关部门组织编制国土空间规划，区域、流域、海域的建设、开发利用规划，应当在规划编制过程中组织进行生态环境影响评价，编写该规划有关生态环境影响的篇章或者说明。
主语或事项与履行记录
-/
def check_d9f6219c5c9a_10 : Rule :=
  ⟨"省人民政府和沿江地区县级以上人民政府及其有关部门组织编制国土空间规划，区域、流域、海域的建设、开发利用规划，", .subject, "应当在规划编制过程中组织进行生态环境影响评价，编写该规划有关生态环境影响的篇章或者说明"⟩
theorem rule_d9f6219c5c9a_10 (e : Evidence) :
    review check_d9f6219c5c9a_10 e = .supports ↔ e.scope check_d9f6219c5c9a_10.lead = .yes ∧
      e.subject check_d9f6219c5c9a_10.lead = .yes ∧ frameMatches check_d9f6219c5c9a_10 e = .yes ∧ e.excepted = .no ∧
      found check_d9f6219c5c9a_10 e true = true ∧ found check_d9f6219c5c9a_10 e false = false :=
  support_iff check_d9f6219c5c9a_10 e
example : tests check_d9f6219c5c9a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十一条（节选）　省人民政府应当与本省长江水域相邻省（市）人民政府建立船舶污染防治协调机制，协商解决船舶污染防治重大事项，推进长三角区域船舶污染防治一体化。
主语或事项与履行记录
-/
def check_f7c43b52ef60_51 : Rule :=
  ⟨"省人民政府", .subject, "应当与本省长江水域相邻省（市）人民政府建立船舶污染防治协调机制，协商解决船舶污染防治重大事项，推进长三角区域船舶污染防治一体化"⟩
theorem rule_f7c43b52ef60_51 (e : Evidence) :
    review check_f7c43b52ef60_51 e = .supports ↔ e.scope check_f7c43b52ef60_51.lead = .yes ∧
      e.subject check_f7c43b52ef60_51.lead = .yes ∧ frameMatches check_f7c43b52ef60_51 e = .yes ∧ e.excepted = .no ∧
      found check_f7c43b52ef60_51 e true = true ∧ found check_f7c43b52ef60_51 e false = false :=
  support_iff check_f7c43b52ef60_51 e
example : tests check_f7c43b52ef60_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十八条（节选）　在洪泛区、蓄滞洪区内建设非防洪建设项目的，其建设项目中按照规定编制的洪水影响评价报告，必须报水行政主管部门审查批准。
前件与履行记录
-/
def check_3744af96fb70_18 : Rule :=
  ⟨"在洪泛区、蓄滞洪区内建设非防洪建设项目的，其建设项目中按照规定编制的洪水影响评价报告，", .condition, "必须报水行政主管部门审查批准"⟩
theorem rule_3744af96fb70_18 (e : Evidence) :
    review check_3744af96fb70_18 e = .supports ↔ e.scope check_3744af96fb70_18.lead = .yes ∧
      e.subject check_3744af96fb70_18.lead = .yes ∧ frameMatches check_3744af96fb70_18 e = .yes ∧ e.excepted = .no ∧
      found check_3744af96fb70_18 e true = true ∧ found check_3744af96fb70_18 e false = false :=
  support_iff check_3744af96fb70_18 e
example : tests check_3744af96fb70_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十二条（节选）　新建、扩建、改建建设工程，应当达到抗震设防要求。
主语或事项与履行记录
-/
def check_63d1cbdae674_22 : Rule :=
  ⟨"新建、扩建、改建建设工程，", .subject, "应当达到抗震设防要求"⟩
theorem rule_63d1cbdae674_22 (e : Evidence) :
    review check_63d1cbdae674_22 e = .supports ↔ e.scope check_63d1cbdae674_22.lead = .yes ∧
      e.subject check_63d1cbdae674_22.lead = .yes ∧ frameMatches check_63d1cbdae674_22 e = .yes ∧ e.excepted = .no ∧
      found check_63d1cbdae674_22 e true = true ∧ found check_63d1cbdae674_22 e false = false :=
  support_iff check_63d1cbdae674_22 e
example : tests check_63d1cbdae674_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十七条（节选）　设区的市、县（市）人民政府应当对辖区内已经建成的建设工程进行抗震性能检查。
主语或事项与履行记录
-/
def check_63d1cbdae674_27 : Rule :=
  ⟨"设区的市、县（市）人民政府", .subject, "应当对辖区内已经建成的建设工程进行抗震性能检查"⟩
theorem rule_63d1cbdae674_27 (e : Evidence) :
    review check_63d1cbdae674_27 e = .supports ↔ e.scope check_63d1cbdae674_27.lead = .yes ∧
      e.subject check_63d1cbdae674_27.lead = .yes ∧ frameMatches check_63d1cbdae674_27 e = .yes ∧ e.excepted = .no ∧
      found check_63d1cbdae674_27 e true = true ∧ found check_63d1cbdae674_27 e false = false :=
  support_iff check_63d1cbdae674_27 e
example : tests check_63d1cbdae674_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五条（节选）　依法约定的集体协商事项对用人单位及其全体职工具有约束力，双方应当全面履行。
主语或事项与履行记录
-/
def check_7456336c1af2_5 : Rule :=
  ⟨"依法约定的集体协商事项对用人单位及其全体职工具有约束力，双方", .subject, "应当全面履行"⟩
theorem rule_7456336c1af2_5 (e : Evidence) :
    review check_7456336c1af2_5 e = .supports ↔ e.scope check_7456336c1af2_5.lead = .yes ∧
      e.subject check_7456336c1af2_5.lead = .yes ∧ frameMatches check_7456336c1af2_5 e = .yes ∧ e.excepted = .no ∧
      found check_7456336c1af2_5 e true = true ∧ found check_7456336c1af2_5 e false = false :=
  support_iff check_7456336c1af2_5 e
example : tests check_7456336c1af2_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第十二条（节选）　地方各级人民政府以及有关部门和人民法院、人民检察院应当依法行政、公正司法，增强风险意识，按照各自职责将源头预防贯穿于重大决策、行政执法、案件办理等全过程，严格规范公正文明执法，落实司法责任制和监督制约机制，预防和减少因决策失误、执法不当、司法不公等引发的矛盾纠纷。
主语或事项与履行记录
-/
def check_bfddedf5b047_12 : Rule :=
  ⟨"地方各级人民政府以及有关部门和人民法院、人民检察院", .subject, "应当依法行政、公正司法，增强风险意识，按照各自职责将源头预防贯穿于重大决策、行政执法、案件办理等全过程，严格规范公正文明执法，落实司法责任制和监督制约机制，预防和减少因决策失误、执法不当、司法不公等引发的矛盾纠纷"⟩
theorem rule_bfddedf5b047_12 (e : Evidence) :
    review check_bfddedf5b047_12 e = .supports ↔ e.scope check_bfddedf5b047_12.lead = .yes ∧
      e.subject check_bfddedf5b047_12.lead = .yes ∧ frameMatches check_bfddedf5b047_12 e = .yes ∧ e.excepted = .no ∧
      found check_bfddedf5b047_12 e true = true ∧ found check_bfddedf5b047_12 e false = false :=
  support_iff check_bfddedf5b047_12 e
example : tests check_bfddedf5b047_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十一条（节选）　调整或者修改风景名胜区规划，必须报原审批机关批准。
主语或事项与履行记录
-/
def check_2f536304f663_11 : Rule :=
  ⟨"调整或者修改风景名胜区规划，", .subject, "必须报原审批机关批准"⟩
theorem rule_2f536304f663_11 (e : Evidence) :
    review check_2f536304f663_11 e = .supports ↔ e.scope check_2f536304f663_11.lead = .yes ∧
      e.subject check_2f536304f663_11.lead = .yes ∧ frameMatches check_2f536304f663_11 e = .yes ∧ e.excepted = .no ∧
      found check_2f536304f663_11 e true = true ∧ found check_2f536304f663_11 e false = false :=
  support_iff check_2f536304f663_11 e
example : tests check_2f536304f663_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三条（节选）　食品安全工作应当坚持中国共产党的领导，把公众身体健康和生命安全放在首位，建立科学、严格的监督管理制度，实行预防为主、风险管理、全程控制、社会共治，健全分层分级、精准防控、末端发力、终端见效的工作机制，落实食品生产经营者主体责任、政府属地管理责任与部门监管责任。
主语或事项与履行记录
-/
def check_62d68ff1a1b0_3 : Rule :=
  ⟨"食品安全工作", .subject, "应当坚持中国共产党的领导，把公众身体健康和生命安全放在首位，建立科学、严格的监督管理制度，实行预防为主、风险管理、全程控制、社会共治，健全分层分级、精准防控、末端发力、终端见效的工作机制，落实食品生产经营者主体责任、政府属地管理责任与部门监管责任"⟩
theorem rule_62d68ff1a1b0_3 (e : Evidence) :
    review check_62d68ff1a1b0_3 e = .supports ↔ e.scope check_62d68ff1a1b0_3.lead = .yes ∧
      e.subject check_62d68ff1a1b0_3.lead = .yes ∧ frameMatches check_62d68ff1a1b0_3 e = .yes ∧ e.excepted = .no ∧
      found check_62d68ff1a1b0_3 e true = true ∧ found check_62d68ff1a1b0_3 e false = false :=
  support_iff check_62d68ff1a1b0_3 e
set_option maxRecDepth 4096 in
example : tests check_62d68ff1a1b0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十六条（节选）　委托生产食品、食品添加剂的标签标识，应当按照法律、法规、规章和有关食品安全标准的要求标明委托方、受托方的相关信息。
主语或事项与履行记录
-/
def check_62d68ff1a1b0_26 : Rule :=
  ⟨"委托生产食品、食品添加剂的标签标识，", .subject, "应当按照法律、法规、规章和有关食品安全标准的要求标明委托方、受托方的相关信息"⟩
theorem rule_62d68ff1a1b0_26 (e : Evidence) :
    review check_62d68ff1a1b0_26 e = .supports ↔ e.scope check_62d68ff1a1b0_26.lead = .yes ∧
      e.subject check_62d68ff1a1b0_26.lead = .yes ∧ frameMatches check_62d68ff1a1b0_26 e = .yes ∧ e.excepted = .no ∧
      found check_62d68ff1a1b0_26 e true = true ∧ found check_62d68ff1a1b0_26 e false = false :=
  support_iff check_62d68ff1a1b0_26 e
example : tests check_62d68ff1a1b0_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十二条（节选）　食品生产企业制定的企业标准应当公开，供公众免费查阅。
主语或事项与履行记录
-/
def check_62d68ff1a1b0_52 : Rule :=
  ⟨"食品生产企业制定的企业标准", .subject, "应当公开，供公众免费查阅"⟩
theorem rule_62d68ff1a1b0_52 (e : Evidence) :
    review check_62d68ff1a1b0_52 e = .supports ↔ e.scope check_62d68ff1a1b0_52.lead = .yes ∧
      e.subject check_62d68ff1a1b0_52.lead = .yes ∧ frameMatches check_62d68ff1a1b0_52 e = .yes ∧ e.excepted = .no ∧
      found check_62d68ff1a1b0_52 e true = true ∧ found check_62d68ff1a1b0_52 e false = false :=
  support_iff check_62d68ff1a1b0_52 e
example : tests check_62d68ff1a1b0_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十三条（节选）　遇雨、雾、路面结冰或者其他有碍正常行驶情况时，车辆应当减速行驶并加大行车间距。
办理场合与履行记录
-/
def check_c88e4faede7c_33 : Rule :=
  ⟨"遇雨、雾、路面结冰或者其他有碍正常行驶情况时，车辆", .event, "应当减速行驶并加大行车间距"⟩
theorem rule_c88e4faede7c_33 (e : Evidence) :
    review check_c88e4faede7c_33 e = .supports ↔ e.scope check_c88e4faede7c_33.lead = .yes ∧
      e.subject check_c88e4faede7c_33.lead = .yes ∧ frameMatches check_c88e4faede7c_33 e = .yes ∧ e.excepted = .no ∧
      found check_c88e4faede7c_33 e true = true ∧ found check_c88e4faede7c_33 e false = false :=
  support_iff check_c88e4faede7c_33 e
example : tests check_c88e4faede7c_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十七条（节选）　驾乘人员休息、检查车辆应当进入服务区。
主语或事项与履行记录
-/
def check_c88e4faede7c_37 : Rule :=
  ⟨"驾乘人员休息、检查车辆", .subject, "应当进入服务区"⟩
theorem rule_c88e4faede7c_37 (e : Evidence) :
    review check_c88e4faede7c_37 e = .supports ↔ e.scope check_c88e4faede7c_37.lead = .yes ∧
      e.subject check_c88e4faede7c_37.lead = .yes ∧ frameMatches check_c88e4faede7c_37 e = .yes ∧ e.excepted = .no ∧
      found check_c88e4faede7c_37 e true = true ∧ found check_c88e4faede7c_37 e false = false :=
  support_iff check_c88e4faede7c_37 e
example : tests check_c88e4faede7c_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十六条（节选）　收费站应当开足收费道口，保障车辆正常通行，避免车辆拥挤、堵塞。
主语或事项与履行记录
-/
def check_c88e4faede7c_46 : Rule :=
  ⟨"收费站", .subject, "应当开足收费道口，保障车辆正常通行，避免车辆拥挤、堵塞"⟩
theorem rule_c88e4faede7c_46 (e : Evidence) :
    review check_c88e4faede7c_46 e = .supports ↔ e.scope check_c88e4faede7c_46.lead = .yes ∧
      e.subject check_c88e4faede7c_46.lead = .yes ∧ frameMatches check_c88e4faede7c_46 e = .yes ∧ e.excepted = .no ∧
      found check_c88e4faede7c_46 e true = true ∧ found check_c88e4faede7c_46 e false = false :=
  support_iff check_c88e4faede7c_46 e
example : tests check_c88e4faede7c_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三条（节选）　示范区应当以实施创新驱动发展战略为核心，充分发挥区域科教人才优势和开发开放优势，开展激励创新政策先行先试，激发各类创新主体活力，加快科技成果转移转化，提升区域创新体系整体效能，建设成为创新驱动发展引领区、深化科技体制改革试验区、区域创新一体化先行区和具有国际竞争力的创新型经济发展高地。
主语或事项与履行记录
-/
def check_b469cd6bb122_3 : Rule :=
  ⟨"示范区", .subject, "应当以实施创新驱动发展战略为核心，充分发挥区域科教人才优势和开发开放优势，开展激励创新政策先行先试，激发各类创新主体活力，加快科技成果转移转化，提升区域创新体系整体效能，建设成为创新驱动发展引领区、深化科技体制改革试验区、区域创新一体化先行区和具有国际竞争力的创新型经济发展高地"⟩
theorem rule_b469cd6bb122_3 (e : Evidence) :
    review check_b469cd6bb122_3 e = .supports ↔ e.scope check_b469cd6bb122_3.lead = .yes ∧
      e.subject check_b469cd6bb122_3.lead = .yes ∧ frameMatches check_b469cd6bb122_3 e = .yes ∧ e.excepted = .no ∧
      found check_b469cd6bb122_3 e true = true ∧ found check_b469cd6bb122_3 e false = false :=
  support_iff check_b469cd6bb122_3 e
set_option maxRecDepth 4096 in
example : tests check_b469cd6bb122_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第七条（节选）　示范区的规划与建设应当着力优化创新布局，加强创新资源整合集聚和开放共享，推动创新要素合理流动，建立健全产业发展、科技创新、公共服务、社会管理和城乡建设统筹机制，构建开放型区域创新体系，促进区域创新一体化发展。
主语或事项与履行记录
-/
def check_b469cd6bb122_7 : Rule :=
  ⟨"示范区的规划与建设", .subject, "应当着力优化创新布局，加强创新资源整合集聚和开放共享，推动创新要素合理流动，建立健全产业发展、科技创新、公共服务、社会管理和城乡建设统筹机制，构建开放型区域创新体系，促进区域创新一体化发展"⟩
theorem rule_b469cd6bb122_7 (e : Evidence) :
    review check_b469cd6bb122_7 e = .supports ↔ e.scope check_b469cd6bb122_7.lead = .yes ∧
      e.subject check_b469cd6bb122_7.lead = .yes ∧ frameMatches check_b469cd6bb122_7 e = .yes ∧ e.excepted = .no ∧
      found check_b469cd6bb122_7 e true = true ∧ found check_b469cd6bb122_7 e false = false :=
  support_iff check_b469cd6bb122_7 e
example : tests check_b469cd6bb122_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
