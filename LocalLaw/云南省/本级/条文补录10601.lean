import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十二条（节选）　州（市）人民政府管理专利工作的部门受理的专利侵权纠纷案件和假冒专利案件需要异地专利执法人员参与的，由省人民政府管理专利工作的部门负责统一指派。
明示前提的承办核对
-/
def check_8db0bf5a8a17_32 : Rule :=
  ⟨"州（市）人民政府管理专利工作的部门受理的专利侵权纠纷案件和假冒专利案件需要异地专利执法人员参与的", .ifCase, "省人民政府管理专利工作的部门负责统一指派"⟩
theorem rule_8db0bf5a8a17_32 (e : Evidence) :
    review check_8db0bf5a8a17_32 e = .recorded ↔ e.scope check_8db0bf5a8a17_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8db0bf5a8a17_32 e = .yes ∧ e.office check_8db0bf5a8a17_32.handling = .yes ∧
      e.action check_8db0bf5a8a17_32.handling = .yes :=
  recorded_iff check_8db0bf5a8a17_32 e
example : tests check_8db0bf5a8a17_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第六条（节选）　新一届的乡、民族乡、镇的人民代表大会举行第一次会议的时候，在主席团常务主席选举产生以前，由上届主席团常务主席主持，在新一届主席团成员中推选执行主席，负责召集主席团会议。
所列节点之前的承办核对
-/
def check_d5ca48b12460_6 : Rule :=
  ⟨"新一届的乡、民族乡、镇的人民代表大会举行第一次会议的时候，在主席团常务主席选举产生以前", .earlier, "上届主席团常务主席主持，在新一届主席团成员中推选执行主席，负责召集主席团会议"⟩
theorem rule_d5ca48b12460_6 (e : Evidence) :
    review check_d5ca48b12460_6 e = .recorded ↔ e.scope check_d5ca48b12460_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d5ca48b12460_6 e = .yes ∧ e.office check_d5ca48b12460_6.handling = .yes ∧
      e.action check_d5ca48b12460_6.handling = .yes :=
  recorded_iff check_d5ca48b12460_6 e
example : tests check_d5ca48b12460_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十七条（节选）　列入常务委员会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
明列事项的承办核对
-/
def check_97c3cc85b930_37 : Rule :=
  ⟨"列入常务委员会会议第一次审议的地方性法规案", .matter, "有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究"⟩
theorem rule_97c3cc85b930_37 (e : Evidence) :
    review check_97c3cc85b930_37 e = .recorded ↔ e.scope check_97c3cc85b930_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97c3cc85b930_37 e = .yes ∧ e.office check_97c3cc85b930_37.handling = .yes ∧
      e.action check_97c3cc85b930_37.handling = .yes :=
  recorded_iff check_97c3cc85b930_37 e
example : tests check_97c3cc85b930_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十一条（节选）　列入常务委员会会议审议的地方性法规案，由法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
明列事项的承办核对
-/
def check_97c3cc85b930_41 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案", .matter, "法制委员会、法制工作委员会对其政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_97c3cc85b930_41 (e : Evidence) :
    review check_97c3cc85b930_41 e = .recorded ↔ e.scope check_97c3cc85b930_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97c3cc85b930_41 e = .yes ∧ e.office check_97c3cc85b930_41.handling = .yes ∧
      e.action check_97c3cc85b930_41.handling = .yes :=
  recorded_iff check_97c3cc85b930_41 e
example : tests check_97c3cc85b930_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十九条（节选）　常务委员会批准地方性法规和自治条例、单行条例的决议草案在表决时未通过的，由常务委员会书面通知报批机关。
明示前提的承办核对
-/
def check_97c3cc85b930_59 : Rule :=
  ⟨"常务委员会批准地方性法规和自治条例、单行条例的决议草案在表决时未通过的", .ifCase, "常务委员会书面通知报批机关"⟩
theorem rule_97c3cc85b930_59 (e : Evidence) :
    review check_97c3cc85b930_59 e = .recorded ↔ e.scope check_97c3cc85b930_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97c3cc85b930_59 e = .yes ∧ e.office check_97c3cc85b930_59.handling = .yes ∧
      e.action check_97c3cc85b930_59.handling = .yes :=
  recorded_iff check_97c3cc85b930_59 e
example : tests check_97c3cc85b930_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十一条（节选）　省人民代表大会各专门委员会组成人员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_b8a7c30951b7_51 : Rule :=
  ⟨"省人民代表大会各专门委员会组成人员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_b8a7c30951b7_51 (e : Evidence) :
    review check_b8a7c30951b7_51 e = .recorded ↔ e.scope check_b8a7c30951b7_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b8a7c30951b7_51 e = .yes ∧ e.office check_b8a7c30951b7_51.handling = .yes ∧
      e.action check_b8a7c30951b7_51.handling = .yes :=
  recorded_iff check_b8a7c30951b7_51 e
example : tests check_b8a7c30951b7_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十六条（节选）　退休人员基本养老保险个人帐户储存额领取完后，由社会保险机构继续给予支付，直至死亡。
所列节点之后的承办核对
-/
def check_b22d08aeb300_16 : Rule :=
  ⟨"退休人员基本养老保险个人帐户储存额领取完后", .later, "社会保险机构继续给予支付，直至死亡"⟩
theorem rule_b22d08aeb300_16 (e : Evidence) :
    review check_b22d08aeb300_16 e = .recorded ↔ e.scope check_b22d08aeb300_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b22d08aeb300_16 e = .yes ∧ e.office check_b22d08aeb300_16.handling = .yes ∧
      e.action check_b22d08aeb300_16.handling = .yes :=
  recorded_iff check_b22d08aeb300_16 e
example : tests check_b22d08aeb300_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十二条（节选）　历史文化名镇、名村、名街保护范围内建设项目的选址意见书，由建设单位或者个人持项目批准文件和申请书向县级以上人民政府规划（建设）行政主管部门申请办理。
明列事项的承办核对
-/
def check_de6d0d43c97f_32 : Rule :=
  ⟨"历史文化名镇、名村、名街保护范围内建设项目的选址意见书", .matter, "建设单位或者个人持项目批准文件和申请书向县级以上人民政府规划（建设）行政主管部门申请办理"⟩
theorem rule_de6d0d43c97f_32 (e : Evidence) :
    review check_de6d0d43c97f_32 e = .recorded ↔ e.scope check_de6d0d43c97f_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de6d0d43c97f_32 e = .yes ∧ e.office check_de6d0d43c97f_32.handling = .yes ∧
      e.action check_de6d0d43c97f_32.handling = .yes :=
  recorded_iff check_de6d0d43c97f_32 e
example : tests check_de6d0d43c97f_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十四条（节选）　拟重点处理的代表建议、批评和意见，由代表工作机构在广泛征求意见、分析研究的基础上提出，报请本级人大常委会主任会议讨论决定。
明列事项的承办核对
-/
def check_e934690c6559_24 : Rule :=
  ⟨"拟重点处理的代表建议、批评和意见", .matter, "代表工作机构在广泛征求意见、分析研究的基础上提出，报请本级人大常委会主任会议讨论决定"⟩
theorem rule_e934690c6559_24 (e : Evidence) :
    review check_e934690c6559_24 e = .recorded ↔ e.scope check_e934690c6559_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e934690c6559_24 e = .yes ∧ e.office check_e934690c6559_24.handling = .yes ∧
      e.action check_e934690c6559_24.handling = .yes :=
  recorded_iff check_e934690c6559_24 e
example : tests check_e934690c6559_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十条（节选）　农用地转用方案经批准后，由州（市）、县（市、区）人民政府组织实施。
所列节点之后的承办核对
-/
def check_05f6355fd45e_30 : Rule :=
  ⟨"农用地转用方案经批准后", .later, "州（市）、县（市、区）人民政府组织实施"⟩
theorem rule_05f6355fd45e_30 (e : Evidence) :
    review check_05f6355fd45e_30 e = .recorded ↔ e.scope check_05f6355fd45e_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_05f6355fd45e_30 e = .yes ∧ e.office check_05f6355fd45e_30.handling = .yes ∧
      e.action check_05f6355fd45e_30.handling = .yes :=
  recorded_iff check_05f6355fd45e_30 e
example : tests check_05f6355fd45e_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十九条（节选）　代表在任期内依法被暂时停止执行代表职务或者在任期内恢复执行代表职务的，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团书面通知代表本人和代表原选区或者原选举单位。
明示前提的承办核对
-/
def check_45c62a798ac7_49 : Rule :=
  ⟨"代表在任期内依法被暂时停止执行代表职务或者在任期内恢复执行代表职务的", .ifCase, "本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团书面通知代表本人和代表原选区或者原选举单位"⟩
theorem rule_45c62a798ac7_49 (e : Evidence) :
    review check_45c62a798ac7_49 e = .recorded ↔ e.scope check_45c62a798ac7_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_45c62a798ac7_49 e = .yes ∧ e.office check_45c62a798ac7_49.handling = .yes ∧
      e.action check_45c62a798ac7_49.handling = .yes :=
  recorded_iff check_45c62a798ac7_49 e
example : tests check_45c62a798ac7_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十六条（节选）　人民政府、监察委员会、人民法院和人民检察院提出的撤职案，由其负责人在主任会议、常务委员会会议上作关于撤职案的说明。
明列事项的承办核对
-/
def check_3bc990566fe4_66 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院提出的撤职案", .matter, "其负责人在主任会议、常务委员会会议上作关于撤职案的说明"⟩
theorem rule_3bc990566fe4_66 (e : Evidence) :
    review check_3bc990566fe4_66 e = .recorded ↔ e.scope check_3bc990566fe4_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3bc990566fe4_66 e = .yes ∧ e.office check_3bc990566fe4_66.handling = .yes ∧
      e.action check_3bc990566fe4_66.handling = .yes :=
  recorded_iff check_3bc990566fe4_66 e
example : tests check_3bc990566fe4_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第六条（节选）　居民委员会的设立、撤销和规模调整，由所在地的街道办事处或者镇人民政府提出，报不设区的市、市辖区、县人民政府决定。
明列事项的承办核对
-/
def check_ec663dc1983d_6 : Rule :=
  ⟨"居民委员会的设立、撤销和规模调整", .matter, "所在地的街道办事处或者镇人民政府提出，报不设区的市、市辖区、县人民政府决定"⟩
theorem rule_ec663dc1983d_6 (e : Evidence) :
    review check_ec663dc1983d_6 e = .recorded ↔ e.scope check_ec663dc1983d_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ec663dc1983d_6 e = .yes ∧ e.office check_ec663dc1983d_6.handling = .yes ∧
      e.action check_ec663dc1983d_6.handling = .yes :=
  recorded_iff check_ec663dc1983d_6 e
example : tests check_ec663dc1983d_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第十七条（节选）　其他水利工程，由工程所有者、管理者和经营者落实水利工程运行维护经费，保障运行维护工作正常进行。
明列事项的承办核对
-/
def check_9b95c1a0a03f_17 : Rule :=
  ⟨"其他水利工程", .matter, "工程所有者、管理者和经营者落实水利工程运行维护经费，保障运行维护工作正常进行"⟩
theorem rule_9b95c1a0a03f_17 (e : Evidence) :
    review check_9b95c1a0a03f_17 e = .recorded ↔ e.scope check_9b95c1a0a03f_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b95c1a0a03f_17 e = .yes ∧ e.office check_9b95c1a0a03f_17.handling = .yes ∧
      e.action check_9b95c1a0a03f_17.handling = .yes :=
  recorded_iff check_9b95c1a0a03f_17 e
example : tests check_9b95c1a0a03f_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十三条（节选）　滇池流域内的建设项目，由发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、林草、城市管理、滇池管理等有关主管部门按照所实施的行政许可事项履行相应监管职责。
明列事项的承办核对
-/
def check_d6c95ee6fdca_33 : Rule :=
  ⟨"滇池流域内的建设项目", .matter, "发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、林草、城市管理、滇池管理等有关主管部门按照所实施的行政许可事项履行相应监管职责"⟩
theorem rule_d6c95ee6fdca_33 (e : Evidence) :
    review check_d6c95ee6fdca_33 e = .recorded ↔ e.scope check_d6c95ee6fdca_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d6c95ee6fdca_33 e = .yes ∧ e.office check_d6c95ee6fdca_33.handling = .yes ∧
      e.action check_d6c95ee6fdca_33.handling = .yes :=
  recorded_iff check_d6c95ee6fdca_33 e
example : tests check_d6c95ee6fdca_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第七条（节选）　牛栏江流域上游保护区和牛栏江流域下游保护区的具体范围，由昆明市人民政府、曲靖市人民政府、昭通市人民政府依照本条例分别划定，并向社会公布。
明列事项的承办核对
-/
def check_2acda9c27ecf_7 : Rule :=
  ⟨"牛栏江流域上游保护区和牛栏江流域下游保护区的具体范围", .matter, "昆明市人民政府、曲靖市人民政府、昭通市人民政府依照本条例分别划定，并向社会公布"⟩
theorem rule_2acda9c27ecf_7 (e : Evidence) :
    review check_2acda9c27ecf_7 e = .recorded ↔ e.scope check_2acda9c27ecf_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2acda9c27ecf_7 e = .yes ∧ e.office check_2acda9c27ecf_7.handling = .yes ∧
      e.action check_2acda9c27ecf_7.handling = .yes :=
  recorded_iff check_2acda9c27ecf_7 e
example : tests check_2acda9c27ecf_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十二条（节选）　建立跨行政区域的自然保护区，由相关行政区域的人民政府协商一致后提出申请，并依照第十一条规定的程序报批。
明列事项的承办核对
-/
def check_8c9a3280ebba_12 : Rule :=
  ⟨"建立跨行政区域的自然保护区", .matter, "相关行政区域的人民政府协商一致后提出申请，并依照第十一条规定的程序报批"⟩
theorem rule_8c9a3280ebba_12 (e : Evidence) :
    review check_8c9a3280ebba_12 e = .recorded ↔ e.scope check_8c9a3280ebba_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c9a3280ebba_12 e = .yes ∧ e.office check_8c9a3280ebba_12.handling = .yes ∧
      e.action check_8c9a3280ebba_12.handling = .yes :=
  recorded_iff check_8c9a3280ebba_12 e
example : tests check_8c9a3280ebba_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第二十二条（节选）　本条例具体应用中的问题，由省人民政府物价行政主管部门、财政行政主管部门根据各自的职责负责解释。
明列事项的承办核对
-/
def check_fc47210bdaa4_22 : Rule :=
  ⟨"本条例具体应用中的问题", .matter, "省人民政府物价行政主管部门、财政行政主管部门根据各自的职责负责解释"⟩
theorem rule_fc47210bdaa4_22 (e : Evidence) :
    review check_fc47210bdaa4_22 e = .recorded ↔ e.scope check_fc47210bdaa4_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc47210bdaa4_22 e = .yes ∧ e.office check_fc47210bdaa4_22.handling = .yes ∧
      e.action check_fc47210bdaa4_22.handling = .yes :=
  recorded_iff check_fc47210bdaa4_22 e
example : tests check_fc47210bdaa4_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第四条（节选）　（二）地（州、市）、县（市、区）边界江河、河段、湖泊的防洪规划，由共同的上一级水行政主管部门组织编制。
明列事项的承办核对
-/
def check_2ad8874db37a_4 : Rule :=
  ⟨"（二）地（州、市）、县（市、区）边界江河、河段、湖泊的防洪规划", .matter, "共同的上一级水行政主管部门组织编制"⟩
theorem rule_2ad8874db37a_4 (e : Evidence) :
    review check_2ad8874db37a_4 e = .recorded ↔ e.scope check_2ad8874db37a_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2ad8874db37a_4 e = .yes ∧ e.office check_2ad8874db37a_4.handling = .yes ∧
      e.action check_2ad8874db37a_4.handling = .yes :=
  recorded_iff check_2ad8874db37a_4 e
example : tests check_2ad8874db37a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十条（节选）　（一）省重要江河的主要河段，国、省和地（州、市）边界的重要河段，由省人民政府水行政主管部门实施管理。
明列事项的承办核对
-/
def check_2ad8874db37a_10 : Rule :=
  ⟨"（一）省重要江河的主要河段，国、省和地（州、市）边界的重要河段", .matter, "省人民政府水行政主管部门实施管理"⟩
theorem rule_2ad8874db37a_10 (e : Evidence) :
    review check_2ad8874db37a_10 e = .recorded ↔ e.scope check_2ad8874db37a_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2ad8874db37a_10 e = .yes ∧ e.office check_2ad8874db37a_10.handling = .yes ∧
      e.action check_2ad8874db37a_10.handling = .yes :=
  recorded_iff check_2ad8874db37a_10 e
example : tests check_2ad8874db37a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十五条（节选）　依法征收的待结算非税收入，由缴款人将款项缴入财政部门非税收入汇缴结算账户进行清算。
明列事项的承办核对
-/
def check_177328e32259_15 : Rule :=
  ⟨"依法征收的待结算非税收入", .matter, "缴款人将款项缴入财政部门非税收入汇缴结算账户进行清算"⟩
theorem rule_177328e32259_15 (e : Evidence) :
    review check_177328e32259_15 e = .recorded ↔ e.scope check_177328e32259_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_177328e32259_15 e = .yes ∧ e.office check_177328e32259_15.handling = .yes ∧
      e.action check_177328e32259_15.handling = .yes :=
  recorded_iff check_177328e32259_15 e
example : tests check_177328e32259_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
