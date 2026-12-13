import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心服务大局，从实际出发，正确有效地行使法定职权。
主语或事项与履行记录
-/
def check_a7862a613140_3 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心服务大局，从实际出发，正确有效地行使法定职权"⟩
theorem rule_a7862a613140_3 (e : Evidence) :
    review check_a7862a613140_3 e = .supports ↔ e.scope check_a7862a613140_3.lead = .yes ∧
      e.subject check_a7862a613140_3.lead = .yes ∧ frameMatches check_a7862a613140_3 e = .yes ∧ e.excepted = .no ∧
      found check_a7862a613140_3 e true = true ∧ found check_a7862a613140_3 e false = false :=
  support_iff check_a7862a613140_3 e
example : tests check_a7862a613140_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十三条（节选）　职工董事、职工监事的变更、罢免，应当通过职工代表大会、职工大会等形式依照法定程序进行。
主语或事项与履行记录
-/
def check_441b8cf717e2_53 : Rule :=
  ⟨"职工董事、职工监事的变更、罢免，", .subject, "应当通过职工代表大会、职工大会等形式依照法定程序进行"⟩
theorem rule_441b8cf717e2_53 (e : Evidence) :
    review check_441b8cf717e2_53 e = .supports ↔ e.scope check_441b8cf717e2_53.lead = .yes ∧
      e.subject check_441b8cf717e2_53.lead = .yes ∧ frameMatches check_441b8cf717e2_53 e = .yes ∧ e.excepted = .no ∧
      found check_441b8cf717e2_53 e true = true ∧ found check_441b8cf717e2_53 e false = false :=
  support_iff check_441b8cf717e2_53 e
example : tests check_441b8cf717e2_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十四条（节选）　公司董事会、监事会应当为职工董事、职工监事开展工作提供必要的条件。
主语或事项与履行记录
-/
def check_441b8cf717e2_54 : Rule :=
  ⟨"公司董事会、监事会", .subject, "应当为职工董事、职工监事开展工作提供必要的条件"⟩
theorem rule_441b8cf717e2_54 (e : Evidence) :
    review check_441b8cf717e2_54 e = .supports ↔ e.scope check_441b8cf717e2_54.lead = .yes ∧
      e.subject check_441b8cf717e2_54.lead = .yes ∧ frameMatches check_441b8cf717e2_54 e = .yes ∧ e.excepted = .no ∧
      found check_441b8cf717e2_54 e true = true ∧ found check_441b8cf717e2_54 e false = false :=
  support_iff check_441b8cf717e2_54 e
example : tests check_441b8cf717e2_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造健康有序的营商环境。
主语或事项与履行记录
-/
def check_3f81740941e3_5 : Rule :=
  ⟨"市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造健康有序的营商环境"⟩
theorem rule_3f81740941e3_5 (e : Evidence) :
    review check_3f81740941e3_5 e = .supports ↔ e.scope check_3f81740941e3_5.lead = .yes ∧
      e.subject check_3f81740941e3_5.lead = .yes ∧ frameMatches check_3f81740941e3_5 e = .yes ∧ e.excepted = .no ∧
      found check_3f81740941e3_5 e true = true ∧ found check_3f81740941e3_5 e false = false :=
  support_iff check_3f81740941e3_5 e
example : tests check_3f81740941e3_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第六条（节选）　乡镇企业行政管理部门对经登记备案确定的乡镇企业,应当在资金融通、管理咨询、技术支持、市场开拓、人才培训、信息等方面提供服务。
主语或事项与履行记录
-/
def check_e36ff1fd41be_6 : Rule :=
  ⟨"乡镇企业行政管理部门对经登记备案确定的乡镇企业,", .subject, "应当在资金融通、管理咨询、技术支持、市场开拓、人才培训、信息等方面提供服务"⟩
theorem rule_e36ff1fd41be_6 (e : Evidence) :
    review check_e36ff1fd41be_6 e = .supports ↔ e.scope check_e36ff1fd41be_6.lead = .yes ∧
      e.subject check_e36ff1fd41be_6.lead = .yes ∧ frameMatches check_e36ff1fd41be_6 e = .yes ∧ e.excepted = .no ∧
      found check_e36ff1fd41be_6 e true = true ∧ found check_e36ff1fd41be_6 e false = false :=
  support_iff check_e36ff1fd41be_6 e
example : tests check_e36ff1fd41be_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十一条（节选）　新建或者改造城镇公共设施、居民区和住宅，应当考虑老年人的特殊需要，建设适合老年人生活和活动的配套设施。
主语或事项与履行记录
-/
def check_a7c6648bb08a_21 : Rule :=
  ⟨"新建或者改造城镇公共设施、居民区和住宅，", .subject, "应当考虑老年人的特殊需要，建设适合老年人生活和活动的配套设施"⟩
theorem rule_a7c6648bb08a_21 (e : Evidence) :
    review check_a7c6648bb08a_21 e = .supports ↔ e.scope check_a7c6648bb08a_21.lead = .yes ∧
      e.subject check_a7c6648bb08a_21.lead = .yes ∧ frameMatches check_a7c6648bb08a_21 e = .yes ∧ e.excepted = .no ∧
      found check_a7c6648bb08a_21 e true = true ∧ found check_a7c6648bb08a_21 e false = false :=
  support_iff check_a7c6648bb08a_21 e
example : tests check_a7c6648bb08a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十条（节选）　农村公路养护应当做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路正常使用。
主语或事项与履行记录
-/
def check_52e8080f99df_20 : Rule :=
  ⟨"农村公路养护", .subject, "应当做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路正常使用"⟩
theorem rule_52e8080f99df_20 (e : Evidence) :
    review check_52e8080f99df_20 e = .supports ↔ e.scope check_52e8080f99df_20.lead = .yes ∧
      e.subject check_52e8080f99df_20.lead = .yes ∧ frameMatches check_52e8080f99df_20 e = .yes ∧ e.excepted = .no ∧
      found check_52e8080f99df_20 e true = true ∧ found check_52e8080f99df_20 e false = false :=
  support_iff check_52e8080f99df_20 e
example : tests check_52e8080f99df_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第九条（节选）　开展农村成人教育应当调动各方面的积极因素，因地制宜，实行多形式、多渠道、多规格办学。
主语或事项与履行记录
-/
def check_90ac9de26bfd_9 : Rule :=
  ⟨"开展农村成人教育", .subject, "应当调动各方面的积极因素，因地制宜，实行多形式、多渠道、多规格办学"⟩
theorem rule_90ac9de26bfd_9 (e : Evidence) :
    review check_90ac9de26bfd_9 e = .supports ↔ e.scope check_90ac9de26bfd_9.lead = .yes ∧
      e.subject check_90ac9de26bfd_9.lead = .yes ∧ frameMatches check_90ac9de26bfd_9 e = .yes ∧ e.excepted = .no ∧
      found check_90ac9de26bfd_9 e true = true ∧ found check_90ac9de26bfd_9 e false = false :=
  support_iff check_90ac9de26bfd_9 e
example : tests check_90ac9de26bfd_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十五条（节选）　地名有偿冠名费，应当上缴同级财政，用于城市基础设施建设和地名管理相关的业务支出，接受审计部门的监督。
主语或事项与履行记录
-/
def check_d29f06259dff_25 : Rule :=
  ⟨"地名有偿冠名费，", .subject, "应当上缴同级财政，用于城市基础设施建设和地名管理相关的业务支出，接受审计部门的监督"⟩
theorem rule_d29f06259dff_25 (e : Evidence) :
    review check_d29f06259dff_25 e = .supports ↔ e.scope check_d29f06259dff_25.lead = .yes ∧
      e.subject check_d29f06259dff_25.lead = .yes ∧ frameMatches check_d29f06259dff_25 e = .yes ∧ e.excepted = .no ∧
      found check_d29f06259dff_25 e true = true ∧ found check_d29f06259dff_25 e false = false :=
  support_iff check_d29f06259dff_25 e
example : tests check_d29f06259dff_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十一条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会提出的地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_c6e29f0666d5_61 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会提出的地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_c6e29f0666d5_61 (e : Evidence) :
    review check_c6e29f0666d5_61 e = .supports ↔ e.scope check_c6e29f0666d5_61.lead = .yes ∧
      e.subject check_c6e29f0666d5_61.lead = .yes ∧ frameMatches check_c6e29f0666d5_61 e = .yes ∧ e.excepted = .no ∧
      found check_c6e29f0666d5_61 e true = true ∧ found check_c6e29f0666d5_61 e false = false :=
  support_iff check_c6e29f0666d5_61 e
example : tests check_c6e29f0666d5_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十二条（节选）　济南市中心城区范围的规划编制管理，应当突出以千佛山、大明湖、泉群、古城、小清河和黄河为主体的城市独特风貌，明确规划管理范围内建设工程体量的控制要求，保持山体、湖泊和其他风景名胜周边的视线通透，充分预留公共开敞空间。
主语或事项与履行记录
-/
def check_e171b07aa5df_72 : Rule :=
  ⟨"济南市中心城区范围的规划编制管理，", .subject, "应当突出以千佛山、大明湖、泉群、古城、小清河和黄河为主体的城市独特风貌，明确规划管理范围内建设工程体量的控制要求，保持山体、湖泊和其他风景名胜周边的视线通透，充分预留公共开敞空间"⟩
theorem rule_e171b07aa5df_72 (e : Evidence) :
    review check_e171b07aa5df_72 e = .supports ↔ e.scope check_e171b07aa5df_72.lead = .yes ∧
      e.subject check_e171b07aa5df_72.lead = .yes ∧ frameMatches check_e171b07aa5df_72 e = .yes ∧ e.excepted = .no ∧
      found check_e171b07aa5df_72 e true = true ∧ found check_e171b07aa5df_72 e false = false :=
  support_iff check_e171b07aa5df_72 e
example : tests check_e171b07aa5df_72 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十二条（节选）　居住区内书报箱、牛奶箱、报栏、座椅（具）、电线杆、变电箱等公共设施应当合理布局、整洁完好。
主语或事项与履行记录
-/
def check_62465ef20e47_42 : Rule :=
  ⟨"居住区内书报箱、牛奶箱、报栏、座椅（具）、电线杆、变电箱等公共设施", .subject, "应当合理布局、整洁完好"⟩
theorem rule_62465ef20e47_42 (e : Evidence) :
    review check_62465ef20e47_42 e = .supports ↔ e.scope check_62465ef20e47_42.lead = .yes ∧
      e.subject check_62465ef20e47_42.lead = .yes ∧ frameMatches check_62465ef20e47_42 e = .yes ∧ e.excepted = .no ∧
      found check_62465ef20e47_42 e true = true ∧ found check_62465ef20e47_42 e false = false :=
  support_iff check_62465ef20e47_42 e
example : tests check_62465ef20e47_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十四条（节选）　居住区内的各种导向牌、标志牌和示意地图应当完好、整洁、美观。
主语或事项与履行记录
-/
def check_62465ef20e47_44 : Rule :=
  ⟨"居住区内的各种导向牌、标志牌和示意地图", .subject, "应当完好、整洁、美观"⟩
theorem rule_62465ef20e47_44 (e : Evidence) :
    review check_62465ef20e47_44 e = .supports ↔ e.scope check_62465ef20e47_44.lead = .yes ∧
      e.subject check_62465ef20e47_44.lead = .yes ∧ frameMatches check_62465ef20e47_44 e = .yes ∧ e.excepted = .no ∧
      found check_62465ef20e47_44 e true = true ∧ found check_62465ef20e47_44 e false = false :=
  support_iff check_62465ef20e47_44 e
example : tests check_62465ef20e47_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十八条（节选）　泉池、湖泊、湿地、河道（渠）等城市水域的水面、岸坡应当保持清洁，及时清除水生植物、垃圾、油污等废弃物。
主语或事项与履行记录
-/
def check_62465ef20e47_48 : Rule :=
  ⟨"泉池、湖泊、湿地、河道（渠）等城市水域的水面、岸坡", .subject, "应当保持清洁，及时清除水生植物、垃圾、油污等废弃物"⟩
theorem rule_62465ef20e47_48 (e : Evidence) :
    review check_62465ef20e47_48 e = .supports ↔ e.scope check_62465ef20e47_48.lead = .yes ∧
      e.subject check_62465ef20e47_48.lead = .yes ∧ frameMatches check_62465ef20e47_48 e = .yes ∧ e.excepted = .no ∧
      found check_62465ef20e47_48 e true = true ∧ found check_62465ef20e47_48 e false = false :=
  support_iff check_62465ef20e47_48 e
example : tests check_62465ef20e47_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十七条（节选）　热用户更名、增加或减少用热面积，应当到供热单位办理变更手续。
主语或事项与履行记录
-/
def check_85792f03d51e_27 : Rule :=
  ⟨"热用户更名、增加或减少用热面积，", .subject, "应当到供热单位办理变更手续"⟩
theorem rule_85792f03d51e_27 (e : Evidence) :
    review check_85792f03d51e_27 e = .supports ↔ e.scope check_85792f03d51e_27.lead = .yes ∧
      e.subject check_85792f03d51e_27.lead = .yes ∧ frameMatches check_85792f03d51e_27 e = .yes ∧ e.excepted = .no ∧
      found check_85792f03d51e_27 e true = true ∧ found check_85792f03d51e_27 e false = false :=
  support_iff check_85792f03d51e_27 e
example : tests check_85792f03d51e_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第九条（节选）　村民委员会、居民委员会成员中，应当至少有一名女性成员。
主语或事项与履行记录
-/
def check_579dbfe4c4c3_9 : Rule :=
  ⟨"村民委员会、居民委员会成员中，", .subject, "应当至少有一名女性成员"⟩
theorem rule_579dbfe4c4c3_9 (e : Evidence) :
    review check_579dbfe4c4c3_9 e = .supports ↔ e.scope check_579dbfe4c4c3_9.lead = .yes ∧
      e.subject check_579dbfe4c4c3_9.lead = .yes ∧ frameMatches check_579dbfe4c4c3_9 e = .yes ∧ e.excepted = .no ∧
      found check_579dbfe4c4c3_9 e true = true ∧ found check_579dbfe4c4c3_9 e false = false :=
  support_iff check_579dbfe4c4c3_9 e
example : tests check_579dbfe4c4c3_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十五条（节选）　企业单方面解除职工劳动合同时，应当事先将理由通知工会。
办理场合与履行记录
-/
def check_8565113714bb_25 : Rule :=
  ⟨"企业单方面解除职工劳动合同时，", .event, "应当事先将理由通知工会"⟩
theorem rule_8565113714bb_25 (e : Evidence) :
    review check_8565113714bb_25 e = .supports ↔ e.scope check_8565113714bb_25.lead = .yes ∧
      e.subject check_8565113714bb_25.lead = .yes ∧ frameMatches check_8565113714bb_25 e = .yes ∧ e.excepted = .no ∧
      found check_8565113714bb_25 e true = true ∧ found check_8565113714bb_25 e false = false :=
  support_iff check_8565113714bb_25 e
example : tests check_8565113714bb_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十七条（节选）　新建、改建、扩建市政设施，应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路、桥梁等建设雨水收集利用设施，削减雨水径流，提高城市内涝防治和雨水利用的能力。
主语或事项与履行记录
-/
def check_1d68ba7b3e30_17 : Rule :=
  ⟨"新建、改建、扩建市政设施，", .subject, "应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路、桥梁等建设雨水收集利用设施，削减雨水径流，提高城市内涝防治和雨水利用的能力"⟩
theorem rule_1d68ba7b3e30_17 (e : Evidence) :
    review check_1d68ba7b3e30_17 e = .supports ↔ e.scope check_1d68ba7b3e30_17.lead = .yes ∧
      e.subject check_1d68ba7b3e30_17.lead = .yes ∧ frameMatches check_1d68ba7b3e30_17 e = .yes ∧ e.excepted = .no ∧
      found check_1d68ba7b3e30_17 e true = true ∧ found check_1d68ba7b3e30_17 e false = false :=
  support_iff check_1d68ba7b3e30_17 e
example : tests check_1d68ba7b3e30_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第九条（节选）　共有房屋的登记，应当由共有人共同提出申请。
主语或事项与履行记录
-/
def check_94a182d77e32_9 : Rule :=
  ⟨"共有房屋的登记，", .subject, "应当由共有人共同提出申请"⟩
theorem rule_94a182d77e32_9 (e : Evidence) :
    review check_94a182d77e32_9 e = .supports ↔ e.scope check_94a182d77e32_9.lead = .yes ∧
      e.subject check_94a182d77e32_9.lead = .yes ∧ frameMatches check_94a182d77e32_9 e = .yes ∧ e.excepted = .no ∧
      found check_94a182d77e32_9 e true = true ∧ found check_94a182d77e32_9 e false = false :=
  support_iff check_94a182d77e32_9 e
example : tests check_94a182d77e32_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十五条（节选）　市、县（市、区）人民政府对教育督导机构提出涉及本级人民政府有关部门、下级人民政府需要整改的事项，应当责成有关部门、下级人民政府限期改正。
主语或事项与履行记录
-/
def check_193bb6ef1ee3_15 : Rule :=
  ⟨"市、县（市、区）人民政府对教育督导机构提出涉及本级人民政府有关部门、下级人民政府需要整改的事项，", .subject, "应当责成有关部门、下级人民政府限期改正"⟩
theorem rule_193bb6ef1ee3_15 (e : Evidence) :
    review check_193bb6ef1ee3_15 e = .supports ↔ e.scope check_193bb6ef1ee3_15.lead = .yes ∧
      e.subject check_193bb6ef1ee3_15.lead = .yes ∧ frameMatches check_193bb6ef1ee3_15 e = .yes ∧ e.excepted = .no ∧
      found check_193bb6ef1ee3_15 e true = true ∧ found check_193bb6ef1ee3_15 e false = false :=
  support_iff check_193bb6ef1ee3_15 e
example : tests check_193bb6ef1ee3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第六条（节选）　国家机关及其工作人员、人大代表、政协委员、教育工作者、公众人物等，应当在文明行为促进工作中发挥带头示范作用。
主语或事项与履行记录
-/
def check_4a785150e67e_6 : Rule :=
  ⟨"国家机关及其工作人员、人大代表、政协委员、教育工作者、公众人物等，", .subject, "应当在文明行为促进工作中发挥带头示范作用"⟩
theorem rule_4a785150e67e_6 (e : Evidence) :
    review check_4a785150e67e_6 e = .supports ↔ e.scope check_4a785150e67e_6.lead = .yes ∧
      e.subject check_4a785150e67e_6.lead = .yes ∧ frameMatches check_4a785150e67e_6 e = .yes ∧ e.excepted = .no ∧
      found check_4a785150e67e_6 e true = true ∧ found check_4a785150e67e_6 e false = false :=
  support_iff check_4a785150e67e_6 e
example : tests check_4a785150e67e_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十四条（节选）　原始凭证应当真实、合法。
主语或事项与履行记录
-/
def check_d3bbc6e4d1fc_14 : Rule :=
  ⟨"原始凭证", .subject, "应当真实、合法"⟩
theorem rule_d3bbc6e4d1fc_14 (e : Evidence) :
    review check_d3bbc6e4d1fc_14 e = .supports ↔ e.scope check_d3bbc6e4d1fc_14.lead = .yes ∧
      e.subject check_d3bbc6e4d1fc_14.lead = .yes ∧ frameMatches check_d3bbc6e4d1fc_14 e = .yes ∧ e.excepted = .no ∧
      found check_d3bbc6e4d1fc_14 e true = true ∧ found check_d3bbc6e4d1fc_14 e false = false :=
  support_iff check_d3bbc6e4d1fc_14 e
example : tests check_d3bbc6e4d1fc_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十三条（节选）　村民委员会对出让的固定资产或者对用于还债、入股、对外投资的固定资产，应当委托依法取得资产评估资格的机构评估。
主语或事项与履行记录
-/
def check_d3bbc6e4d1fc_23 : Rule :=
  ⟨"村民委员会对出让的固定资产或者对用于还债、入股、对外投资的固定资产，", .subject, "应当委托依法取得资产评估资格的机构评估"⟩
theorem rule_d3bbc6e4d1fc_23 (e : Evidence) :
    review check_d3bbc6e4d1fc_23 e = .supports ↔ e.scope check_d3bbc6e4d1fc_23.lead = .yes ∧
      e.subject check_d3bbc6e4d1fc_23.lead = .yes ∧ frameMatches check_d3bbc6e4d1fc_23 e = .yes ∧ e.excepted = .no ∧
      found check_d3bbc6e4d1fc_23 e true = true ∧ found check_d3bbc6e4d1fc_23 e false = false :=
  support_iff check_d3bbc6e4d1fc_23 e
example : tests check_d3bbc6e4d1fc_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十二条（节选）　储存烟草专卖品应当持有合法有效证明。
主语或事项与履行记录
-/
def check_9a2180065b06_12 : Rule :=
  ⟨"储存烟草专卖品", .subject, "应当持有合法有效证明"⟩
theorem rule_9a2180065b06_12 (e : Evidence) :
    review check_9a2180065b06_12 e = .supports ↔ e.scope check_9a2180065b06_12.lead = .yes ∧
      e.subject check_9a2180065b06_12.lead = .yes ∧ frameMatches check_9a2180065b06_12 e = .yes ∧ e.excepted = .no ∧
      found check_9a2180065b06_12 e true = true ∧ found check_9a2180065b06_12 e false = false :=
  support_iff check_9a2180065b06_12 e
example : tests check_9a2180065b06_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十条（节选）　实施绩效考核，应当依据绩效考核办法，按照科学、规范、系统的指标体系和考核程序进行。
主语或事项与履行记录
-/
def check_183554a0a20c_20 : Rule :=
  ⟨"实施绩效考核，", .subject, "应当依据绩效考核办法，按照科学、规范、系统的指标体系和考核程序进行"⟩
theorem rule_183554a0a20c_20 (e : Evidence) :
    review check_183554a0a20c_20 e = .supports ↔ e.scope check_183554a0a20c_20.lead = .yes ∧
      e.subject check_183554a0a20c_20.lead = .yes ∧ frameMatches check_183554a0a20c_20 e = .yes ∧ e.excepted = .no ∧
      found check_183554a0a20c_20 e true = true ∧ found check_183554a0a20c_20 e false = false :=
  support_iff check_183554a0a20c_20 e
example : tests check_183554a0a20c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第六条（节选）　用人单位对有技术要求的岗位，应当使用具有相应职业资格证书的劳动者。
主语或事项与履行记录
-/
def check_55e8a2cee520_6 : Rule :=
  ⟨"用人单位对有技术要求的岗位，", .subject, "应当使用具有相应职业资格证书的劳动者"⟩
theorem rule_55e8a2cee520_6 (e : Evidence) :
    review check_55e8a2cee520_6 e = .supports ↔ e.scope check_55e8a2cee520_6.lead = .yes ∧
      e.subject check_55e8a2cee520_6.lead = .yes ∧ frameMatches check_55e8a2cee520_6 e = .yes ∧ e.excepted = .no ∧
      found check_55e8a2cee520_6 e true = true ∧ found check_55e8a2cee520_6 e false = false :=
  support_iff check_55e8a2cee520_6 e
example : tests check_55e8a2cee520_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
