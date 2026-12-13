import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十八条（节选）　自贸试验区应当推动与境外产业园区合作，探索建立产业互联、设施互通、政策互惠的协同合作机制，构建境内外联动的跨境产业链。
主语或事项与履行记录
-/
def check_113d7b3ae463_38 : Rule :=
  ⟨"自贸试验区", .subject, "应当推动与境外产业园区合作，探索建立产业互联、设施互通、政策互惠的协同合作机制，构建境内外联动的跨境产业链"⟩
theorem rule_113d7b3ae463_38 (e : Evidence) :
    review check_113d7b3ae463_38 e = .supports ↔ e.scope check_113d7b3ae463_38.lead = .yes ∧
      e.subject check_113d7b3ae463_38.lead = .yes ∧ frameMatches check_113d7b3ae463_38 e = .yes ∧ e.excepted = .no ∧
      found check_113d7b3ae463_38 e true = true ∧ found check_113d7b3ae463_38 e false = false :=
  support_iff check_113d7b3ae463_38 e
example : tests check_113d7b3ae463_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十二条（节选）　自贸试验区应当对接国际通行的营商环境评价指标，建立同国际投资和贸易通行规则相衔接的制度体系，打造市场化、法治化、国际化营商环境。
主语或事项与履行记录
-/
def check_113d7b3ae463_42 : Rule :=
  ⟨"自贸试验区", .subject, "应当对接国际通行的营商环境评价指标，建立同国际投资和贸易通行规则相衔接的制度体系，打造市场化、法治化、国际化营商环境"⟩
theorem rule_113d7b3ae463_42 (e : Evidence) :
    review check_113d7b3ae463_42 e = .supports ↔ e.scope check_113d7b3ae463_42.lead = .yes ∧
      e.subject check_113d7b3ae463_42.lead = .yes ∧ frameMatches check_113d7b3ae463_42 e = .yes ∧ e.excepted = .no ∧
      found check_113d7b3ae463_42 e true = true ∧ found check_113d7b3ae463_42 e false = false :=
  support_iff check_113d7b3ae463_42 e
example : tests check_113d7b3ae463_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十九条（节选）　过渡区内格拉球山、卧虎山、冰洞、龙门石寨等周边五百米区域内的速生丰产林整地，应当按照总体规划的要求限期还林。
主语或事项与履行记录
-/
def check_c8471662bcb3_19 : Rule :=
  ⟨"过渡区内格拉球山、卧虎山、冰洞、龙门石寨等周边五百米区域内的速生丰产林整地，", .subject, "应当按照总体规划的要求限期还林"⟩
theorem rule_c8471662bcb3_19 (e : Evidence) :
    review check_c8471662bcb3_19 e = .supports ↔ e.scope check_c8471662bcb3_19.lead = .yes ∧
      e.subject check_c8471662bcb3_19.lead = .yes ∧ frameMatches check_c8471662bcb3_19 e = .yes ∧ e.excepted = .no ∧
      found check_c8471662bcb3_19 e true = true ∧ found check_c8471662bcb3_19 e false = false :=
  support_iff check_c8471662bcb3_19 e
example : tests check_c8471662bcb3_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第八条（节选）　专门委员会组成人员中，应当有一定数量的专职组成人员和常务委员会委员。
主语或事项与履行记录
-/
def check_0637f9d1bc83_8 : Rule :=
  ⟨"专门委员会组成人员中，", .subject, "应当有一定数量的专职组成人员和常务委员会委员"⟩
theorem rule_0637f9d1bc83_8 (e : Evidence) :
    review check_0637f9d1bc83_8 e = .supports ↔ e.scope check_0637f9d1bc83_8.lead = .yes ∧
      e.subject check_0637f9d1bc83_8.lead = .yes ∧ frameMatches check_0637f9d1bc83_8 e = .yes ∧ e.excepted = .no ∧
      found check_0637f9d1bc83_8 e true = true ∧ found check_0637f9d1bc83_8 e false = false :=
  support_iff check_0637f9d1bc83_8 e
example : tests check_0637f9d1bc83_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十七条（节选）　常务委员会会议审议法规案，遇到意见分歧较大的或者重要的问题，应当召开联组会议或者全体会议审议。
主语或事项与履行记录
-/
def check_56ec4f7d4708_57 : Rule :=
  ⟨"常务委员会会议审议法规案，遇到意见分歧较大的或者重要的问题，", .subject, "应当召开联组会议或者全体会议审议"⟩
theorem rule_56ec4f7d4708_57 (e : Evidence) :
    review check_56ec4f7d4708_57 e = .supports ↔ e.scope check_56ec4f7d4708_57.lead = .yes ∧
      e.subject check_56ec4f7d4708_57.lead = .yes ∧ frameMatches check_56ec4f7d4708_57 e = .yes ∧ e.excepted = .no ∧
      found check_56ec4f7d4708_57 e true = true ∧ found check_56ec4f7d4708_57 e false = false :=
  support_iff check_56ec4f7d4708_57 e
example : tests check_56ec4f7d4708_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十四条（节选）　撤销上述职务的决定，应当报省人民代表大会备案。
主语或事项与履行记录
-/
def check_95416d903dba_14 : Rule :=
  ⟨"撤销上述职务的决定，", .subject, "应当报省人民代表大会备案"⟩
theorem rule_95416d903dba_14 (e : Evidence) :
    review check_95416d903dba_14 e = .supports ↔ e.scope check_95416d903dba_14.lead = .yes ∧
      e.subject check_95416d903dba_14.lead = .yes ∧ frameMatches check_95416d903dba_14 e = .yes ∧ e.excepted = .no ∧
      found check_95416d903dba_14 e true = true ∧ found check_95416d903dba_14 e false = false :=
  support_iff check_95416d903dba_14 e
example : tests check_95416d903dba_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第七条（节选）　公民申请旁听省人大常委会会议，应当持本人身份证和工作单位或者街道办事处、村民委员会的介绍信，于会议召开七日前到省人大常委会办公厅报名，并于会议召开前领取旁听证。
主语或事项与履行记录
-/
def check_1dfa7aa0849b_7 : Rule :=
  ⟨"公民申请旁听省人大常委会会议，", .subject, "应当持本人身份证和工作单位或者街道办事处、村民委员会的介绍信，于会议召开七日前到省人大常委会办公厅报名，并于会议召开前领取旁听证"⟩
theorem rule_1dfa7aa0849b_7 (e : Evidence) :
    review check_1dfa7aa0849b_7 e = .supports ↔ e.scope check_1dfa7aa0849b_7.lead = .yes ∧
      e.subject check_1dfa7aa0849b_7.lead = .yes ∧ frameMatches check_1dfa7aa0849b_7 e = .yes ∧ e.excepted = .no ∧
      found check_1dfa7aa0849b_7 e true = true ∧ found check_1dfa7aa0849b_7 e false = false :=
  support_iff check_1dfa7aa0849b_7 e
example : tests check_1dfa7aa0849b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第十五条（节选）　常务委员会组成人员在常务委员会全体会议、联组会议和分组会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_f951edc41cab_15 : Rule :=
  ⟨"常务委员会组成人员在常务委员会全体会议、联组会议和分组会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_f951edc41cab_15 (e : Evidence) :
    review check_f951edc41cab_15 e = .supports ↔ e.scope check_f951edc41cab_15.lead = .yes ∧
      e.subject check_f951edc41cab_15.lead = .yes ∧ frameMatches check_f951edc41cab_15 e = .yes ∧ e.excepted = .no ∧
      found check_f951edc41cab_15 e true = true ∧ found check_f951edc41cab_15 e false = false :=
  support_iff check_f951edc41cab_15 e
example : tests check_f951edc41cab_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十二条（节选）　秘书处应当制定并印发会议守则，以及列席人员、旁听人员、工作人员行为准则。
主语或事项与履行记录
-/
def check_812790524f39_22 : Rule :=
  ⟨"秘书处", .subject, "应当制定并印发会议守则，以及列席人员、旁听人员、工作人员行为准则"⟩
theorem rule_812790524f39_22 (e : Evidence) :
    review check_812790524f39_22 e = .supports ↔ e.scope check_812790524f39_22.lead = .yes ∧
      e.subject check_812790524f39_22.lead = .yes ∧ frameMatches check_812790524f39_22 e = .yes ∧ e.excepted = .no ∧
      found check_812790524f39_22 e true = true ∧ found check_812790524f39_22 e false = false :=
  support_iff check_812790524f39_22 e
example : tests check_812790524f39_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十七条（节选）　省、市（地）、县（市、区）、乡镇（街道）各级领导班子成员应当包联企业（项目）。
主语或事项与履行记录
-/
def check_d525f3e32ae3_17 : Rule :=
  ⟨"省、市（地）、县（市、区）、乡镇（街道）各级领导班子成员", .subject, "应当包联企业（项目）"⟩
theorem rule_d525f3e32ae3_17 (e : Evidence) :
    review check_d525f3e32ae3_17 e = .supports ↔ e.scope check_d525f3e32ae3_17.lead = .yes ∧
      e.subject check_d525f3e32ae3_17.lead = .yes ∧ frameMatches check_d525f3e32ae3_17 e = .yes ∧ e.excepted = .no ∧
      found check_d525f3e32ae3_17 e true = true ∧ found check_d525f3e32ae3_17 e false = false :=
  support_iff check_d525f3e32ae3_17 e
example : tests check_d525f3e32ae3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十二条（节选）　新闻媒体应当广泛宣传中小企业先进典型，报道优秀企业家的先进事迹，营造尊重和激励企业家干事创业的良好环境。
主语或事项与履行记录
-/
def check_579466a734db_22 : Rule :=
  ⟨"新闻媒体", .subject, "应当广泛宣传中小企业先进典型，报道优秀企业家的先进事迹，营造尊重和激励企业家干事创业的良好环境"⟩
theorem rule_579466a734db_22 (e : Evidence) :
    review check_579466a734db_22 e = .supports ↔ e.scope check_579466a734db_22.lead = .yes ∧
      e.subject check_579466a734db_22.lead = .yes ∧ frameMatches check_579466a734db_22 e = .yes ∧ e.excepted = .no ∧
      found check_579466a734db_22 e true = true ∧ found check_579466a734db_22 e false = false :=
  support_iff check_579466a734db_22 e
example : tests check_579466a734db_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十九条（节选）　农村集体经济组织编制和调整年度财务预（决）算方案，应当报乡（镇）人民政府或者街道办事处备案。
主语或事项与履行记录
-/
def check_dfdb2f762c2a_39 : Rule :=
  ⟨"农村集体经济组织编制和调整年度财务预（决）算方案，", .subject, "应当报乡（镇）人民政府或者街道办事处备案"⟩
theorem rule_dfdb2f762c2a_39 (e : Evidence) :
    review check_dfdb2f762c2a_39 e = .supports ↔ e.scope check_dfdb2f762c2a_39.lead = .yes ∧
      e.subject check_dfdb2f762c2a_39.lead = .yes ∧ frameMatches check_dfdb2f762c2a_39 e = .yes ∧ e.excepted = .no ∧
      found check_dfdb2f762c2a_39 e true = true ∧ found check_dfdb2f762c2a_39 e false = false :=
  support_iff check_dfdb2f762c2a_39 e
example : tests check_dfdb2f762c2a_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十七条（节选）　选区的划分，应当便于选民参加选举活动和选举工作，便于选民了解代表候选人和代表联系选民，便于选民监督代表和补选、撤换代表，并与代表名额分配统筹考虑。
主语或事项与履行记录
-/
def check_187968d4aeae_27 : Rule :=
  ⟨"选区的划分，", .subject, "应当便于选民参加选举活动和选举工作，便于选民了解代表候选人和代表联系选民，便于选民监督代表和补选、撤换代表，并与代表名额分配统筹考虑"⟩
theorem rule_187968d4aeae_27 (e : Evidence) :
    review check_187968d4aeae_27 e = .supports ↔ e.scope check_187968d4aeae_27.lead = .yes ∧
      e.subject check_187968d4aeae_27.lead = .yes ∧ frameMatches check_187968d4aeae_27 e = .yes ∧ e.excepted = .no ∧
      found check_187968d4aeae_27 e true = true ∧ found check_187968d4aeae_27 e false = false :=
  support_iff check_187968d4aeae_27 e
example : tests check_187968d4aeae_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第四条（节选）　县级以上各级人民代表大会常务委员会开展规范性文件备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保护公民、法人和其他组织的合法权益，维护国家法制统一。
主语或事项与履行记录
-/
def check_f488c3c61add_4 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会开展规范性文件备案审查工作", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保护公民、法人和其他组织的合法权益，维护国家法制统一"⟩
theorem rule_f488c3c61add_4 (e : Evidence) :
    review check_f488c3c61add_4 e = .supports ↔ e.scope check_f488c3c61add_4.lead = .yes ∧
      e.subject check_f488c3c61add_4.lead = .yes ∧ frameMatches check_f488c3c61add_4 e = .yes ∧ e.excepted = .no ∧
      found check_f488c3c61add_4 e true = true ∧ found check_f488c3c61add_4 e false = false :=
  support_iff check_f488c3c61add_4 e
set_option maxRecDepth 4096 in
example : tests check_f488c3c61add_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第七条（节选）　规范性文件备案审查工作应当践行全过程人民民主，畅通人民群众诉求表达渠道，坚持与人大代表工作相结合，发挥基层立法联系点民意直通车作用，引导社会各方面有序参与备案审查工作，保障人民群众的知情权、参与权、表达权、监督权。
主语或事项与履行记录
-/
def check_f488c3c61add_7 : Rule :=
  ⟨"规范性文件备案审查工作", .subject, "应当践行全过程人民民主，畅通人民群众诉求表达渠道，坚持与人大代表工作相结合，发挥基层立法联系点民意直通车作用，引导社会各方面有序参与备案审查工作，保障人民群众的知情权、参与权、表达权、监督权"⟩
theorem rule_f488c3c61add_7 (e : Evidence) :
    review check_f488c3c61add_7 e = .supports ↔ e.scope check_f488c3c61add_7.lead = .yes ∧
      e.subject check_f488c3c61add_7.lead = .yes ∧ frameMatches check_f488c3c61add_7 e = .yes ∧ e.excepted = .no ∧
      found check_f488c3c61add_7 e true = true ∧ found check_f488c3c61add_7 e false = false :=
  support_iff check_f488c3c61add_7 e
example : tests check_f488c3c61add_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十六条（节选）　拟讨论的涉及重大体制、重大政策调整和重大创新举措等的决定决议草案，应当先向同级党委请示报告。
主语或事项与履行记录
-/
def check_bfd7338bf585_16 : Rule :=
  ⟨"拟讨论的涉及重大体制、重大政策调整和重大创新举措等的决定决议草案，", .subject, "应当先向同级党委请示报告"⟩
theorem rule_bfd7338bf585_16 (e : Evidence) :
    review check_bfd7338bf585_16 e = .supports ↔ e.scope check_bfd7338bf585_16.lead = .yes ∧
      e.subject check_bfd7338bf585_16.lead = .yes ∧ frameMatches check_bfd7338bf585_16 e = .yes ∧ e.excepted = .no ∧
      found check_bfd7338bf585_16 e true = true ∧ found check_bfd7338bf585_16 e false = false :=
  support_iff check_bfd7338bf585_16 e
example : tests check_bfd7338bf585_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十二条（节选）　新区应当发挥地缘优势，创新开放模式，拓宽开放合作领域，搭建开放合作平台，加强与俄罗斯、东北亚等国家和地区的全方位合作，提升对外开放合作水平。
主语或事项与履行记录
-/
def check_f25e31399f35_22 : Rule :=
  ⟨"新区", .subject, "应当发挥地缘优势，创新开放模式，拓宽开放合作领域，搭建开放合作平台，加强与俄罗斯、东北亚等国家和地区的全方位合作，提升对外开放合作水平"⟩
theorem rule_f25e31399f35_22 (e : Evidence) :
    review check_f25e31399f35_22 e = .supports ↔ e.scope check_f25e31399f35_22.lead = .yes ∧
      e.subject check_f25e31399f35_22.lead = .yes ∧ frameMatches check_f25e31399f35_22 e = .yes ∧ e.excepted = .no ∧
      found check_f25e31399f35_22 e true = true ∧ found check_f25e31399f35_22 e false = false :=
  support_iff check_f25e31399f35_22 e
example : tests check_f25e31399f35_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十八条（节选）　新区管委会应当完善和创新人才服务机制和保障措施，为符合条件的各类人才到新区工作提供创业就业、社会保险、就医保障等帮助和便利，给予安家补助，解决配偶就业、子女入托入学问题。
主语或事项与履行记录
-/
def check_f25e31399f35_48 : Rule :=
  ⟨"新区管委会", .subject, "应当完善和创新人才服务机制和保障措施，为符合条件的各类人才到新区工作提供创业就业、社会保险、就医保障等帮助和便利，给予安家补助，解决配偶就业、子女入托入学问题"⟩
theorem rule_f25e31399f35_48 (e : Evidence) :
    review check_f25e31399f35_48 e = .supports ↔ e.scope check_f25e31399f35_48.lead = .yes ∧
      e.subject check_f25e31399f35_48.lead = .yes ∧ frameMatches check_f25e31399f35_48 e = .yes ∧ e.excepted = .no ∧
      found check_f25e31399f35_48 e true = true ∧ found check_f25e31399f35_48 e false = false :=
  support_iff check_f25e31399f35_48 e
example : tests check_f25e31399f35_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十条（节选）　新区管委会应当恪尽职守、严格依法行政，加强法治工作队伍建设和法治人才培养，推进法治社会建设，依法防范处置风险、化解矛盾、维护权益，营造良好的法治环境，建设法治新区。
主语或事项与履行记录
-/
def check_f25e31399f35_50 : Rule :=
  ⟨"新区管委会", .subject, "应当恪尽职守、严格依法行政，加强法治工作队伍建设和法治人才培养，推进法治社会建设，依法防范处置风险、化解矛盾、维护权益，营造良好的法治环境，建设法治新区"⟩
theorem rule_f25e31399f35_50 (e : Evidence) :
    review check_f25e31399f35_50 e = .supports ↔ e.scope check_f25e31399f35_50.lead = .yes ∧
      e.subject check_f25e31399f35_50.lead = .yes ∧ frameMatches check_f25e31399f35_50 e = .yes ∧ e.excepted = .no ∧
      found check_f25e31399f35_50 e true = true ∧ found check_f25e31399f35_50 e false = false :=
  support_iff check_f25e31399f35_50 e
example : tests check_f25e31399f35_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十九条（节选）　县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_84ad85b43a94_49 : Rule :=
  ⟨"县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_84ad85b43a94_49 (e : Evidence) :
    review check_84ad85b43a94_49 e = .supports ↔ e.scope check_84ad85b43a94_49.lead = .yes ∧
      e.subject check_84ad85b43a94_49.lead = .yes ∧ frameMatches check_84ad85b43a94_49 e = .yes ∧ e.excepted = .no ∧
      found check_84ad85b43a94_49 e true = true ∧ found check_84ad85b43a94_49 e false = false :=
  support_iff check_84ad85b43a94_49 e
example : tests check_84ad85b43a94_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第三条（节选）　在本省城市规划区内，从事房地产开发，实施房地产开发管理，应当遵守本条例。
主语或事项与履行记录
-/
def check_cd1a5c8936f2_3 : Rule :=
  ⟨"在本省城市规划区内，从事房地产开发，实施房地产开发管理，", .subject, "应当遵守本条例"⟩
theorem rule_cd1a5c8936f2_3 (e : Evidence) :
    review check_cd1a5c8936f2_3 e = .supports ↔ e.scope check_cd1a5c8936f2_3.lead = .yes ∧
      e.subject check_cd1a5c8936f2_3.lead = .yes ∧ frameMatches check_cd1a5c8936f2_3 e = .yes ∧ e.excepted = .no ∧
      found check_cd1a5c8936f2_3 e true = true ∧ found check_cd1a5c8936f2_3 e false = false :=
  support_iff check_cd1a5c8936f2_3 e
example : tests check_cd1a5c8936f2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十三条（节选）　清扫的冰雪应当堆放到指定地点。
主语或事项与履行记录
-/
def check_b7c3712e1ee0_13 : Rule :=
  ⟨"清扫的冰雪", .subject, "应当堆放到指定地点"⟩
theorem rule_b7c3712e1ee0_13 (e : Evidence) :
    review check_b7c3712e1ee0_13 e = .supports ↔ e.scope check_b7c3712e1ee0_13.lead = .yes ∧
      e.subject check_b7c3712e1ee0_13.lead = .yes ∧ frameMatches check_b7c3712e1ee0_13 e = .yes ∧ e.excepted = .no ∧
      found check_b7c3712e1ee0_13 e true = true ∧ found check_b7c3712e1ee0_13 e false = false :=
  support_iff check_b7c3712e1ee0_13 e
example : tests check_b7c3712e1ee0_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十三条（节选）　燃气发展规划范围内新建、改建、扩建建设工程配套建设的燃气设施，应当与主体工程同步设计、同步施工、同步验收。
主语或事项与履行记录
-/
def check_0a5e361c8c30_13 : Rule :=
  ⟨"燃气发展规划范围内新建、改建、扩建建设工程配套建设的燃气设施，", .subject, "应当与主体工程同步设计、同步施工、同步验收"⟩
theorem rule_0a5e361c8c30_13 (e : Evidence) :
    review check_0a5e361c8c30_13 e = .supports ↔ e.scope check_0a5e361c8c30_13.lead = .yes ∧
      e.subject check_0a5e361c8c30_13.lead = .yes ∧ frameMatches check_0a5e361c8c30_13 e = .yes ∧ e.excepted = .no ∧
      found check_0a5e361c8c30_13 e true = true ∧ found check_0a5e361c8c30_13 e false = false :=
  support_iff check_0a5e361c8c30_13 e
example : tests check_0a5e361c8c30_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，转变经济发展方式，优化产业结构和布局，调整能源结构、交通运输结构。
主语或事项与履行记录
-/
def check_97badc8bd6e7_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，转变经济发展方式，优化产业结构和布局，调整能源结构、交通运输结构"⟩
theorem rule_97badc8bd6e7_3 (e : Evidence) :
    review check_97badc8bd6e7_3 e = .supports ↔ e.scope check_97badc8bd6e7_3.lead = .yes ∧
      e.subject check_97badc8bd6e7_3.lead = .yes ∧ frameMatches check_97badc8bd6e7_3 e = .yes ∧ e.excepted = .no ∧
      found check_97badc8bd6e7_3 e true = true ∧ found check_97badc8bd6e7_3 e false = false :=
  support_iff check_97badc8bd6e7_3 e
example : tests check_97badc8bd6e7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四条（节选）　常务委员会行使监督职权，应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴。
主语或事项与履行记录
-/
def check_4c1bc09cc0a7_4 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，保障全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴"⟩
theorem rule_4c1bc09cc0a7_4 (e : Evidence) :
    review check_4c1bc09cc0a7_4 e = .supports ↔ e.scope check_4c1bc09cc0a7_4.lead = .yes ∧
      e.subject check_4c1bc09cc0a7_4.lead = .yes ∧ frameMatches check_4c1bc09cc0a7_4 e = .yes ∧ e.excepted = .no ∧
      found check_4c1bc09cc0a7_4 e true = true ∧ found check_4c1bc09cc0a7_4 e false = false :=
  support_iff check_4c1bc09cc0a7_4 e
example : tests check_4c1bc09cc0a7_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十一条（节选）　适龄女性儿童少年应当接受义务教育。
主语或事项与履行记录
-/
def check_2e9ac0e0265f_11 : Rule :=
  ⟨"适龄女性儿童少年", .subject, "应当接受义务教育"⟩
theorem rule_2e9ac0e0265f_11 (e : Evidence) :
    review check_2e9ac0e0265f_11 e = .supports ↔ e.scope check_2e9ac0e0265f_11.lead = .yes ∧
      e.subject check_2e9ac0e0265f_11.lead = .yes ∧ frameMatches check_2e9ac0e0265f_11 e = .yes ∧ e.excepted = .no ∧
      found check_2e9ac0e0265f_11 e true = true ∧ found check_2e9ac0e0265f_11 e false = false :=
  support_iff check_2e9ac0e0265f_11 e
example : tests check_2e9ac0e0265f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第二十七条（节选）　同一顺序的法定继承人中，在同等条件下，对老年妇女和丧失劳动能力并且无生活来源的妇女应当给予照顾。
主语或事项与履行记录
-/
def check_2e9ac0e0265f_27 : Rule :=
  ⟨"同一顺序的法定继承人中，在同等条件下，对老年妇女和丧失劳动能力并且无生活来源的妇女", .subject, "应当给予照顾"⟩
theorem rule_2e9ac0e0265f_27 (e : Evidence) :
    review check_2e9ac0e0265f_27 e = .supports ↔ e.scope check_2e9ac0e0265f_27.lead = .yes ∧
      e.subject check_2e9ac0e0265f_27.lead = .yes ∧ frameMatches check_2e9ac0e0265f_27 e = .yes ∧ e.excepted = .no ∧
      found check_2e9ac0e0265f_27 e true = true ∧ found check_2e9ac0e0265f_27 e false = false :=
  support_iff check_2e9ac0e0265f_27 e
example : tests check_2e9ac0e0265f_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第七条（节选）　省、市人民代表大会和归侨、侨眷人数较多的县（市、区），乡、民族乡、镇人民代表大会应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_4a7fc570db0b_7 : Rule :=
  ⟨"省、市人民代表大会和归侨、侨眷人数较多的县（市、区），乡、民族乡、镇人民代表大会", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_4a7fc570db0b_7 (e : Evidence) :
    review check_4a7fc570db0b_7 e = .supports ↔ e.scope check_4a7fc570db0b_7.lead = .yes ∧
      e.subject check_4a7fc570db0b_7.lead = .yes ∧ frameMatches check_4a7fc570db0b_7 e = .yes ∧ e.excepted = .no ∧
      found check_4a7fc570db0b_7 e true = true ∧ found check_4a7fc570db0b_7 e false = false :=
  support_iff check_4a7fc570db0b_7 e
example : tests check_4a7fc570db0b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第八条（节选）　防洪洪水应当蓄泄兼施、标本兼治，有计划地进行堤防加固、水库除险和河道整治;实行封山育林，退耕还林，扩大林草植被，涵养水源，加强流域水土流失的综合治理。
主语或事项与履行记录
-/
def check_d2e42380659c_8 : Rule :=
  ⟨"防洪洪水", .subject, "应当蓄泄兼施、标本兼治，有计划地进行堤防加固、水库除险和河道整治;实行封山育林，退耕还林，扩大林草植被，涵养水源，加强流域水土流失的综合治理"⟩
theorem rule_d2e42380659c_8 (e : Evidence) :
    review check_d2e42380659c_8 e = .supports ↔ e.scope check_d2e42380659c_8.lead = .yes ∧
      e.subject check_d2e42380659c_8.lead = .yes ∧ frameMatches check_d2e42380659c_8 e = .yes ∧ e.excepted = .no ∧
      found check_d2e42380659c_8 e true = true ∧ found check_d2e42380659c_8 e false = false :=
  support_iff check_d2e42380659c_8 e
example : tests check_d2e42380659c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十条（节选）　设区的市的人民政府（行政公署）、县级人民政府民政部门应当会同同级自然资源等部门，根据国土空间规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，报本级人民政府批准后实施。
主语或事项与履行记录
-/
def check_fce799a30c2e_10 : Rule :=
  ⟨"设区的市的人民政府（行政公署）、县级人民政府民政部门", .subject, "应当会同同级自然资源等部门，根据国土空间规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，报本级人民政府批准后实施"⟩
theorem rule_fce799a30c2e_10 (e : Evidence) :
    review check_fce799a30c2e_10 e = .supports ↔ e.scope check_fce799a30c2e_10.lead = .yes ∧
      e.subject check_fce799a30c2e_10.lead = .yes ∧ frameMatches check_fce799a30c2e_10 e = .yes ∧ e.excepted = .no ∧
      found check_fce799a30c2e_10 e true = true ∧ found check_fce799a30c2e_10 e false = false :=
  support_iff check_fce799a30c2e_10 e
example : tests check_fce799a30c2e_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三条（节选）　志愿服务工作应当坚持中国共产党的领导，培育和践行社会主义核心价值观，弘扬奉献、友爱、互助、进步的志愿精神，健全志愿服务体系，支持志愿者、志愿服务组织、志愿服务工作者广泛开展志愿服务活动，满足人民群众日益增长的社会服务需求。
主语或事项与履行记录
-/
def check_73d48fc7b4ed_3 : Rule :=
  ⟨"志愿服务工作", .subject, "应当坚持中国共产党的领导，培育和践行社会主义核心价值观，弘扬奉献、友爱、互助、进步的志愿精神，健全志愿服务体系，支持志愿者、志愿服务组织、志愿服务工作者广泛开展志愿服务活动，满足人民群众日益增长的社会服务需求"⟩
theorem rule_73d48fc7b4ed_3 (e : Evidence) :
    review check_73d48fc7b4ed_3 e = .supports ↔ e.scope check_73d48fc7b4ed_3.lead = .yes ∧
      e.subject check_73d48fc7b4ed_3.lead = .yes ∧ frameMatches check_73d48fc7b4ed_3 e = .yes ∧ e.excepted = .no ∧
      found check_73d48fc7b4ed_3 e true = true ∧ found check_73d48fc7b4ed_3 e false = false :=
  support_iff check_73d48fc7b4ed_3 e
example : tests check_73d48fc7b4ed_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十一条（节选）　县级以上人民政府及其有关部门、各类园区应当深化龙粤对口合作，加强与京津冀、长江经济带和粤港澳大湾区等区域经济合作，利用省内外重点展洽平台，拓展合作领域，推动投资项目落地。
主语或事项与履行记录
-/
def check_bd7007b3b854_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门、各类园区", .subject, "应当深化龙粤对口合作，加强与京津冀、长江经济带和粤港澳大湾区等区域经济合作，利用省内外重点展洽平台，拓展合作领域，推动投资项目落地"⟩
theorem rule_bd7007b3b854_11 (e : Evidence) :
    review check_bd7007b3b854_11 e = .supports ↔ e.scope check_bd7007b3b854_11.lead = .yes ∧
      e.subject check_bd7007b3b854_11.lead = .yes ∧ frameMatches check_bd7007b3b854_11 e = .yes ∧ e.excepted = .no ∧
      found check_bd7007b3b854_11 e true = true ∧ found check_bd7007b3b854_11 e false = false :=
  support_iff check_bd7007b3b854_11 e
example : tests check_bd7007b3b854_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十一条（节选）　项目首席服务员应当全面了解投资项目服务保障需求，宣传解读投资政策措施，根据需求提供代办、帮办等服务，全程跟踪项目实施，接受服务专班的指导。
主语或事项与履行记录
-/
def check_bd7007b3b854_21 : Rule :=
  ⟨"项目首席服务员", .subject, "应当全面了解投资项目服务保障需求，宣传解读投资政策措施，根据需求提供代办、帮办等服务，全程跟踪项目实施，接受服务专班的指导"⟩
theorem rule_bd7007b3b854_21 (e : Evidence) :
    review check_bd7007b3b854_21 e = .supports ↔ e.scope check_bd7007b3b854_21.lead = .yes ∧
      e.subject check_bd7007b3b854_21.lead = .yes ∧ frameMatches check_bd7007b3b854_21 e = .yes ∧ e.excepted = .no ∧
      found check_bd7007b3b854_21 e true = true ∧ found check_bd7007b3b854_21 e false = false :=
  support_iff check_bd7007b3b854_21 e
example : tests check_bd7007b3b854_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十四条（节选）　省、市级电视台和广播电台应当分别开办电视手语节目和残疾人专题广播栏目。
主语或事项与履行记录
-/
def check_0c10d98d54c1_34 : Rule :=
  ⟨"省、市级电视台和广播电台", .subject, "应当分别开办电视手语节目和残疾人专题广播栏目"⟩
theorem rule_0c10d98d54c1_34 (e : Evidence) :
    review check_0c10d98d54c1_34 e = .supports ↔ e.scope check_0c10d98d54c1_34.lead = .yes ∧
      e.subject check_0c10d98d54c1_34.lead = .yes ∧ frameMatches check_0c10d98d54c1_34 e = .yes ∧ e.excepted = .no ∧
      found check_0c10d98d54c1_34 e true = true ∧ found check_0c10d98d54c1_34 e false = false :=
  support_iff check_0c10d98d54c1_34 e
example : tests check_0c10d98d54c1_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十七条（节选）　开展新型农村社会养老保险的县级人民政府对参加新型农村社会养老保险的缴费困难的农村重度残疾人，应当为其代缴全部或者部分最低标准的养老保险费。
主语或事项与履行记录
-/
def check_0c10d98d54c1_37 : Rule :=
  ⟨"开展新型农村社会养老保险的县级人民政府对参加新型农村社会养老保险的缴费困难的农村重度残疾人，", .subject, "应当为其代缴全部或者部分最低标准的养老保险费"⟩
theorem rule_0c10d98d54c1_37 (e : Evidence) :
    review check_0c10d98d54c1_37 e = .supports ↔ e.scope check_0c10d98d54c1_37.lead = .yes ∧
      e.subject check_0c10d98d54c1_37.lead = .yes ∧ frameMatches check_0c10d98d54c1_37 e = .yes ∧ e.excepted = .no ∧
      found check_0c10d98d54c1_37 e true = true ∧ found check_0c10d98d54c1_37 e false = false :=
  support_iff check_0c10d98d54c1_37 e
example : tests check_0c10d98d54c1_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十条（节选）　居住在城镇的孕妇应当住院分娩。
主语或事项与履行记录
-/
def check_2faecfb8e650_20 : Rule :=
  ⟨"居住在城镇的孕妇", .subject, "应当住院分娩"⟩
theorem rule_2faecfb8e650_20 (e : Evidence) :
    review check_2faecfb8e650_20 e = .supports ↔ e.scope check_2faecfb8e650_20.lead = .yes ∧
      e.subject check_2faecfb8e650_20.lead = .yes ∧ frameMatches check_2faecfb8e650_20 e = .yes ∧ e.excepted = .no ∧
      found check_2faecfb8e650_20 e true = true ∧ found check_2faecfb8e650_20 e false = false :=
  support_iff check_2faecfb8e650_20 e
example : tests check_2faecfb8e650_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十四条（节选）　母乳喂养是母亲应尽的义务，全社会都应当保护和支持母乳喂养。
主语或事项与履行记录
-/
def check_2faecfb8e650_24 : Rule :=
  ⟨"母乳喂养是母亲应尽的义务，全社会都", .subject, "应当保护和支持母乳喂养"⟩
theorem rule_2faecfb8e650_24 (e : Evidence) :
    review check_2faecfb8e650_24 e = .supports ↔ e.scope check_2faecfb8e650_24.lead = .yes ∧
      e.subject check_2faecfb8e650_24.lead = .yes ∧ frameMatches check_2faecfb8e650_24 e = .yes ∧ e.excepted = .no ∧
      found check_2faecfb8e650_24 e true = true ∧ found check_2faecfb8e650_24 e false = false :=
  support_iff check_2faecfb8e650_24 e
example : tests check_2faecfb8e650_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十八条（节选）　托儿所、幼儿园应当按本条例及国家卫生和计划生育行政部门与国家教委颁发的《托儿所幼儿园卫生保健工作管理办法》和《托儿所幼儿园卫生保健制度》的规定，做好卫生保健工作。
主语或事项与履行记录
-/
def check_2faecfb8e650_28 : Rule :=
  ⟨"托儿所、幼儿园", .subject, "应当按本条例及国家卫生和计划生育行政部门与国家教委颁发的《托儿所幼儿园卫生保健工作管理办法》和《托儿所幼儿园卫生保健制度》的规定，做好卫生保健工作"⟩
theorem rule_2faecfb8e650_28 (e : Evidence) :
    review check_2faecfb8e650_28 e = .supports ↔ e.scope check_2faecfb8e650_28.lead = .yes ∧
      e.subject check_2faecfb8e650_28.lead = .yes ∧ frameMatches check_2faecfb8e650_28 e = .yes ∧ e.excepted = .no ∧
      found check_2faecfb8e650_28 e true = true ∧ found check_2faecfb8e650_28 e false = false :=
  support_iff check_2faecfb8e650_28 e
example : tests check_2faecfb8e650_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十条（节选）　民办学校的招生简章或者广告应当报审批机关备案。
主语或事项与履行记录
-/
def check_22f965fc617c_20 : Rule :=
  ⟨"民办学校的招生简章或者广告", .subject, "应当报审批机关备案"⟩
theorem rule_22f965fc617c_20 (e : Evidence) :
    review check_22f965fc617c_20 e = .supports ↔ e.scope check_22f965fc617c_20.lead = .yes ∧
      e.subject check_22f965fc617c_20.lead = .yes ∧ frameMatches check_22f965fc617c_20 e = .yes ∧ e.excepted = .no ∧
      found check_22f965fc617c_20 e true = true ∧ found check_22f965fc617c_20 e false = false :=
  support_iff check_22f965fc617c_20 e
example : tests check_22f965fc617c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七条（节选）　民营经济组织及其经营者从事生产经营活动，应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督。
主语或事项与履行记录
-/
def check_ed5cd00fb3b2_7 : Rule :=
  ⟨"民营经济组织及其经营者从事生产经营活动，", .subject, "应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督"⟩
theorem rule_ed5cd00fb3b2_7 (e : Evidence) :
    review check_ed5cd00fb3b2_7 e = .supports ↔ e.scope check_ed5cd00fb3b2_7.lead = .yes ∧
      e.subject check_ed5cd00fb3b2_7.lead = .yes ∧ frameMatches check_ed5cd00fb3b2_7 e = .yes ∧ e.excepted = .no ∧
      found check_ed5cd00fb3b2_7 e true = true ∧ found check_ed5cd00fb3b2_7 e false = false :=
  support_iff check_ed5cd00fb3b2_7 e
example : tests check_ed5cd00fb3b2_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第十二条（节选）　依照国家有关气候可行性论证管理的规定，与气候条件密切相关的规划和建设项目应当进行气候可行性论证。
主语或事项与履行记录
-/
def check_3fdf289c8f88_12 : Rule :=
  ⟨"依照国家有关气候可行性论证管理的规定，与气候条件密切相关的规划和建设项目", .subject, "应当进行气候可行性论证"⟩
theorem rule_3fdf289c8f88_12 (e : Evidence) :
    review check_3fdf289c8f88_12 e = .supports ↔ e.scope check_3fdf289c8f88_12.lead = .yes ∧
      e.subject check_3fdf289c8f88_12.lead = .yes ∧ frameMatches check_3fdf289c8f88_12 e = .yes ∧ e.excepted = .no ∧
      found check_3fdf289c8f88_12 e true = true ∧ found check_3fdf289c8f88_12 e false = false :=
  support_iff check_3fdf289c8f88_12 e
example : tests check_3fdf289c8f88_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第九条（节选）　省水上搜救指挥中心应当与相关部门或者单位协调建立省内救助联动机制。
主语或事项与履行记录
-/
def check_918676760e8d_9 : Rule :=
  ⟨"省水上搜救指挥中心", .subject, "应当与相关部门或者单位协调建立省内救助联动机制"⟩
theorem rule_918676760e8d_9 (e : Evidence) :
    review check_918676760e8d_9 e = .supports ↔ e.scope check_918676760e8d_9.lead = .yes ∧
      e.subject check_918676760e8d_9.lead = .yes ∧ frameMatches check_918676760e8d_9 e = .yes ∧ e.excepted = .no ∧
      found check_918676760e8d_9 e true = true ∧ found check_918676760e8d_9 e false = false :=
  support_iff check_918676760e8d_9 e
example : tests check_918676760e8d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十八条（节选）　位于行政区域边界河道上水利工程运用，必须兼顾上、下游、左右岸的权益，局部服从整体，团结互让，按照统一的水利规划及有关协议执行。
主语或事项与履行记录
-/
def check_8db6c6f9919e_28 : Rule :=
  ⟨"位于行政区域边界河道上水利工程运用，", .subject, "必须兼顾上、下游、左右岸的权益，局部服从整体，团结互让，按照统一的水利规划及有关协议执行"⟩
theorem rule_8db6c6f9919e_28 (e : Evidence) :
    review check_8db6c6f9919e_28 e = .supports ↔ e.scope check_8db6c6f9919e_28.lead = .yes ∧
      e.subject check_8db6c6f9919e_28.lead = .yes ∧ frameMatches check_8db6c6f9919e_28 e = .yes ∧ e.excepted = .no ∧
      found check_8db6c6f9919e_28 e true = true ∧ found check_8db6c6f9919e_28 e false = false :=
  support_iff check_8db6c6f9919e_28 e
example : tests check_8db6c6f9919e_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十九条（节选）　对外汉语教学应当教授普通话和规范汉字。
主语或事项与履行记录
-/
def check_eb04d6a5d824_19 : Rule :=
  ⟨"对外汉语教学", .subject, "应当教授普通话和规范汉字"⟩
theorem rule_eb04d6a5d824_19 (e : Evidence) :
    review check_eb04d6a5d824_19 e = .supports ↔ e.scope check_eb04d6a5d824_19.lead = .yes ∧
      e.subject check_eb04d6a5d824_19.lead = .yes ∧ frameMatches check_eb04d6a5d824_19 e = .yes ∧ e.excepted = .no ∧
      found check_eb04d6a5d824_19 e true = true ∧ found check_eb04d6a5d824_19 e false = false :=
  support_iff check_eb04d6a5d824_19 e
example : tests check_eb04d6a5d824_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三条（节选）　河道的保护、治理和利用应当统筹规划，尊重自然规律，服从防洪的总体安排。
主语或事项与履行记录
-/
def check_e30c4a30459d_3 : Rule :=
  ⟨"河道的保护、治理和利用", .subject, "应当统筹规划，尊重自然规律，服从防洪的总体安排"⟩
theorem rule_e30c4a30459d_3 (e : Evidence) :
    review check_e30c4a30459d_3 e = .supports ↔ e.scope check_e30c4a30459d_3.lead = .yes ∧
      e.subject check_e30c4a30459d_3.lead = .yes ∧ frameMatches check_e30c4a30459d_3 e = .yes ∧ e.excepted = .no ∧
      found check_e30c4a30459d_3 e true = true ∧ found check_e30c4a30459d_3 e false = false :=
  support_iff check_e30c4a30459d_3 e
example : tests check_e30c4a30459d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十四条（节选）　河道利用应当兼顾河湖不同区域的功能定位和保护目标，有利于保障河道防洪能力、保持河势稳定和水上交通畅通，维护河湖良好生态环境，发挥河湖防洪、供水、航运、生态等综合效益。
主语或事项与履行记录
-/
def check_e30c4a30459d_24 : Rule :=
  ⟨"河道利用", .subject, "应当兼顾河湖不同区域的功能定位和保护目标，有利于保障河道防洪能力、保持河势稳定和水上交通畅通，维护河湖良好生态环境，发挥河湖防洪、供水、航运、生态等综合效益"⟩
theorem rule_e30c4a30459d_24 (e : Evidence) :
    review check_e30c4a30459d_24 e = .supports ↔ e.scope check_e30c4a30459d_24.lead = .yes ∧
      e.subject check_e30c4a30459d_24.lead = .yes ∧ frameMatches check_e30c4a30459d_24 e = .yes ∧ e.excepted = .no ∧
      found check_e30c4a30459d_24 e true = true ∧ found check_e30c4a30459d_24 e false = false :=
  support_iff check_e30c4a30459d_24 e
example : tests check_e30c4a30459d_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第九条（节选）　从外地购进的清真食品或者原料应当持有产地清真食品标识或者其他有效证明。
主语或事项与履行记录
-/
def check_08b29f66ad82_9 : Rule :=
  ⟨"从外地购进的清真食品或者原料", .subject, "应当持有产地清真食品标识或者其他有效证明"⟩
theorem rule_08b29f66ad82_9 (e : Evidence) :
    review check_08b29f66ad82_9 e = .supports ↔ e.scope check_08b29f66ad82_9.lead = .yes ∧
      e.subject check_08b29f66ad82_9.lead = .yes ∧ frameMatches check_08b29f66ad82_9 e = .yes ∧ e.excepted = .no ∧
      found check_08b29f66ad82_9 e true = true ∧ found check_08b29f66ad82_9 e false = false :=
  support_iff check_08b29f66ad82_9 e
example : tests check_08b29f66ad82_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第七条（节选）　从事油气勘探开发的单位应当在油气田勘探开发建设项目可行性研究阶段编制环境影响报告书（表），报有审批权限的环保部门审批，并抄报所在地环保部门。
主语或事项与履行记录
-/
def check_e1b3c5ba3ab0_7 : Rule :=
  ⟨"从事油气勘探开发的单位", .subject, "应当在油气田勘探开发建设项目可行性研究阶段编制环境影响报告书（表），报有审批权限的环保部门审批，并抄报所在地环保部门"⟩
theorem rule_e1b3c5ba3ab0_7 (e : Evidence) :
    review check_e1b3c5ba3ab0_7 e = .supports ↔ e.scope check_e1b3c5ba3ab0_7.lead = .yes ∧
      e.subject check_e1b3c5ba3ab0_7.lead = .yes ∧ frameMatches check_e1b3c5ba3ab0_7 e = .yes ∧ e.excepted = .no ∧
      found check_e1b3c5ba3ab0_7 e true = true ∧ found check_e1b3c5ba3ab0_7 e false = false :=
  support_iff check_e1b3c5ba3ab0_7 e
example : tests check_e1b3c5ba3ab0_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十九条（节选）　开采矿产资源，应当按照地质矿产主管部门核准的矿山设计方案或者开采方案，采用科学合理的开采顺序、采矿方法和选矿工艺进行施工。
主语或事项与履行记录
-/
def check_0ec45ceee83f_39 : Rule :=
  ⟨"开采矿产资源，", .subject, "应当按照地质矿产主管部门核准的矿山设计方案或者开采方案，采用科学合理的开采顺序、采矿方法和选矿工艺进行施工"⟩
theorem rule_0ec45ceee83f_39 (e : Evidence) :
    review check_0ec45ceee83f_39 e = .supports ↔ e.scope check_0ec45ceee83f_39.lead = .yes ∧
      e.subject check_0ec45ceee83f_39.lead = .yes ∧ frameMatches check_0ec45ceee83f_39 e = .yes ∧ e.excepted = .no ∧
      found check_0ec45ceee83f_39 e true = true ∧ found check_0ec45ceee83f_39 e false = false :=
  support_iff check_0ec45ceee83f_39 e
example : tests check_0ec45ceee83f_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十八条（节选）　商事调解组织调解员应当具有大专以上学历，熟悉商事交易规则、商事交易习惯，具备相关法律知识和三年以上工作经历。
主语或事项与履行记录
-/
def check_018ffe94b876_38 : Rule :=
  ⟨"商事调解组织调解员", .subject, "应当具有大专以上学历，熟悉商事交易规则、商事交易习惯，具备相关法律知识和三年以上工作经历"⟩
theorem rule_018ffe94b876_38 (e : Evidence) :
    review check_018ffe94b876_38 e = .supports ↔ e.scope check_018ffe94b876_38.lead = .yes ∧
      e.subject check_018ffe94b876_38.lead = .yes ∧ frameMatches check_018ffe94b876_38 e = .yes ∧ e.excepted = .no ∧
      found check_018ffe94b876_38 e true = true ∧ found check_018ffe94b876_38 e false = false :=
  support_iff check_018ffe94b876_38 e
example : tests check_018ffe94b876_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三十条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当结合边境地区特色文化旅游资源，丰富旅游线路，加强旅游品牌建设和旅游产品推介，打造界江旅游、冰雪旅游、自驾旅游、康养旅游等旅游产品，促进有条件的边境地区依法开展跨境合作区域旅游，在旅游市场监管、旅游安全保障等方面与邻国加强合作。
主语或事项与履行记录
-/
def check_745591c921d2_30 : Rule :=
  ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", .subject, "应当结合边境地区特色文化旅游资源，丰富旅游线路，加强旅游品牌建设和旅游产品推介，打造界江旅游、冰雪旅游、自驾旅游、康养旅游等旅游产品，促进有条件的边境地区依法开展跨境合作区域旅游，在旅游市场监管、旅游安全保障等方面与邻国加强合作"⟩
theorem rule_745591c921d2_30 (e : Evidence) :
    review check_745591c921d2_30 e = .supports ↔ e.scope check_745591c921d2_30.lead = .yes ∧
      e.subject check_745591c921d2_30.lead = .yes ∧ frameMatches check_745591c921d2_30 e = .yes ∧ e.excepted = .no ∧
      found check_745591c921d2_30 e true = true ∧ found check_745591c921d2_30 e false = false :=
  support_iff check_745591c921d2_30 e
set_option maxRecDepth 4096 in
example : tests check_745591c921d2_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十条（节选）　车辆和行人应当各行其道。
主语或事项与履行记录
-/
def check_d3f68cd1e21b_70 : Rule :=
  ⟨"车辆和行人", .subject, "应当各行其道"⟩
theorem rule_d3f68cd1e21b_70 (e : Evidence) :
    review check_d3f68cd1e21b_70 e = .supports ↔ e.scope check_d3f68cd1e21b_70.lead = .yes ∧
      e.subject check_d3f68cd1e21b_70.lead = .yes ∧ frameMatches check_d3f68cd1e21b_70 e = .yes ∧ e.excepted = .no ∧
      found check_d3f68cd1e21b_70 e true = true ∧ found check_d3f68cd1e21b_70 e false = false :=
  support_iff check_d3f68cd1e21b_70 e
example : tests check_d3f68cd1e21b_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十一条（节选）　新建、扩建居民小区和大型公共活动场所，应当同时依据道路运输发展规划建设公共汽（电）车首末站或者停靠站点。
主语或事项与履行记录
-/
def check_12453068b92d_11 : Rule :=
  ⟨"新建、扩建居民小区和大型公共活动场所，", .subject, "应当同时依据道路运输发展规划建设公共汽（电）车首末站或者停靠站点"⟩
theorem rule_12453068b92d_11 (e : Evidence) :
    review check_12453068b92d_11 e = .supports ↔ e.scope check_12453068b92d_11.lead = .yes ∧
      e.subject check_12453068b92d_11.lead = .yes ∧ frameMatches check_12453068b92d_11 e = .yes ∧ e.excepted = .no ∧
      found check_12453068b92d_11 e true = true ∧ found check_12453068b92d_11 e false = false :=
  support_iff check_12453068b92d_11 e
example : tests check_12453068b92d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十三条（节选）　编制防沙治沙规划，应当根据沙化土地状况及其所发挥的生态、经济和社会功能，因地制宜，因害设防，突出重点，规模推进，并对沙化土地实行分类保护、综合治理和合理利用。
主语或事项与履行记录
-/
def check_f772b2d3d01d_13 : Rule :=
  ⟨"编制防沙治沙规划，", .subject, "应当根据沙化土地状况及其所发挥的生态、经济和社会功能，因地制宜，因害设防，突出重点，规模推进，并对沙化土地实行分类保护、综合治理和合理利用"⟩
theorem rule_f772b2d3d01d_13 (e : Evidence) :
    review check_f772b2d3d01d_13 e = .supports ↔ e.scope check_f772b2d3d01d_13.lead = .yes ∧
      e.subject check_f772b2d3d01d_13.lead = .yes ∧ frameMatches check_f772b2d3d01d_13 e = .yes ∧ e.excepted = .no ∧
      found check_f772b2d3d01d_13 e true = true ∧ found check_f772b2d3d01d_13 e false = false :=
  support_iff check_f772b2d3d01d_13 e
example : tests check_f772b2d3d01d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十五条（节选）　履行集体合同过程中出现的问题，应当协商解决。
主语或事项与履行记录
-/
def check_13379cd1c1cf_35 : Rule :=
  ⟨"履行集体合同过程中出现的问题，", .subject, "应当协商解决"⟩
theorem rule_13379cd1c1cf_35 (e : Evidence) :
    review check_13379cd1c1cf_35 e = .supports ↔ e.scope check_13379cd1c1cf_35.lead = .yes ∧
      e.subject check_13379cd1c1cf_35.lead = .yes ∧ frameMatches check_13379cd1c1cf_35 e = .yes ∧ e.excepted = .no ∧
      found check_13379cd1c1cf_35 e true = true ∧ found check_13379cd1c1cf_35 e false = false :=
  support_iff check_13379cd1c1cf_35 e
example : tests check_13379cd1c1cf_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十三条（节选）　用人单位的职工代表大会或者职工大会每年应当听取和审议集体合同的履行情况。
主语或事项与履行记录
-/
def check_13379cd1c1cf_43 : Rule :=
  ⟨"用人单位的职工代表大会或者职工大会每年", .subject, "应当听取和审议集体合同的履行情况"⟩
theorem rule_13379cd1c1cf_43 (e : Evidence) :
    review check_13379cd1c1cf_43 e = .supports ↔ e.scope check_13379cd1c1cf_43.lead = .yes ∧
      e.subject check_13379cd1c1cf_43.lead = .yes ∧ frameMatches check_13379cd1c1cf_43 e = .yes ∧ e.excepted = .no ∧
      found check_13379cd1c1cf_43 e true = true ∧ found check_13379cd1c1cf_43 e false = false :=
  support_iff check_13379cd1c1cf_43 e
example : tests check_13379cd1c1cf_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十六条（节选）　限速值低于120公里的，在保证高速公路通行安全的前提下，应当经过科学论证，合理确定。
前件与履行记录
-/
def check_41a05fc83c29_36 : Rule :=
  ⟨"限速值低于120公里的，在保证高速公路通行安全的前提下，", .condition, "应当经过科学论证，合理确定"⟩
theorem rule_41a05fc83c29_36 (e : Evidence) :
    review check_41a05fc83c29_36 e = .supports ↔ e.scope check_41a05fc83c29_36.lead = .yes ∧
      e.subject check_41a05fc83c29_36.lead = .yes ∧ frameMatches check_41a05fc83c29_36 e = .yes ∧ e.excepted = .no ∧
      found check_41a05fc83c29_36 e true = true ∧ found check_41a05fc83c29_36 e false = false :=
  support_iff check_41a05fc83c29_36 e
example : tests check_41a05fc83c29_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
