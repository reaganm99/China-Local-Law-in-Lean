import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第八条（节选）　中小企业应当合法经营，诚实守信，履行环境保护、安全生产等法定义务，不得损害社会公共利益和劳动者合法权益。
先义务后禁止分句核对
-/
def check_9d2013bf8d66_8 : Rule :=
  ⟨⟨"中小企业", .must, "合法经营，诚实守信，履行环境保护、安全生产等法定义务"⟩, ⟨"中小企业", .mustNot, "损害社会公共利益和劳动者合法权益"⟩⟩
theorem rule_9d2013bf8d66_8 (e : Evidence) :
    review check_9d2013bf8d66_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9d2013bf8d66_8.first = .yes ∧ e.happened true check_9d2013bf8d66_8.first = desired .must) ∧
      (e.applies false check_9d2013bf8d66_8.second = .yes ∧ e.happened false check_9d2013bf8d66_8.second = desired .mustNot) :=
  both_iff check_9d2013bf8d66_8 e
example : tests check_9d2013bf8d66_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十二条（节选）　财政部门应当根据实际需要，按照规定补充政府性融资担保机构的资本金。政府性融资再担保机构应当推广政府、银行、担保机构风险比例分担业务模式，为提供中小企业融资担保服务的融资担保机构提供再担保。
两项义务分句核对
-/
def check_9d2013bf8d66_22 : Rule :=
  ⟨⟨"财政部门", .must, "根据实际需要，按照规定补充政府性融资担保机构的资本金"⟩, ⟨"政府性融资再担保机构", .must, "推广政府、银行、担保机构风险比例分担业务模式，为提供中小企业融资担保服务的融资担保机构提供再担保"⟩⟩
theorem rule_9d2013bf8d66_22 (e : Evidence) :
    review check_9d2013bf8d66_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9d2013bf8d66_22.first = .yes ∧ e.happened true check_9d2013bf8d66_22.first = desired .must) ∧
      (e.applies false check_9d2013bf8d66_22.second = .yes ∧ e.happened false check_9d2013bf8d66_22.second = desired .must) :=
  both_iff check_9d2013bf8d66_22 e
example : tests check_9d2013bf8d66_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第七条（节选）　省、设区的市人民代表大会专门委员会、常务委员会工作机构应当做好代表提出议案的组织协调和服务保障工作，组织代表开展专题培训、调查研究、专业代表小组讨论等活动，协调有关机关、组织向代表通报情况，根据代表要求提供拟提议案涉及的信息资料。有关机关、组织应当为代表提出议案提供必要的条件和服务。
两项义务分句核对
-/
def check_c1245f747905_7 : Rule :=
  ⟨⟨"省、设区的市人民代表大会专门委员会、常务委员会工作机构", .must, "做好代表提出议案的组织协调和服务保障工作，组织代表开展专题培训、调查研究、专业代表小组讨论等活动，协调有关机关、组织向代表通报情况，根据代表要求提供拟提议案涉及的信息资料"⟩, ⟨"有关机关、组织", .must, "为代表提出议案提供必要的条件和服务"⟩⟩
theorem rule_c1245f747905_7 (e : Evidence) :
    review check_c1245f747905_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c1245f747905_7.first = .yes ∧ e.happened true check_c1245f747905_7.first = desired .must) ∧
      (e.applies false check_c1245f747905_7.second = .yes ∧ e.happened false check_c1245f747905_7.second = desired .must) :=
  both_iff check_c1245f747905_7 e
example : tests check_c1245f747905_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十四条（节选）　行政机关及其工作人员应当依法采取有效措施保护履行职责过程中知悉的外国投资者、外商投资企业的商业秘密和有关个人信息，严格控制知悉范围，不得泄露或者非法向他人提供。
先义务后禁止分句核对
-/
def check_1c670f310d5c_24 : Rule :=
  ⟨⟨"行政机关及其工作人员", .must, "依法采取有效措施保护履行职责过程中知悉的外国投资者、外商投资企业的商业秘密和有关个人信息，严格控制知悉范围"⟩, ⟨"行政机关及其工作人员", .mustNot, "泄露或者非法向他人提供"⟩⟩
theorem rule_1c670f310d5c_24 (e : Evidence) :
    review check_1c670f310d5c_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1c670f310d5c_24.first = .yes ∧ e.happened true check_1c670f310d5c_24.first = desired .must) ∧
      (e.applies false check_1c670f310d5c_24.second = .yes ∧ e.happened false check_1c670f310d5c_24.second = desired .mustNot) :=
  both_iff check_1c670f310d5c_24 e
example : tests check_1c670f310d5c_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十七条（节选）　地方金融组织应当建立健全保障信息安全制度，遵循合法、正当、必要原则，按照国家规定或者合同约定收集、使用信息，妥善保存经营过程中获取的信息，不得泄露、出售或者非法向他人提供金融消费者信息。
先义务后禁止分句核对
-/
def check_76758f2bcbd7_17 : Rule :=
  ⟨⟨"地方金融组织", .must, "建立健全保障信息安全制度，遵循合法、正当、必要原则，按照国家规定或者合同约定收集、使用信息，妥善保存经营过程中获取的信息"⟩, ⟨"地方金融组织", .mustNot, "泄露、出售或者非法向他人提供金融消费者信息"⟩⟩
theorem rule_76758f2bcbd7_17 (e : Evidence) :
    review check_76758f2bcbd7_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_76758f2bcbd7_17.first = .yes ∧ e.happened true check_76758f2bcbd7_17.first = desired .must) ∧
      (e.applies false check_76758f2bcbd7_17.second = .yes ∧ e.happened false check_76758f2bcbd7_17.second = desired .mustNot) :=
  both_iff check_76758f2bcbd7_17 e
example : tests check_76758f2bcbd7_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十五条（节选）　设区的市、县（市、区）人民政府确定的主管部门应当按照国家或者省颁布的定额，核定计划用水单位的年度和月度用水计划指标，并按月进行考核。供水单位应当按月向主管部门报送计划用水户月实际用水量报表。
两项义务分句核对
-/
def check_447d787a3cf1_45 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府确定的主管部门", .must, "按照国家或者省颁布的定额，核定计划用水单位的年度和月度用水计划指标，并按月进行考核"⟩, ⟨"供水单位", .must, "按月向主管部门报送计划用水户月实际用水量报表"⟩⟩
theorem rule_447d787a3cf1_45 (e : Evidence) :
    review check_447d787a3cf1_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_447d787a3cf1_45.first = .yes ∧ e.happened true check_447d787a3cf1_45.first = desired .must) ∧
      (e.applies false check_447d787a3cf1_45.second = .yes ∧ e.happened false check_447d787a3cf1_45.second = desired .must) :=
  both_iff check_447d787a3cf1_45 e
example : tests check_447d787a3cf1_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第八条（节选）　地方总工会应当设立经费审查委员会、女职工委员会、劳动法律监督委员会。用人单位工会应当设立经费审查委员会。
两项义务分句核对
-/
def check_7c677d2a6b44_8 : Rule :=
  ⟨⟨"地方总工会", .must, "设立经费审查委员会、女职工委员会、劳动法律监督委员会"⟩, ⟨"用人单位工会", .must, "设立经费审查委员会"⟩⟩
theorem rule_7c677d2a6b44_8 (e : Evidence) :
    review check_7c677d2a6b44_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7c677d2a6b44_8.first = .yes ∧ e.happened true check_7c677d2a6b44_8.first = desired .must) ∧
      (e.applies false check_7c677d2a6b44_8.second = .yes ∧ e.happened false check_7c677d2a6b44_8.second = desired .must) :=
  both_iff check_7c677d2a6b44_8 e
example : tests check_7c677d2a6b44_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第三十一条（节选）　农业农村等部门和单位、乡镇人民政府、街道办事处应当对家庭农场开展专业辅导、法律法规宣讲和政策解读，引导家庭农场规范经营管理。县级农业农村部门应当会同乡镇人民政府、街道办事处，建立、充实新型农业经营主体辅导员队伍，为家庭农场提供农业技术、财务会计、市场营销、绿色发展等辅导、服务。
两项义务分句核对
-/
def check_6974c5038d16_31 : Rule :=
  ⟨⟨"农业农村等部门和单位、乡镇人民政府、街道办事处", .must, "对家庭农场开展专业辅导、法律法规宣讲和政策解读，引导家庭农场规范经营管理"⟩, ⟨"县级农业农村部门", .must, "会同乡镇人民政府、街道办事处，建立、充实新型农业经营主体辅导员队伍，为家庭农场提供农业技术、财务会计、市场营销、绿色发展等辅导、服务"⟩⟩
theorem rule_6974c5038d16_31 (e : Evidence) :
    review check_6974c5038d16_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6974c5038d16_31.first = .yes ∧ e.happened true check_6974c5038d16_31.first = desired .must) ∧
      (e.applies false check_6974c5038d16_31.second = .yes ∧ e.happened false check_6974c5038d16_31.second = desired .must) :=
  both_iff check_6974c5038d16_31 e
example : tests check_6974c5038d16_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十一条（节选）　父母或者其他监护人应当关注未成年人的生理、心理、智力发展状况和行为习惯，注重言传身教，以健康的思想、良好的品行和适当的方法教育影响未成年人，避免重智轻德、重知轻能、过分宠爱、过高要求，营造文明和睦的家庭教育环境，促进未成年人全面健康发展。父母或者其他监护人应当保障未成年人的睡眠、娱乐和体育锻炼时间。
两项义务分句核对
-/
def check_fe8beeab724c_11 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "关注未成年人的生理、心理、智力发展状况和行为习惯，注重言传身教，以健康的思想、良好的品行和适当的方法教育影响未成年人，避免重智轻德、重知轻能、过分宠爱、过高要求，营造文明和睦的家庭教育环境，促进未成年人全面健康发展"⟩, ⟨"父母或者其他监护人", .must, "保障未成年人的睡眠、娱乐和体育锻炼时间"⟩⟩
theorem rule_fe8beeab724c_11 (e : Evidence) :
    review check_fe8beeab724c_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fe8beeab724c_11.first = .yes ∧ e.happened true check_fe8beeab724c_11.first = desired .must) ∧
      (e.applies false check_fe8beeab724c_11.second = .yes ∧ e.happened false check_fe8beeab724c_11.second = desired .must) :=
  both_iff check_fe8beeab724c_11 e
example : tests check_fe8beeab724c_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十四条（节选）　父母或者其他监护人应当自觉接受学校的家庭教育指导，参加学校组织开展的家庭教育指导活动，主动与学校沟通未成年人学习、生活和身心状况。父母或者其他监护人应当积极参加有关国家机关、人民团体、社会组织、村民委员会、居民委员会等开展的家庭教育指导活动。
两项义务分句核对
-/
def check_fe8beeab724c_14 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "自觉接受学校的家庭教育指导，参加学校组织开展的家庭教育指导活动，主动与学校沟通未成年人学习、生活和身心状况"⟩, ⟨"父母或者其他监护人", .must, "积极参加有关国家机关、人民团体、社会组织、村民委员会、居民委员会等开展的家庭教育指导活动"⟩⟩
theorem rule_fe8beeab724c_14 (e : Evidence) :
    review check_fe8beeab724c_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fe8beeab724c_14.first = .yes ∧ e.happened true check_fe8beeab724c_14.first = desired .must) ∧
      (e.applies false check_fe8beeab724c_14.second = .yes ∧ e.happened false check_fe8beeab724c_14.second = desired .must) :=
  both_iff check_fe8beeab724c_14 e
example : tests check_fe8beeab724c_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第九条（节选）　父母或者其他监护人应当创造良好、和睦的家庭环境，保护未成年人的身心健康和人身安全，尊重和保障未成年人在人身、财产、受教育等方面享有的权利，依法履行对未成年人的监护职责和抚养义务。父母或者其他监护人应当学习正确的教育和监护方法，以健康的思想、良好的品行和适当的方法教育和影响未成年人。
两项义务分句核对
-/
def check_46d6ebc11c89_9 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "创造良好、和睦的家庭环境，保护未成年人的身心健康和人身安全，尊重和保障未成年人在人身、财产、受教育等方面享有的权利，依法履行对未成年人的监护职责和抚养义务"⟩, ⟨"父母或者其他监护人", .must, "学习正确的教育和监护方法，以健康的思想、良好的品行和适当的方法教育和影响未成年人"⟩⟩
theorem rule_46d6ebc11c89_9 (e : Evidence) :
    review check_46d6ebc11c89_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_46d6ebc11c89_9.first = .yes ∧ e.happened true check_46d6ebc11c89_9.first = desired .must) ∧
      (e.applies false check_46d6ebc11c89_9.second = .yes ∧ e.happened false check_46d6ebc11c89_9.second = desired .must) :=
  both_iff check_46d6ebc11c89_9 e
example : tests check_46d6ebc11c89_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十四条（节选）　建筑物的出租人和承租人应当按照有关规定在租赁合同中明确双方的消防安全责任。承租人应当在其使用范围内按照法律、法规、规章和合同约定履行消防安全职责。
两项义务分句核对
-/
def check_01a9c73ee46d_44 : Rule :=
  ⟨⟨"建筑物的出租人和承租人", .must, "按照有关规定在租赁合同中明确双方的消防安全责任"⟩, ⟨"承租人", .must, "在其使用范围内按照法律、法规、规章和合同约定履行消防安全职责"⟩⟩
theorem rule_01a9c73ee46d_44 (e : Evidence) :
    review check_01a9c73ee46d_44 e = (.satisfied, .satisfied) ↔
      (e.applies true check_01a9c73ee46d_44.first = .yes ∧ e.happened true check_01a9c73ee46d_44.first = desired .must) ∧
      (e.applies false check_01a9c73ee46d_44.second = .yes ∧ e.happened false check_01a9c73ee46d_44.second = desired .must) :=
  both_iff check_01a9c73ee46d_44 e
example : tests check_01a9c73ee46d_44 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第二十条（节选）　涉水产品经营者应当建立涉水产品进货检查验收制度，查验涉水产品的卫生许可批准文件、卫生安全检验报告等证明文件，并保存相关凭证，不得擅自增加、减少或者改变涉水产品的水处理单元和部件。
先义务后禁止分句核对
-/
def check_9ee561c83228_20 : Rule :=
  ⟨⟨"涉水产品经营者", .must, "建立涉水产品进货检查验收制度，查验涉水产品的卫生许可批准文件、卫生安全检验报告等证明文件，并保存相关凭证"⟩, ⟨"涉水产品经营者", .mustNot, "擅自增加、减少或者改变涉水产品的水处理单元和部件"⟩⟩
theorem rule_9ee561c83228_20 (e : Evidence) :
    review check_9ee561c83228_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9ee561c83228_20.first = .yes ∧ e.happened true check_9ee561c83228_20.first = desired .must) ∧
      (e.applies false check_9ee561c83228_20.second = .yes ∧ e.happened false check_9ee561c83228_20.second = desired .mustNot) :=
  both_iff check_9ee561c83228_20 e
example : tests check_9ee561c83228_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十六条（节选）　施工图设计文件审查机构应当审核施工图设计文件是否符合绿色建筑标准，未达到项目绿色建筑等级标准的，不得出具施工图审查合格证书。
先义务后禁止分句核对
-/
def check_8714c60de370_16 : Rule :=
  ⟨⟨"施工图设计文件审查机构", .must, "审核施工图设计文件是否符合绿色建筑标准，未达到项目绿色建筑等级标准的"⟩, ⟨"施工图设计文件审查机构", .mustNot, "出具施工图审查合格证书"⟩⟩
theorem rule_8714c60de370_16 (e : Evidence) :
    review check_8714c60de370_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8714c60de370_16.first = .yes ∧ e.happened true check_8714c60de370_16.first = desired .must) ∧
      (e.applies false check_8714c60de370_16.second = .yes ∧ e.happened false check_8714c60de370_16.second = desired .mustNot) :=
  both_iff check_8714c60de370_16 e
example : tests check_8714c60de370_16 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十条（节选）　用人单位应当为劳动者提供符合要求的职业病防护用品，并督促、指导劳动者规范使用，不得以其他方式替代发放职业病防护用品。
先义务后禁止分句核对
-/
def check_c8722aaca1a0_20 : Rule :=
  ⟨⟨"用人单位", .must, "为劳动者提供符合要求的职业病防护用品，并督促、指导劳动者规范使用"⟩, ⟨"用人单位", .mustNot, "以其他方式替代发放职业病防护用品"⟩⟩
theorem rule_c8722aaca1a0_20 (e : Evidence) :
    review check_c8722aaca1a0_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c8722aaca1a0_20.first = .yes ∧ e.happened true check_c8722aaca1a0_20.first = desired .must) ∧
      (e.applies false check_c8722aaca1a0_20.second = .yes ∧ e.happened false check_c8722aaca1a0_20.second = desired .mustNot) :=
  both_iff check_c8722aaca1a0_20 e
example : tests check_c8722aaca1a0_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十六条（节选）　洗浴、洗车、游泳馆、高尔夫球场等特种用水行业经营者应当采用低耗水、循环用水等节水技术、设备或者设施。餐饮、娱乐、宾馆等服务性企业应当采用节水型器具，逐步淘汰耗水量高的用水器具。
两项义务分句核对
-/
def check_9398348b5efe_26 : Rule :=
  ⟨⟨"洗浴、洗车、游泳馆、高尔夫球场等特种用水行业经营者", .must, "采用低耗水、循环用水等节水技术、设备或者设施"⟩, ⟨"餐饮、娱乐、宾馆等服务性企业", .must, "采用节水型器具，逐步淘汰耗水量高的用水器具"⟩⟩
theorem rule_9398348b5efe_26 (e : Evidence) :
    review check_9398348b5efe_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9398348b5efe_26.first = .yes ∧ e.happened true check_9398348b5efe_26.first = desired .must) ∧
      (e.applies false check_9398348b5efe_26.second = .yes ∧ e.happened false check_9398348b5efe_26.second = desired .must) :=
  both_iff check_9398348b5efe_26 e
example : tests check_9398348b5efe_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十三条（节选）　包车客运经营者应当按照国家有关规定凭包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车合同，不得招揽包车合同以外的旅客乘车。
先义务后禁止分句核对
-/
def check_11c787d5efb1_23 : Rule :=
  ⟨⟨"包车客运经营者", .must, "按照国家有关规定凭包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车合同"⟩, ⟨"包车客运经营者", .mustNot, "招揽包车合同以外的旅客乘车"⟩⟩
theorem rule_11c787d5efb1_23 (e : Evidence) :
    review check_11c787d5efb1_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_11c787d5efb1_23.first = .yes ∧ e.happened true check_11c787d5efb1_23.first = desired .must) ∧
      (e.applies false check_11c787d5efb1_23.second = .yes ∧ e.happened false check_11c787d5efb1_23.second = desired .mustNot) :=
  both_iff check_11c787d5efb1_23 e
example : tests check_11c787d5efb1_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十五条（节选）　铁路运输企业应当在列车、车站等场所公告旅客、列车工作人员以及其他进站人员遵守的安全管理规定，维护铁路运营秩序，对违反铁路安全管理的行为及时劝阻并依法处理。铁路运输企业应当采取措施做好旅客运输服务工作，依法落实公共交通工具及其相关公共场所控制吸烟、母婴保健、无障碍环境建设等规定，为旅客提供必要的便利和帮助。
两项义务分句核对
-/
def check_3dd2126df802_45 : Rule :=
  ⟨⟨"铁路运输企业", .must, "在列车、车站等场所公告旅客、列车工作人员以及其他进站人员遵守的安全管理规定，维护铁路运营秩序，对违反铁路安全管理的行为及时劝阻并依法处理"⟩, ⟨"铁路运输企业", .must, "采取措施做好旅客运输服务工作，依法落实公共交通工具及其相关公共场所控制吸烟、母婴保健、无障碍环境建设等规定，为旅客提供必要的便利和帮助"⟩⟩
theorem rule_3dd2126df802_45 (e : Evidence) :
    review check_3dd2126df802_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3dd2126df802_45.first = .yes ∧ e.happened true check_3dd2126df802_45.first = desired .must) ∧
      (e.applies false check_3dd2126df802_45.second = .yes ∧ e.happened false check_3dd2126df802_45.second = desired .must) :=
  both_iff check_3dd2126df802_45 e
example : tests check_3dd2126df802_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
