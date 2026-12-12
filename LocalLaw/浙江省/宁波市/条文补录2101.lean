import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十条（节选）　保税区管委会可以根据国家有关规定，设立产业发展资金，对符合区域产业发展目录的企业给予扶持。
许可条件与依据
-/
def check_c92b2b524862_10 : Rule := ⟨.may, none, some "保税区管委会", .basis "根据国家有关规定", "设立产业发展资金，对符合区域产业发展目录的企业给予扶持"⟩
theorem rule_c92b2b524862_10 (e : Evidence) :
    review check_c92b2b524862_10 e = .allowed ↔ established check_c92b2b524862_10 e :=
  established_iff check_c92b2b524862_10 e
example : tests check_c92b2b524862_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十五条（节选）　经海关批准，开发区可以设立保税仓库、保税工厂。
许可条件与完整事项
-/
def check_aaf19dfc6b17_15 : Rule := ⟨.may, some "经海关批准", some "开发区", .none, "设立保税仓库、保税工厂"⟩
theorem rule_aaf19dfc6b17_15 (e : Evidence) :
    review check_aaf19dfc6b17_15 e = .allowed ↔ established check_aaf19dfc6b17_15 e :=
  established_iff check_aaf19dfc6b17_15 e
example : tests check_aaf19dfc6b17_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十条（节选）　经国家有关部门批准，可以在开发区设立外资银行、中外合资银行和其他金融机构。
许可条件与完整事项
-/
def check_aaf19dfc6b17_20 : Rule := ⟨.may, some "经国家有关部门批准", none, .none, "在开发区设立外资银行、中外合资银行和其他金融机构"⟩
theorem rule_aaf19dfc6b17_20 (e : Evidence) :
    review check_aaf19dfc6b17_20 e = .allowed ↔ established check_aaf19dfc6b17_20 e :=
  established_iff check_aaf19dfc6b17_20 e
example : tests check_aaf19dfc6b17_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十条（节选）　市人大常委会可以根据代表建议、批评和意见集中反映的问题，确定听取和审议本市行政机关、审判机关、检察机关专项工作报告的相关议题，组织对有关法律、法规的实施情况和有关专项工作进行执法检查和视察。
许可条件与完整事项
-/
def check_254a9fbecb2d_30 : Rule := ⟨.may, none, some "市人大常委会", .none, "根据代表建议、批评和意见集中反映的问题，确定听取和审议本市行政机关、审判机关、检察机关专项工作报告的相关议题，组织对有关法律、法规的实施情况和有关专项工作进行执法检查和视察"⟩
theorem rule_254a9fbecb2d_30 (e : Evidence) :
    review check_254a9fbecb2d_30 e = .allowed ↔ established check_254a9fbecb2d_30 e :=
  established_iff check_254a9fbecb2d_30 e
example : tests check_254a9fbecb2d_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十二条（节选）　企业方确因生产经营状况发生重大变化难以履行工资集体协议的，可以提出工资调整方案，与职工方进行集体协商。
许可条件与完整事项
-/
def check_724d51797d69_22 : Rule := ⟨.may, some "企业方确因生产经营状况发生重大变化难以履行工资集体协议的", none, .none, "提出工资调整方案，与职工方进行集体协商"⟩
theorem rule_724d51797d69_22 (e : Evidence) :
    review check_724d51797d69_22 e = .allowed ↔ established check_724d51797d69_22 e :=
  established_iff check_724d51797d69_22 e
example : tests check_724d51797d69_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十一条（节选）　市、区（县、市）人民政府可以依法通过建设商业秘密保护示范区、示范站（点）等方式，指导企业建立健全技术秘密保护制度。
许可条件与完整事项
-/
def check_5bdcca577067_11 : Rule := ⟨.may, none, some "市、区（县、市）人民政府", .none, "依法通过建设商业秘密保护示范区、示范站（点）等方式，指导企业建立健全技术秘密保护制度"⟩
theorem rule_5bdcca577067_11 (e : Evidence) :
    review check_5bdcca577067_11 e = .allowed ↔ established check_5bdcca577067_11 e :=
  established_iff check_5bdcca577067_11 e
example : tests check_5bdcca577067_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十六条（节选）　市场监督管理部门可以通过与仲裁机构合作建设专业化知识产权仲裁平台等途径，及时化解技术秘密纠纷。
许可条件与方式
-/
def check_5bdcca577067_16 : Rule := ⟨.may, none, some "市场监督管理部门", .method "通过与仲裁机构合作建设专业化知识产权仲裁平台等途径", "及时化解技术秘密纠纷"⟩
theorem rule_5bdcca577067_16 (e : Evidence) :
    review check_5bdcca577067_16 e = .allowed ↔ established check_5bdcca577067_16 e :=
  established_iff check_5bdcca577067_16 e
example : tests check_5bdcca577067_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第二十八条（节选）　业主委员会可以根据物业管理区域的实际需要和业主大会的授权，按照国家有关规定开设基本账户。
许可条件与完整事项
-/
def check_b4d71d310d83_28 : Rule := ⟨.may, none, some "业主委员会", .none, "根据物业管理区域的实际需要和业主大会的授权，按照国家有关规定开设基本账户"⟩
theorem rule_b4d71d310d83_28 (e : Evidence) :
    review check_b4d71d310d83_28 e = .allowed ↔ established check_b4d71d310d83_28 e :=
  established_iff check_b4d71d310d83_28 e
example : tests check_b4d71d310d83_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第四十一条（节选）　市、区（县、市）人民政府可以采用政府购买服务方式，推广再生水在具有公共生态环境服务功能的河湖湿地生态补水、景观环境用水领域的使用。
许可条件与方式
-/
def check_6a34b440c0dd_41 : Rule := ⟨.may, none, some "市、区（县、市）人民政府", .method "采用政府购买服务方式", "推广再生水在具有公共生态环境服务功能的河湖湿地生态补水、景观环境用水领域的使用"⟩
theorem rule_6a34b440c0dd_41 (e : Evidence) :
    review check_6a34b440c0dd_41 e = .allowed ↔ established check_6a34b440c0dd_41 e :=
  established_iff check_6a34b440c0dd_41 e
example : tests check_6a34b440c0dd_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十八条（节选）　村（居）民委员会、业主委员会可以召集村（居）民会议、业主大会就养犬有关事项依法制定养犬公约，规范本区域的养犬行为并监督实施。
许可条件与完整事项
-/
def check_7b35da58f37a_28 : Rule := ⟨.may, none, some "村（居）民委员会、业主委员会", .none, "召集村（居）民会议、业主大会就养犬有关事项依法制定养犬公约，规范本区域的养犬行为并监督实施"⟩
theorem rule_7b35da58f37a_28 (e : Evidence) :
    review check_7b35da58f37a_28 e = .allowed ↔ established check_7b35da58f37a_28 e :=
  established_iff check_7b35da58f37a_28 e
example : tests check_7b35da58f37a_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第十条（节选）　市和区县（市）人民政府可以根据实际情况，在不同的农业区域建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点。
许可条件与依据
-/
def check_4c123555cc00_10 : Rule := ⟨.may, none, some "市和区县（市）人民政府", .basis "根据实际情况", "在不同的农业区域建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点"⟩
theorem rule_4c123555cc00_10 (e : Evidence) :
    review check_4c123555cc00_10 e = .allowed ↔ established check_4c123555cc00_10 e :=
  established_iff check_4c123555cc00_10 e
example : tests check_4c123555cc00_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第七条（节选）　经市或县（市）人民政府决定，可以以其他公平、公正、公开的方式授予经营者。
许可条件与完整事项
-/
def check_3235b669d0ec_7 : Rule := ⟨.may, some "经市或县（市）人民政府决定", none, .none, "以其他公平、公正、公开的方式授予经营者"⟩
theorem rule_3235b669d0ec_7 (e : Evidence) :
    review check_3235b669d0ec_7 e = .allowed ↔ established check_3235b669d0ec_7 e :=
  established_iff check_3235b669d0ec_7 e
example : tests check_3235b669d0ec_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第三十五条（节选）　车辆无营运权证从事出租汽车服务且无法当场提供其他有效证件的，交通运输主管部门可以扣押其车辆，并出具省交通运输主管部门统一印制的暂扣凭证。
许可条件与完整事项
-/
def check_3235b669d0ec_35 : Rule := ⟨.may, some "车辆无营运权证从事出租汽车服务且无法当场提供其他有效证件的", some "交通运输主管部门", .none, "扣押其车辆，并出具省交通运输主管部门统一印制的暂扣凭证"⟩
theorem rule_3235b669d0ec_35 (e : Evidence) :
    review check_3235b669d0ec_35 e = .allowed ↔ established check_3235b669d0ec_35 e :=
  established_iff check_3235b669d0ec_35 e
example : tests check_3235b669d0ec_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十三条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_ff1c158752a9_33 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_ff1c158752a9_33 (e : Evidence) :
    review check_ff1c158752a9_33 e = .allowed ↔ established check_ff1c158752a9_33 e :=
  established_iff check_ff1c158752a9_33 e
example : tests check_ff1c158752a9_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十一条（节选）　地方性法规案有关问题部门间存在较大争议的，可以委托有关专家、教学科研单位和社会组织开展评估，充分听取各方意见。
许可条件与完整事项
-/
def check_ff1c158752a9_41 : Rule := ⟨.may, some "地方性法规案有关问题部门间存在较大争议的", none, .none, "委托有关专家、教学科研单位和社会组织开展评估，充分听取各方意见"⟩
theorem rule_ff1c158752a9_41 (e : Evidence) :
    review check_ff1c158752a9_41 e = .allowed ↔ established check_ff1c158752a9_41 e :=
  established_iff check_ff1c158752a9_41 e
example : tests check_ff1c158752a9_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六十四条（节选）　常务委员会可以聘请具有专业知识和实践经验的专家，就立法涉及的重大利益调整、制度设计和其他专业问题，听取咨询论证意见。
许可条件与完整事项
-/
def check_ff1c158752a9_64 : Rule := ⟨.may, none, some "常务委员会", .none, "聘请具有专业知识和实践经验的专家，就立法涉及的重大利益调整、制度设计和其他专业问题，听取咨询论证意见"⟩
theorem rule_ff1c158752a9_64 (e : Evidence) :
    review check_ff1c158752a9_64 e = .allowed ↔ established check_ff1c158752a9_64 e :=
  established_iff check_ff1c158752a9_64 e
example : tests check_ff1c158752a9_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第二十八条（节选）　医疗纠纷人民调解委员会可以吸收公道正派、热心调解、群众认可的社会人士参与调解，并建立由医学、法律等相关专业人员组成的专家库，为医疗纠纷的调查、评估和调解提供咨询。
许可条件与完整事项
-/
def check_50d1ce11ad48_28 : Rule := ⟨.may, none, some "医疗纠纷人民调解委员会", .none, "吸收公道正派、热心调解、群众认可的社会人士参与调解，并建立由医学、法律等相关专业人员组成的专家库，为医疗纠纷的调查、评估和调解提供咨询"⟩
theorem rule_50d1ce11ad48_28 (e : Evidence) :
    review check_50d1ce11ad48_28 e = .allowed ↔ established check_50d1ce11ad48_28 e :=
  established_iff check_50d1ce11ad48_28 e
example : tests check_50d1ce11ad48_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十三条（节选）　历史建筑保护责任人可以依法合理利用历史建筑，并要求相关主管部门提供保护、修缮方面的信息和技术指导。
许可条件与完整事项
-/
def check_584f3ba643b1_53 : Rule := ⟨.may, none, some "历史建筑保护责任人", .none, "依法合理利用历史建筑，并要求相关主管部门提供保护、修缮方面的信息和技术指导"⟩
theorem rule_584f3ba643b1_53 (e : Evidence) :
    review check_584f3ba643b1_53 e = .allowed ↔ established check_584f3ba643b1_53 e :=
  established_iff check_584f3ba643b1_53 e
example : tests check_584f3ba643b1_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十四条（节选）　住甬台胞子女需要在宁波市入读幼儿园、中小学的，可以按照有关规定入学，与所在地学生享有同等待遇。
许可条件与完整事项
-/
def check_3009c9eba3c9_24 : Rule := ⟨.may, some "住甬台胞子女需要在宁波市入读幼儿园、中小学的", none, .none, "按照有关规定入学，与所在地学生享有同等待遇"⟩
theorem rule_3009c9eba3c9_24 (e : Evidence) :
    review check_3009c9eba3c9_24 e = .allowed ↔ established check_3009c9eba3c9_24 e :=
  established_iff check_3009c9eba3c9_24 e
example : tests check_3009c9eba3c9_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十一条（节选）　市自然资源和规划主管部门可以根据实际需要，会同区人民政府在市国土空间总体规划基础上组织编制分区总体规划，经市人民政府审查后报省人民政府审批；
许可条件与依据
-/
def check_b3a1bd18e58b_11 : Rule := ⟨.may, none, some "市自然资源和规划主管部门", .basis "根据实际需要", "会同区人民政府在市国土空间总体规划基础上组织编制分区总体规划，经市人民政府审查后报省人民政府审批"⟩
theorem rule_b3a1bd18e58b_11 (e : Evidence) :
    review check_b3a1bd18e58b_11 e = .allowed ↔ established check_b3a1bd18e58b_11 e :=
  established_iff check_b3a1bd18e58b_11 e
example : tests check_b3a1bd18e58b_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第七条（节选）　根据工作需要，可以在网格内划分微网格。
许可条件与完整事项
-/
def check_17b46ae77474_7 : Rule := ⟨.may, some "根据工作需要", none, .none, "在网格内划分微网格"⟩
theorem rule_17b46ae77474_7 (e : Evidence) :
    review check_17b46ae77474_7 e = .allowed ↔ established check_17b46ae77474_7 e :=
  established_iff check_17b46ae77474_7 e
example : tests check_17b46ae77474_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十条（节选）　有关单位可以依托专属网格，为企事业单位提供安全生产经营、政策法律咨询、隐患排查等方面的服务。
许可条件与完整事项
-/
def check_17b46ae77474_20 : Rule := ⟨.may, none, some "有关单位", .none, "依托专属网格，为企事业单位提供安全生产经营、政策法律咨询、隐患排查等方面的服务"⟩
theorem rule_17b46ae77474_20 (e : Evidence) :
    review check_17b46ae77474_20 e = .allowed ↔ established check_17b46ae77474_20 e :=
  established_iff check_17b46ae77474_20 e
example : tests check_17b46ae77474_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十四条（节选）　市和区县（市）人民政府可以采取特许经营、政府购买服务等方式，吸引社会力量参与公共排水和再生水利用设施的建设和运营，推进厂网一体化运营维护模式。
许可条件与方式
-/
def check_6ce645655e0c_34 : Rule := ⟨.may, none, some "市和区县（市）人民政府", .method "采取特许经营、政府购买服务等方式", "吸引社会力量参与公共排水和再生水利用设施的建设和运营，推进厂网一体化运营维护模式"⟩
theorem rule_6ce645655e0c_34 (e : Evidence) :
    review check_6ce645655e0c_34 e = .allowed ↔ established check_6ce645655e0c_34 e :=
  established_iff check_6ce645655e0c_34 e
example : tests check_6ce645655e0c_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第三十三条（节选）　县（市）区人民政府可以采取购买服务、减免租金、以奖代补、派驻公办教师等方式，引导和支持民办幼儿园提供普惠性服务。
许可条件与方式
-/
def check_7fec29b3729d_33 : Rule := ⟨.may, none, some "县（市）区人民政府", .method "采取购买服务、减免租金、以奖代补、派驻公办教师等方式", "引导和支持民办幼儿园提供普惠性服务"⟩
theorem rule_7fec29b3729d_33 (e : Evidence) :
    review check_7fec29b3729d_33 e = .allowed ↔ established check_7fec29b3729d_33 e :=
  established_iff check_7fec29b3729d_33 e
example : tests check_7fec29b3729d_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第九条（节选）　县级以上地方总工会和市产业工会劳动保障法律监督委员会根据需要，可以设立办事机构。
许可条件与完整事项
-/
def check_832f856add25_9 : Rule := ⟨.may, some "县级以上地方总工会和市产业工会劳动保障法律监督委员会根据需要", none, .none, "设立办事机构"⟩
theorem rule_832f856add25_9 (e : Evidence) :
    review check_832f856add25_9 e = .allowed ↔ established check_832f856add25_9 e :=
  established_iff check_832f856add25_9 e
example : tests check_832f856add25_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十六条（节选）　下级工会劳动保障法律监督委员会或基层工会在与用人单位沟通协调无效的情况下，可以将案件提请上级工会劳动保障法律监督委员会实施监督处理；
许可条件与完整事项
-/
def check_832f856add25_16 : Rule := ⟨.may, some "下级工会劳动保障法律监督委员会或基层工会在与用人单位沟通协调无效的情况下", none, .none, "将案件提请上级工会劳动保障法律监督委员会实施监督处理"⟩
theorem rule_832f856add25_16 (e : Evidence) :
    review check_832f856add25_16 e = .allowed ↔ established check_832f856add25_16 e :=
  established_iff check_832f856add25_16 e
example : tests check_832f856add25_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十条（节选）　市容环境卫生主管部门可以在市民中聘请市容和环境卫生义务监督员，协助做好宣传教育和纠正违法行为的工作。
许可条件与完整事项
-/
def check_df9634484fae_10 : Rule := ⟨.may, none, some "市容环境卫生主管部门", .none, "在市民中聘请市容和环境卫生义务监督员，协助做好宣传教育和纠正违法行为的工作"⟩
theorem rule_df9634484fae_10 (e : Evidence) :
    review check_df9634484fae_10 e = .allowed ↔ established check_df9634484fae_10 e :=
  established_iff check_df9634484fae_10 e
example : tests check_df9634484fae_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第十八条（节选）　中介人员进行中介服务业务时，可以根据需要查阅委托人的有关资料和文件，查看现场和设施，要求委托人提供必要的协助。
许可条件与完整事项
-/
def check_985123821291_18 : Rule := ⟨.may, some "中介人员进行中介服务业务时", none, .none, "根据需要查阅委托人的有关资料和文件，查看现场和设施，要求委托人提供必要的协助"⟩
theorem rule_985123821291_18 (e : Evidence) :
    review check_985123821291_18 e = .allowed ↔ established check_985123821291_18 e :=
  established_iff check_985123821291_18 e
example : tests check_985123821291_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第八条（节选）　乡（镇）人民政府和街道办事处可以建立业余文物保护员队伍。
许可条件与完整事项
-/
def check_0620c51a80d2_8 : Rule := ⟨.may, none, some "乡（镇）人民政府和街道办事处", .none, "建立业余文物保护员队伍"⟩
theorem rule_0620c51a80d2_8 (e : Evidence) :
    review check_0620c51a80d2_8 e = .allowed ↔ established check_0620c51a80d2_8 e :=
  established_iff check_0620c51a80d2_8 e
example : tests check_0620c51a80d2_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第七条（节选）　市行业（专业）主管部门可以制定本行业、本系统档案工作的业务规范，经市档案行政管理部门审核同意后实施。
许可条件与完整事项
-/
def check_3cae32e0732e_7 : Rule := ⟨.may, none, some "市行业（专业）主管部门", .none, "制定本行业、本系统档案工作的业务规范，经市档案行政管理部门审核同意后实施"⟩
theorem rule_3cae32e0732e_7 (e : Evidence) :
    review check_3cae32e0732e_7 e = .allowed ↔ established check_3cae32e0732e_7 e :=
  established_iff check_3cae32e0732e_7 e
example : tests check_3cae32e0732e_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第十三条（节选）　民办学校可以根据办学宗旨和培养目标，依法自行设置专业、开设课程和选用教材，自主开展教育教学活动。
许可条件与完整事项
-/
def check_3ee3c60b51c1_13 : Rule := ⟨.may, none, some "民办学校", .none, "根据办学宗旨和培养目标，依法自行设置专业、开设课程和选用教材，自主开展教育教学活动"⟩
theorem rule_3ee3c60b51c1_13 (e : Evidence) :
    review check_3ee3c60b51c1_13 e = .allowed ↔ established check_3ee3c60b51c1_13 e :=
  established_iff check_3ee3c60b51c1_13 e
example : tests check_3ee3c60b51c1_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第九条（节选）　人民法院、人民检察院、行政复议机关、信访部门在履职过程中，可以运用司法建议书、检察建议书、行政复议意见书、信访工作建议等形式，向有关单位提出矛盾纠纷预防和化解的意见建议。
许可条件与完整事项
-/
def check_0e4e72e7324c_9 : Rule := ⟨.may, some "人民法院、人民检察院、行政复议机关、信访部门在履职过程中", none, .none, "运用司法建议书、检察建议书、行政复议意见书、信访工作建议等形式，向有关单位提出矛盾纠纷预防和化解的意见建议"⟩
theorem rule_0e4e72e7324c_9 (e : Evidence) :
    review check_0e4e72e7324c_9 e = .allowed ↔ established check_0e4e72e7324c_9 e :=
  established_iff check_0e4e72e7324c_9 e
example : tests check_0e4e72e7324c_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十条（节选）　公共管理机构可以根据国家、省和市有关规定，在政府采购、行政许可、公共资源交易、资质等级评定、财政资金和项目支持、评奖评优等方面，对信用状况良好的信用主体采取激励措施。
许可条件与依据
-/
def check_ad1ef6f1b9bd_20 : Rule := ⟨.may, none, some "公共管理机构", .basis "根据国家、省和市有关规定", "在政府采购、行政许可、公共资源交易、资质等级评定、财政资金和项目支持、评奖评优等方面，对信用状况良好的信用主体采取激励措施"⟩
theorem rule_ad1ef6f1b9bd_20 (e : Evidence) :
    review check_ad1ef6f1b9bd_20 e = .allowed ↔ established check_ad1ef6f1b9bd_20 e :=
  established_iff check_ad1ef6f1b9bd_20 e
example : tests check_ad1ef6f1b9bd_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十三条（节选）　区县（市）科学技术协会可以会同有关部门和单位根据本地科普的实际需要，开展当地科普教育基地的认定工作。
许可条件与完整事项
-/
def check_60c958db5407_13 : Rule := ⟨.may, none, some "区县（市）科学技术协会", .none, "会同有关部门和单位根据本地科普的实际需要，开展当地科普教育基地的认定工作"⟩
theorem rule_60c958db5407_13 (e : Evidence) :
    review check_60c958db5407_13 e = .allowed ↔ established check_60c958db5407_13 e :=
  established_iff check_60c958db5407_13 e
example : tests check_60c958db5407_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十九条（节选）　市和区县（市）人民政府及其有关主管部门、单位可以通过购买服务等方式，支持科普场馆、科普教育基地和社会各界开展科普活动。
许可条件与方式
-/
def check_60c958db5407_19 : Rule := ⟨.may, none, some "市和区县（市）人民政府及其有关主管部门、单位", .method "通过购买服务等方式", "支持科普场馆、科普教育基地和社会各界开展科普活动"⟩
theorem rule_60c958db5407_19 (e : Evidence) :
    review check_60c958db5407_19 e = .allowed ↔ established check_60c958db5407_19 e :=
  established_iff check_60c958db5407_19 e
example : tests check_60c958db5407_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十七条（节选）　国家机关、企业事业单位、社会团体、民办非企业单位和其他社会组织可以委托各类学校和教育培训机构，开展终身教育培训。
许可条件与完整事项
-/
def check_c6d7483ef278_17 : Rule := ⟨.may, none, some "国家机关、企业事业单位、社会团体、民办非企业单位和其他社会组织", .none, "委托各类学校和教育培训机构，开展终身教育培训"⟩
theorem rule_c6d7483ef278_17 (e : Evidence) :
    review check_c6d7483ef278_17 e = .allowed ↔ established check_c6d7483ef278_17 e :=
  established_iff check_c6d7483ef278_17 e
example : tests check_c6d7483ef278_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
