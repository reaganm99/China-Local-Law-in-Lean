import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十条（节选）　用于观光游览服务的车辆、船舶和其他公共交通工具应当采用清洁能源，并按照规定的路线和速度行驶，
并列行为核对
-/
def check_423e666bec29_40 : Rule := ⟨"用于观光游览服务的车辆、船舶和其他公共交通工具", "采用清洁能源", .none, "按照规定的路线和速度行驶"⟩
theorem rule_423e666bec29_40 (e : Evidence) :
    review check_423e666bec29_40 e = .met ↔ fulfilled check_423e666bec29_40 e :=
  met_iff check_423e666bec29_40 e
example : tests check_423e666bec29_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十四条（节选）　住房公积金的增值收益应当存入公积金管理中心在受委托银行开立的住房公积金增值收益专户，并按照国家规定使用。
并列行为核对
-/
def check_e181b4e11718_24 : Rule := ⟨"住房公积金的增值收益", "存入公积金管理中心在受委托银行开立的住房公积金增值收益专户", .none, "按照国家规定使用"⟩
theorem rule_e181b4e11718_24 (e : Evidence) :
    review check_e181b4e11718_24 e = .met ↔ fulfilled check_e181b4e11718_24 e :=
  met_iff check_e181b4e11718_24 e
example : tests check_e181b4e11718_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十六条（节选）　市、区人力资源主管部门以及有关部门应当公开举报投诉方式，对举报投诉依法及时处理，并将处理结果予以反馈。
并列行为核对
-/
def check_c217686a9158_36 : Rule := ⟨"市、区人力资源主管部门以及有关部门", "公开举报投诉方式，对举报投诉依法及时处理", .none, "将处理结果予以反馈"⟩
theorem rule_c217686a9158_36 (e : Evidence) :
    review check_c217686a9158_36 e = .met ↔ fulfilled check_c217686a9158_36 e :=
  met_iff check_c217686a9158_36 e
example : tests check_c217686a9158_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三条（节选）　办理代表议案和建议，是有关机关、组织的法定职责，有关机关、组织应当认真研究办理，并负责答复。
并列行为核对
-/
def check_17f5b6d06518_3 : Rule := ⟨"办理代表议案和建议，是有关机关、组织的法定职责，有关机关、组织", "认真研究办理", .none, "负责答复"⟩
theorem rule_17f5b6d06518_3 (e : Evidence) :
    review check_17f5b6d06518_3 e = .met ↔ fulfilled check_17f5b6d06518_3 e :=
  met_iff check_17f5b6d06518_3 e
example : tests check_17f5b6d06518_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_e5f148387d01_14 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_e5f148387d01_14 (e : Evidence) :
    review check_e5f148387d01_14 e = .met ↔ fulfilled check_e5f148387d01_14 e :=
  met_iff check_e5f148387d01_14 e
example : tests check_e5f148387d01_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十二条（节选）　市、区人民政府应当对依法设立的政府性基金、涉企行政事业性收费、涉企保证金和实行政府定价、政府指导价的经营服务性收费实行目录清单管理，明确收费项目、收费主体、收费对象、收费范围、收费依据、收费标准等，并向社会公开，
并列公开核对
-/
def check_eea03cf3f952_12 : Rule := ⟨"市、区人民政府", "对依法设立的政府性基金、涉企行政事业性收费、涉企保证金和实行政府定价、政府指导价的经营服务性收费实行目录清单管理，明确收费项目、收费主体、收费对象、收费范围、收费依据、收费标准等", .audience "向社会", "公开"⟩
theorem rule_eea03cf3f952_12 (e : Evidence) :
    review check_eea03cf3f952_12 e = .met ↔ fulfilled check_eea03cf3f952_12 e :=
  met_iff check_eea03cf3f952_12 e
example : tests check_eea03cf3f952_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十八条（节选）　国家机关制定、修改与企业生产经营活动密切相关的地方性法规、政府规章和规范性文件，应当广泛征求企业、企业经营者、企业联合会、企业家协会、行业协会、商会的意见，并对意见采纳情况予以反馈。
并列行为核对
-/
def check_eea03cf3f952_18 : Rule := ⟨"国家机关制定、修改与企业生产经营活动密切相关的地方性法规、政府规章和规范性文件，", "广泛征求企业、企业经营者、企业联合会、企业家协会、行业协会、商会的意见", .none, "对意见采纳情况予以反馈"⟩
theorem rule_eea03cf3f952_18 (e : Evidence) :
    review check_eea03cf3f952_18 e = .met ↔ fulfilled check_eea03cf3f952_18 e :=
  met_iff check_eea03cf3f952_18 e
example : tests check_eea03cf3f952_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第二十条（节选）　住房租赁企业与承租人订立住房租赁合同前，应当查验承租人身份证明材料，如实说明房屋状况，并将可能影响房屋使用的因素和安全使用事项书面告知承租人。
并列行为核对
-/
def check_6d3113ccfabc_20 : Rule := ⟨"住房租赁企业与承租人订立住房租赁合同前，", "查验承租人身份证明材料，如实说明房屋状况", .none, "将可能影响房屋使用的因素和安全使用事项书面告知承租人"⟩
theorem rule_6d3113ccfabc_20 (e : Evidence) :
    review check_6d3113ccfabc_20 e = .met ↔ fulfilled check_6d3113ccfabc_20 e :=
  met_iff check_6d3113ccfabc_20 e
example : tests check_6d3113ccfabc_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十七条（节选）　企业在科技成果转化中形成的无形资产，应当列入企业资产总额并纳入企业考核目标体系。
并列行为核对
-/
def check_ce65f8a77d3f_27 : Rule := ⟨"企业在科技成果转化中形成的无形资产，", "列入企业资产总额", .none, "纳入企业考核目标体系"⟩
theorem rule_ce65f8a77d3f_27 (e : Evidence) :
    review check_ce65f8a77d3f_27 e = .met ↔ fulfilled check_ce65f8a77d3f_27 e :=
  met_iff check_ce65f8a77d3f_27 e
example : tests check_ce65f8a77d3f_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第六条（节选）　市人民政府有关部门、革命老区所在地的区人民政府有关部门应当根据本行政区域内的革命老区发展规划，将革命老区的产业发展、基础设施、村镇建设、生态保护、公共服务、民生改善等内容纳入各专项规划并组织实施。
并列行为核对
-/
def check_c3fad2fc045b_6 : Rule := ⟨"市人民政府有关部门、革命老区所在地的区人民政府有关部门", "根据本行政区域内的革命老区发展规划，将革命老区的产业发展、基础设施、村镇建设、生态保护、公共服务、民生改善等内容纳入各专项规划", .none, "组织实施"⟩
theorem rule_c3fad2fc045b_6 (e : Evidence) :
    review check_c3fad2fc045b_6 e = .met ↔ fulfilled check_c3fad2fc045b_6 e :=
  met_iff check_c3fad2fc045b_6 e
example : tests check_c3fad2fc045b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十三条（节选）　学校的体育场地在法定节假日和寒、暑假期间应当向学生免费开放，并公布开放时间；
并列行为核对
-/
def check_bb68b8c52b37_23 : Rule := ⟨"学校的体育场地在法定节假日和寒、暑假期间", "向学生免费开放", .none, "公布开放时间"⟩
theorem rule_bb68b8c52b37_23 (e : Evidence) :
    review check_bb68b8c52b37_23 e = .met ↔ fulfilled check_bb68b8c52b37_23 e :=
  met_iff check_bb68b8c52b37_23 e
example : tests check_bb68b8c52b37_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十四条（节选）　为老年人提供公共服务时，应当充分尊重老年人的习惯，保留并完善人工咨询、现金支付等传统服务方式。
并列行为核对
-/
def check_44df46b30abd_14 : Rule := ⟨"为老年人提供公共服务时，", "充分尊重老年人的习惯，保留", .none, "完善人工咨询、现金支付等传统服务方式"⟩
theorem rule_44df46b30abd_14 (e : Evidence) :
    review check_44df46b30abd_14 e = .met ↔ fulfilled check_44df46b30abd_14 e :=
  met_iff check_44df46b30abd_14 e
example : tests check_44df46b30abd_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第四条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当加强对本行政区域内历史文化风貌街区和优秀历史建筑保护工作的领导，将其纳入国民经济和社会发展规划，并将保护资金纳入年度财政预算，
并列行为核对
-/
def check_a8199ea501d2_4 : Rule := ⟨"市、区人民政府（包括开发区、风景区、化工区管委会，下同）", "加强对本行政区域内历史文化风貌街区和优秀历史建筑保护工作的领导，将其纳入国民经济和社会发展规划", .none, "将保护资金纳入年度财政预算"⟩
theorem rule_a8199ea501d2_4 (e : Evidence) :
    review check_a8199ea501d2_4 e = .met ↔ fulfilled check_a8199ea501d2_4 e :=
  met_iff check_a8199ea501d2_4 e
example : tests check_a8199ea501d2_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十八条（节选）　历史文化风貌街区的保护，应当保持和延续其历史风貌、传统格局、街巷肌理、空间尺度，保护与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性，并逐步降低人口密度，
并列行为核对
-/
def check_a8199ea501d2_18 : Rule := ⟨"历史文化风貌街区的保护，", "保持和延续其历史风貌、传统格局、街巷肌理、空间尺度，保护与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性", .none, "逐步降低人口密度"⟩
theorem rule_a8199ea501d2_18 (e : Evidence) :
    review check_a8199ea501d2_18 e = .met ↔ fulfilled check_a8199ea501d2_18 e :=
  met_iff check_a8199ea501d2_18 e
example : tests check_a8199ea501d2_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十九条（节选）　城市总体规划、分区规划、街道和镇总体规划的组织编制单位，应当组织有关部门和专家定期对规划实施情况进行评估，采取多种方式征求公众意见，并按照国家、省的规定向市、区人民代表大会常务委员会和原审批机关等国家机关提出评估报告。
并列行为核对
-/
def check_052e8e0f0cf3_29 : Rule := ⟨"城市总体规划、分区规划、街道和镇总体规划的组织编制单位，", "组织有关部门和专家定期对规划实施情况进行评估，采取多种方式征求公众意见", .none, "按照国家、省的规定向市、区人民代表大会常务委员会和原审批机关等国家机关提出评估报告"⟩
theorem rule_052e8e0f0cf3_29 (e : Evidence) :
    review check_052e8e0f0cf3_29 e = .met ↔ fulfilled check_052e8e0f0cf3_29 e :=
  met_iff check_052e8e0f0cf3_29 e
example : tests check_052e8e0f0cf3_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第九条（节选）　对新开辟的线路、经营权期限届满的线路以及其他原因需要重新确定经营者的线路，市城市公共客运交通管理机构应当通过招标等公开方式确定经营者,并向社会公布结果。
并列公开核对
-/
def check_1af9c50b099a_9 : Rule := ⟨"对新开辟的线路、经营权期限届满的线路以及其他原因需要重新确定经营者的线路，市城市公共客运交通管理机构", "通过招标等公开方式确定经营者,", .audience "向社会", "公布结果"⟩
theorem rule_1af9c50b099a_9 (e : Evidence) :
    review check_1af9c50b099a_9 e = .met ↔ fulfilled check_1af9c50b099a_9 e :=
  met_iff check_1af9c50b099a_9 e
example : tests check_1af9c50b099a_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三十三条（节选）　组织者、活动参加者应当服从公园管理机构管理，在确定的区域和时间内开展活动，并遵守噪声污染防治及安全管理规定。
并列行为核对
-/
def check_2312fd1bb6b7_33 : Rule := ⟨"组织者、活动参加者", "服从公园管理机构管理，在确定的区域和时间内开展活动", .none, "遵守噪声污染防治及安全管理规定"⟩
theorem rule_2312fd1bb6b7_33 (e : Evidence) :
    review check_2312fd1bb6b7_33 e = .met ↔ fulfilled check_2312fd1bb6b7_33 e :=
  met_iff check_2312fd1bb6b7_33 e
example : tests check_2312fd1bb6b7_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十四条（节选）　市、区人民政府及城市综合管理各部门应当将部门职责范围、管理规范、执法依据、执法程序、处罚标准等信息向社会公开，方便群众办事和查询，并接受社会监督。
并列行为核对
-/
def check_3af3303b7a9b_44 : Rule := ⟨"市、区人民政府及城市综合管理各部门", "将部门职责范围、管理规范、执法依据、执法程序、处罚标准等信息向社会公开，方便群众办事和查询", .none, "接受社会监督"⟩
theorem rule_3af3303b7a9b_44 (e : Evidence) :
    review check_3af3303b7a9b_44 e = .met ↔ fulfilled check_3af3303b7a9b_44 e :=
  met_iff check_3af3303b7a9b_44 e
example : tests check_3af3303b7a9b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十一条（节选）　市水行政主管部门应当制定水平衡测试的具体实施办法并予以公布。
并列行为核对
-/
def check_6282b8a740fe_11 : Rule := ⟨"市水行政主管部门", "制定水平衡测试的具体实施办法", .none, "予以公布"⟩
theorem rule_6282b8a740fe_11 (e : Evidence) :
    review check_6282b8a740fe_11 e = .met ↔ fulfilled check_6282b8a740fe_11 e :=
  met_iff check_6282b8a740fe_11 e
example : tests check_6282b8a740fe_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十条（节选）　非居民用水户取用地下水和地表水应当经过科学论证，并依法办理取水许可手续，
并列依据核对
-/
def check_6282b8a740fe_20 : Rule := ⟨"非居民用水户取用地下水和地表水", "经过科学论证", .legalBasis "依法", "办理取水许可手续"⟩
theorem rule_6282b8a740fe_20 (e : Evidence) :
    review check_6282b8a740fe_20 e = .met ↔ fulfilled check_6282b8a740fe_20 e :=
  met_iff check_6282b8a740fe_20 e
example : tests check_6282b8a740fe_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第九条（节选）　市、区人民政府应当安排专门的基本生态控制线保护资金，并纳入同级财政预算，
并列行为核对
-/
def check_2d0221cc7fc0_9 : Rule := ⟨"市、区人民政府", "安排专门的基本生态控制线保护资金", .none, "纳入同级财政预算"⟩
theorem rule_2d0221cc7fc0_9 (e : Evidence) :
    review check_2d0221cc7fc0_9 e = .met ↔ fulfilled check_2d0221cc7fc0_9 e :=
  met_iff check_2d0221cc7fc0_9 e
example : tests check_2d0221cc7fc0_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十三条（节选）　确定整改的既有项目，由区人民政府组织相关部门根据项目实际情况提出整改要求，项目业主应当按照整改要求制订整改方案，并组织专家进行论证，
并列行为核对
-/
def check_2d0221cc7fc0_33 : Rule := ⟨"确定整改的既有项目，由区人民政府组织相关部门根据项目实际情况提出整改要求，项目业主", "按照整改要求制订整改方案", .none, "组织专家进行论证"⟩
theorem rule_2d0221cc7fc0_33 (e : Evidence) :
    review check_2d0221cc7fc0_33 e = .met ↔ fulfilled check_2d0221cc7fc0_33 e :=
  met_iff check_2d0221cc7fc0_33 e
example : tests check_2d0221cc7fc0_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十四条（节选）　确定改变用途的既有项目，项目业主应当按照项目准入要求，转型为都市农业、生态旅游等与生态保护相适应的项目，并依法办理相关手续。
并列依据核对
-/
def check_2d0221cc7fc0_34 : Rule := ⟨"确定改变用途的既有项目，项目业主", "按照项目准入要求，转型为都市农业、生态旅游等与生态保护相适应的项目", .legalBasis "依法", "办理相关手续"⟩
theorem rule_2d0221cc7fc0_34 (e : Evidence) :
    review check_2d0221cc7fc0_34 e = .met ↔ fulfilled check_2d0221cc7fc0_34 e :=
  met_iff check_2d0221cc7fc0_34 e
example : tests check_2d0221cc7fc0_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十三条（节选）　市、区总工会经审会办理审计事项，需要地方国家审计机关、财政和税务部门及其他相关单位给予支持和协助的，相关部门和单位应当予以支持和协助，并提供相关资料。
并列行为核对
-/
def check_c6bac84f89d1_43 : Rule := ⟨"市、区总工会经审会办理审计事项，需要地方国家审计机关、财政和税务部门及其他相关单位给予支持和协助的，相关部门和单位", "予以支持和协助", .none, "提供相关资料"⟩
theorem rule_c6bac84f89d1_43 (e : Evidence) :
    review check_c6bac84f89d1_43 e = .met ↔ fulfilled check_c6bac84f89d1_43 e :=
  met_iff check_c6bac84f89d1_43 e
example : tests check_c6bac84f89d1_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十九条（节选）　工会应当代表职工与企业和实行企业化管理的事业单位就涉及劳动用工、劳动报酬、工作时间、休息休假、保险福利、劳动安全与卫生、奖惩、裁员、职工培训和住房公积金等重大事项进行平等协商，签订集体合同和工资协议，并监督履行。
并列行为核对
-/
def check_045fd4103b9f_19 : Rule := ⟨"工会", "代表职工与企业和实行企业化管理的事业单位就涉及劳动用工、劳动报酬、工作时间、休息休假、保险福利、劳动安全与卫生、奖惩、裁员、职工培训和住房公积金等重大事项进行平等协商，签订集体合同和工资协议", .none, "监督履行"⟩
theorem rule_045fd4103b9f_19 (e : Evidence) :
    review check_045fd4103b9f_19 e = .met ↔ fulfilled check_045fd4103b9f_19 e :=
  met_iff check_045fd4103b9f_19 e
example : tests check_045fd4103b9f_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第二十四条（节选）　本市景观灯光设置规划区域内的建筑物、构筑物、道路、广场、绿地等，应当设置景观灯光设施，并保持完好。
并列行为核对
-/
def check_9ac0f760eb03_24 : Rule := ⟨"本市景观灯光设置规划区域内的建筑物、构筑物、道路、广场、绿地等，", "设置景观灯光设施", .none, "保持完好"⟩
theorem rule_9ac0f760eb03_24 (e : Evidence) :
    review check_9ac0f760eb03_24 e = .met ↔ fulfilled check_9ac0f760eb03_24 e :=
  met_iff check_9ac0f760eb03_24 e
example : tests check_9ac0f760eb03_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十五条（节选）　水行政、林业等部门应当根据府澴河流域水环境保护的实际需要，在府澴河干支流和流域内湖泊、水库岸线保护范围内，加强水源涵养林、水土保持林等生态公益林的建设与保护，并逐步扩大生态公益林面积。
并列行为核对
-/
def check_adeab8e113c9_35 : Rule := ⟨"水行政、林业等部门", "根据府澴河流域水环境保护的实际需要，在府澴河干支流和流域内湖泊、水库岸线保护范围内，加强水源涵养林、水土保持林等生态公益林的建设与保护", .none, "逐步扩大生态公益林面积"⟩
theorem rule_adeab8e113c9_35 (e : Evidence) :
    review check_adeab8e113c9_35 e = .met ↔ fulfilled check_adeab8e113c9_35 e :=
  met_iff check_adeab8e113c9_35 e
example : tests check_adeab8e113c9_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十二条（节选）　志愿服务经费的筹集、管理和使用应当向社会公开，并依法接受有关部门、志愿者、捐赠者、资助者和社会的监督。
并列依据核对
-/
def check_365b5dc7a592_32 : Rule := ⟨"志愿服务经费的筹集、管理和使用", "向社会公开", .legalBasis "依法", "接受有关部门、志愿者、捐赠者、资助者和社会的监督"⟩
theorem rule_365b5dc7a592_32 (e : Evidence) :
    review check_365b5dc7a592_32 e = .met ↔ fulfilled check_365b5dc7a592_32 e :=
  met_iff check_365b5dc7a592_32 e
example : tests check_365b5dc7a592_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十一条（节选）　物业服务企业发现在物业管理区域内有违法建设的，应当予以劝阻，立即报告街道办事处、乡镇人民政府，并配合做好调查取证、执法等工作。
并列行为核对
-/
def check_382b34c31b66_11 : Rule := ⟨"物业服务企业发现在物业管理区域内有违法建设的，", "予以劝阻，立即报告街道办事处、乡镇人民政府", .none, "配合做好调查取证、执法等工作"⟩
theorem rule_382b34c31b66_11 (e : Evidence) :
    review check_382b34c31b66_11 e = .met ↔ fulfilled check_382b34c31b66_11 e :=
  met_iff check_382b34c31b66_11 e
example : tests check_382b34c31b66_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第七条（节选）　审计机关应当按照全面审计、突出重点、合理安排、确保质量的原则，根据本级人民政府和上级审计机关的要求，编制政府投资项目年度审计计划和年度审计指导计划，并书面告知有关部门。
并列方式核对
-/
def check_d6ecd238b10b_7 : Rule := ⟨"审计机关", "按照全面审计、突出重点、合理安排、确保质量的原则，根据本级人民政府和上级审计机关的要求，编制政府投资项目年度审计计划和年度审计指导计划", .form "书面", "告知有关部门"⟩
theorem rule_d6ecd238b10b_7 (e : Evidence) :
    review check_d6ecd238b10b_7 e = .met ↔ fulfilled check_d6ecd238b10b_7 e :=
  met_iff check_d6ecd238b10b_7 e
example : tests check_d6ecd238b10b_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十五条（节选）　被审计单位和与政府投资项目直接有关的代建、勘察、设计、施工、监理、咨询、招标代理、采购、供货等单位，应当按照审计机关规定的时限和要求，向审计机关提供与审计内容相关的全部资料，并保证资料的真实性。
并列行为核对
-/
def check_d6ecd238b10b_15 : Rule := ⟨"被审计单位和与政府投资项目直接有关的代建、勘察、设计、施工、监理、咨询、招标代理、采购、供货等单位，", "按照审计机关规定的时限和要求，向审计机关提供与审计内容相关的全部资料", .none, "保证资料的真实性"⟩
theorem rule_d6ecd238b10b_15 (e : Evidence) :
    review check_d6ecd238b10b_15 e = .met ↔ fulfilled check_d6ecd238b10b_15 e :=
  met_iff check_d6ecd238b10b_15 e
example : tests check_d6ecd238b10b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十条（节选）　智能网联汽车应当按照有关规定具备记录、存储及在线监控车辆状态等功能，并设置显著标志标识，
并列行为核对
-/
def check_b436d893e56e_30 : Rule := ⟨"智能网联汽车", "按照有关规定具备记录、存储及在线监控车辆状态等功能", .none, "设置显著标志标识"⟩
theorem rule_b436d893e56e_30 (e : Evidence) :
    review check_b436d893e56e_30 e = .met ↔ fulfilled check_b436d893e56e_30 e :=
  met_iff check_b436d893e56e_30 e
example : tests check_b436d893e56e_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十二条（节选）　市、区人民政府应当组织相关部门和单位，根据本级气象灾害防御规划，制订并完善本辖区的气象灾害防御应急预案，
并列行为核对
-/
def check_319b0441d5e1_12 : Rule := ⟨"市、区人民政府", "组织相关部门和单位，根据本级气象灾害防御规划，制订", .none, "完善本辖区的气象灾害防御应急预案"⟩
theorem rule_319b0441d5e1_12 (e : Evidence) :
    review check_319b0441d5e1_12 e = .met ↔ fulfilled check_319b0441d5e1_12 e :=
  met_iff check_319b0441d5e1_12 e
example : tests check_319b0441d5e1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十二条（节选）　经依法批准开山采石的，应当采取先进生产工艺，提高石材利用率，并设立弃渣场，
并列行为核对
-/
def check_e86d94a9dbed_12 : Rule := ⟨"经依法批准开山采石的，", "采取先进生产工艺，提高石材利用率", .none, "设立弃渣场"⟩
theorem rule_e86d94a9dbed_12 (e : Evidence) :
    review check_e86d94a9dbed_12 e = .met ↔ fulfilled check_e86d94a9dbed_12 e :=
  met_iff check_e86d94a9dbed_12 e
example : tests check_e86d94a9dbed_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十四条（节选）　有水土流失防治任务的开发建设项目，开发建设单位应当设立专项监测点对水土流失状况进行监测，并定期向水行政部门报告监测结果。
并列时效核对
-/
def check_e86d94a9dbed_24 : Rule := ⟨"有水土流失防治任务的开发建设项目，开发建设单位", "设立专项监测点对水土流失状况进行监测", .timing "定期", "向水行政部门报告监测结果"⟩
theorem rule_e86d94a9dbed_24 (e : Evidence) :
    review check_e86d94a9dbed_24 e = .met ↔ fulfilled check_e86d94a9dbed_24 e :=
  met_iff check_e86d94a9dbed_24 e
example : tests check_e86d94a9dbed_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十六条（节选）　从事燃气燃烧器具安装维修的企业，应当符合国家规定的条件，并依法取得由市燃气主管部门核发的资质证书。
并列依据核对
-/
def check_6d4f35d209c5_26 : Rule := ⟨"从事燃气燃烧器具安装维修的企业，", "符合国家规定的条件", .legalBasis "依法", "取得由市燃气主管部门核发的资质证书"⟩
theorem rule_6d4f35d209c5_26 (e : Evidence) :
    review check_6d4f35d209c5_26 e = .met ↔ fulfilled check_6d4f35d209c5_26 e :=
  met_iff check_6d4f35d209c5_26 e
example : tests check_6d4f35d209c5_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十七条（节选）　燃气燃烧器具安装维修企业聘用的安装维修人员，应当按照国家规定取得燃气燃烧器具安装维修岗位证书，并遵守国家有关执业的规定。
并列行为核对
-/
def check_6d4f35d209c5_27 : Rule := ⟨"燃气燃烧器具安装维修企业聘用的安装维修人员，", "按照国家规定取得燃气燃烧器具安装维修岗位证书", .none, "遵守国家有关执业的规定"⟩
theorem rule_6d4f35d209c5_27 (e : Evidence) :
    review check_6d4f35d209c5_27 e = .met ↔ fulfilled check_6d4f35d209c5_27 e :=
  met_iff check_6d4f35d209c5_27 e
example : tests check_6d4f35d209c5_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十四条（节选）　燃气经营者改动市政燃气设施，应当根据燃气发展规划制订改动方案，并依法报经燃气主管部门批准。
并列依据核对
-/
def check_6d4f35d209c5_34 : Rule := ⟨"燃气经营者改动市政燃气设施，", "根据燃气发展规划制订改动方案", .legalBasis "依法", "报经燃气主管部门批准"⟩
theorem rule_6d4f35d209c5_34 (e : Evidence) :
    review check_6d4f35d209c5_34 e = .met ↔ fulfilled check_6d4f35d209c5_34 e :=
  met_iff check_6d4f35d209c5_34 e
example : tests check_6d4f35d209c5_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十四条（节选）　市、区人民政府应当建立戒毒就业帮扶场所，并鼓励和支持社会力量依法开办公益性就业帮扶场所，
并列行为核对
-/
def check_88dc54c14d2b_44 : Rule := ⟨"市、区人民政府", "建立戒毒就业帮扶场所", .none, "鼓励和支持社会力量依法开办公益性就业帮扶场所"⟩
theorem rule_88dc54c14d2b_44 (e : Evidence) :
    review check_88dc54c14d2b_44 e = .met ↔ fulfilled check_88dc54c14d2b_44 e :=
  met_iff check_88dc54c14d2b_44 e
example : tests check_88dc54c14d2b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第五条（节选）　市人民政府编制本市国民经济和社会发展规划，应当体现科技创新促进的要求，并将高新技术产业发展、科学技术基础设施建设、重大科学技术项目等作为规划的重要内容。
并列行为核对
-/
def check_7255433f243b_5 : Rule := ⟨"市人民政府编制本市国民经济和社会发展规划，", "体现科技创新促进的要求", .none, "将高新技术产业发展、科学技术基础设施建设、重大科学技术项目等作为规划的重要内容"⟩
theorem rule_7255433f243b_5 (e : Evidence) :
    review check_7255433f243b_5 e = .met ↔ fulfilled check_7255433f243b_5 e :=
  met_iff check_7255433f243b_5 e
example : tests check_7255433f243b_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十二条（节选）　见义勇为社会组织的资金应当专款专用，并设立专门帐户，
并列行为核对
-/
def check_1de8a7f27c28_32 : Rule := ⟨"见义勇为社会组织的资金", "专款专用", .none, "设立专门帐户"⟩
theorem rule_1de8a7f27c28_32 (e : Evidence) :
    review check_1de8a7f27c28_32 e = .met ↔ fulfilled check_1de8a7f27c28_32 e :=
  met_iff check_1de8a7f27c28_32 e
example : tests check_1de8a7f27c28_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十六条（节选）　轨道交通运行过程中发生故障且无法及时恢复正常的，轨道交通运营单位应当组织乘客疏散和换乘，及时向社会公布，并报市交通运输主管部门协调。
并列行为核对
-/
def check_172e9ad8f38b_36 : Rule := ⟨"轨道交通运行过程中发生故障且无法及时恢复正常的，轨道交通运营单位", "组织乘客疏散和换乘，及时向社会公布", .none, "报市交通运输主管部门协调"⟩
theorem rule_172e9ad8f38b_36 (e : Evidence) :
    review check_172e9ad8f38b_36 e = .met ↔ fulfilled check_172e9ad8f38b_36 e :=
  met_iff check_172e9ad8f38b_36 e
example : tests check_172e9ad8f38b_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十九条（节选）　在轨道交通列车、车站内拍摄影视剧、广告、宣传片等，应当征得轨道交通运营单位的同意，并遵守相关法律、法规的规定。
并列行为核对
-/
def check_172e9ad8f38b_39 : Rule := ⟨"在轨道交通列车、车站内拍摄影视剧、广告、宣传片等，", "征得轨道交通运营单位的同意", .none, "遵守相关法律、法规的规定"⟩
theorem rule_172e9ad8f38b_39 (e : Evidence) :
    review check_172e9ad8f38b_39 e = .met ↔ fulfilled check_172e9ad8f38b_39 e :=
  met_iff check_172e9ad8f38b_39 e
example : tests check_172e9ad8f38b_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第七条（节选）　单位应当把预防职务犯罪列入工作计划和廉政建设责任制，与其他工作目标一并实行年度考核。
并列行为核对
-/
def check_2017ff9a155f_7 : Rule := ⟨"单位", "把预防职务犯罪列入工作计划和廉政建设责任制，与其他工作目标一", .none, "实行年度考核"⟩
theorem rule_2017ff9a155f_7 (e : Evidence) :
    review check_2017ff9a155f_7 e = .met ↔ fulfilled check_2017ff9a155f_7 e :=
  met_iff check_2017ff9a155f_7 e
example : tests check_2017ff9a155f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
