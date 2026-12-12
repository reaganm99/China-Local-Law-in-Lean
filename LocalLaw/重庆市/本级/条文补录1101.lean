import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第九条（节选）　区域管理机构应当明确专门工作机构加强工作协调和督促检查，统筹推进管辖区域自贸试验区建设。
并列两项任务
-/
def check_13bb0ee18277_9 : Rule := ⟨"区域管理机构", "明确专门工作机构加强工作协调和督促检查", "统筹推进管辖区域自贸试验区建设", []⟩
theorem rule_13bb0ee18277_9 (x : Record) :
    review check_13bb0ee18277_9 x = .missing ↔ gap check_13bb0ee18277_9 x :=
  missing_iff check_13bb0ee18277_9 x
example : tests check_13bb0ee18277_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十条（节选）　专利管理部门应当鼓励和支持企业事业单位建立完善专利管理服务制度，提升专利管理服务水平。
并列两项任务
-/
def check_c490ba76abd3_10 : Rule := ⟨"专利管理部门", "鼓励和支持企业事业单位建立完善专利管理服务制度", "提升专利管理服务水平", []⟩
theorem rule_c490ba76abd3_10 (x : Record) :
    review check_c490ba76abd3_10 x = .missing ↔ gap check_c490ba76abd3_10 x :=
  missing_iff check_c490ba76abd3_10 x
example : tests check_c490ba76abd3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十六条（节选）　市、区县（自治县）人民政府及其有关部门应当采取资助、奖补等方式促进专利技术产业化，培育专利密集型产业。
并列两项任务
-/
def check_c490ba76abd3_16 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "采取资助、奖补等方式促进专利技术产业化", "培育专利密集型产业", []⟩
theorem rule_c490ba76abd3_16 (x : Record) :
    review check_c490ba76abd3_16 x = .missing ↔ gap check_c490ba76abd3_16 x :=
  missing_iff check_c490ba76abd3_16 x
example : tests check_c490ba76abd3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十九条（节选）　市、区县（自治县）人民政府应当建立健全专利公共服务体系，加强专利公共服务能力建设，提供一站式专利检索、咨询、申请、预审、维权等公共服务。
并列三项任务
-/
def check_c490ba76abd3_29 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全专利公共服务体系", "加强专利公共服务能力建设", ["提供一站式专利检索、咨询、申请、预审、维权等公共服务"]⟩
theorem rule_c490ba76abd3_29 (x : Record) :
    review check_c490ba76abd3_29 x = .missing ↔ gap check_c490ba76abd3_29 x :=
  missing_iff check_c490ba76abd3_29 x
example : tests check_c490ba76abd3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三十六条（节选）　市、区县（自治县）人民政府应当鼓励、引导企业开展专利预警工作，支持行业协会、专利服务机构在专利预警方面为政府决策和企业发展提供服务，维护产业安全，提高企业应对专利纠纷的能力。
并列四项任务
-/
def check_c490ba76abd3_36 : Rule := ⟨"市、区县（自治县）人民政府", "鼓励、引导企业开展专利预警工作", "支持行业协会、专利服务机构在专利预警方面为政府决策和企业发展提供服务", ["维护产业安全", "提高企业应对专利纠纷的能力"]⟩
theorem rule_c490ba76abd3_36 (x : Record) :
    review check_c490ba76abd3_36 x = .missing ↔ gap check_c490ba76abd3_36 x :=
  missing_iff check_c490ba76abd3_36 x
example : tests check_c490ba76abd3_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十二条（节选）　市、区县（自治县）中医药主管部门应当整合中西医资源，推广应用中医药适宜技术，支持综合医院、专科医院、妇幼保健机构建立中西医联合会诊制度，促进中西医融合发展。
并列四项任务
-/
def check_d630eb2dfddc_12 : Rule := ⟨"市、区县（自治县）中医药主管部门", "整合中西医资源", "推广应用中医药适宜技术", ["支持综合医院、专科医院、妇幼保健机构建立中西医联合会诊制度", "促进中西医融合发展"]⟩
theorem rule_d630eb2dfddc_12 (x : Record) :
    review check_d630eb2dfddc_12 x = .missing ↔ gap check_d630eb2dfddc_12 x :=
  missing_iff check_d630eb2dfddc_12 x
example : tests check_d630eb2dfddc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十四条（节选）　政府举办的二级以上中医医疗机构应当设置治未病科、老年病科、康复科，开展相应的中医药服务。
并列两项任务
-/
def check_d630eb2dfddc_14 : Rule := ⟨"政府举办的二级以上中医医疗机构", "设置治未病科、老年病科、康复科", "开展相应的中医药服务", []⟩
theorem rule_d630eb2dfddc_14 (x : Record) :
    review check_d630eb2dfddc_14 x = .missing ↔ gap check_d630eb2dfddc_14 x :=
  missing_iff check_d630eb2dfddc_14 x
example : tests check_d630eb2dfddc_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十七条（节选）　农业农村、林业等部门应当支持本行政区域道地中药材品种选育和生产，推进渝产中药材规范化种植养殖，支持中药材生产基地建设，培育和保护渝产中药材知名品牌，推动渝产中药材品种申报国家地理标志。
并列五项任务
-/
def check_d630eb2dfddc_27 : Rule := ⟨"农业农村、林业等部门", "支持本行政区域道地中药材品种选育和生产", "推进渝产中药材规范化种植养殖", ["支持中药材生产基地建设", "培育和保护渝产中药材知名品牌", "推动渝产中药材品种申报国家地理标志"]⟩
theorem rule_d630eb2dfddc_27 (x : Record) :
    review check_d630eb2dfddc_27 x = .missing ↔ gap check_d630eb2dfddc_27 x :=
  missing_iff check_d630eb2dfddc_27 x
example : tests check_d630eb2dfddc_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十七条（节选）　市、区县（自治县）人民政府应当加大中医药科学研究投入和对科研项目、科技人才、科技平台的支持，推动中医药科学技术进步与创新。
并列两项任务
-/
def check_d630eb2dfddc_47 : Rule := ⟨"市、区县（自治县）人民政府", "加大中医药科学研究投入和对科研项目、科技人才、科技平台的支持", "推动中医药科学技术进步与创新", []⟩
theorem rule_d630eb2dfddc_47 (x : Record) :
    review check_d630eb2dfddc_47 x = .missing ↔ gap check_d630eb2dfddc_47 x :=
  missing_iff check_d630eb2dfddc_47 x
example : tests check_d630eb2dfddc_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第七条（节选）　市、区县（自治县）人民政府应当采取措施，鼓励、引导中小企业向专业化、精细化、特色化、创新型（以下简称专精特新）发展，支持中小企业积极融入和服务国家重大发展战略。
并列三项任务
-/
def check_01a011b1d5d0_7 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施", "鼓励、引导中小企业向专业化、精细化、特色化、创新型（以下简称专精特新）发展", ["支持中小企业积极融入和服务国家重大发展战略"]⟩
theorem rule_01a011b1d5d0_7 (x : Record) :
    review check_01a011b1d5d0_7 x = .missing ↔ gap check_01a011b1d5d0_7 x :=
  missing_iff check_01a011b1d5d0_7 x
example : tests check_01a011b1d5d0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第八条（节选）　市、区县（自治县）人民政府及有关部门应当推动跨区域协作机制建设，探索中小企业协同创新、认证认可及标准计量互认、公共服务共建共享、数据资源开放利用等协同发展模式。
并列两项任务
-/
def check_01a011b1d5d0_8 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "推动跨区域协作机制建设", "探索中小企业协同创新、认证认可及标准计量互认、公共服务共建共享、数据资源开放利用等协同发展模式", []⟩
theorem rule_01a011b1d5d0_8 (x : Record) :
    review check_01a011b1d5d0_8 x = .missing ↔ gap check_01a011b1d5d0_8 x :=
  missing_iff check_01a011b1d5d0_8 x
example : tests check_01a011b1d5d0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十三条（节选）　市财政、发展改革等部门应当编制涉企行政事业性收费目录、政府性基金目录、政府定价的经营服务性收费目录清单并向社会公布，落实国家对中小企业政府性基金、行政事业性收费减免等优惠政策。
并列两项任务
-/
def check_01a011b1d5d0_13 : Rule := ⟨"市财政、发展改革等部门", "编制涉企行政事业性收费目录、政府性基金目录、政府定价的经营服务性收费目录清单并向社会公布", "落实国家对中小企业政府性基金、行政事业性收费减免等优惠政策", []⟩
theorem rule_01a011b1d5d0_13 (x : Record) :
    review check_01a011b1d5d0_13 x = .missing ↔ gap check_01a011b1d5d0_13 x :=
  missing_iff check_01a011b1d5d0_13 x
example : tests check_01a011b1d5d0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当建立健全政府、金融机构、中小企业三方常态化对接机制和金融服务快速响应机制，协调解决中小企业融资问题。
并列两项任务
-/
def check_01a011b1d5d0_15 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全政府、金融机构、中小企业三方常态化对接机制和金融服务快速响应机制", "协调解决中小企业融资问题", []⟩
theorem rule_01a011b1d5d0_15 (x : Record) :
    review check_01a011b1d5d0_15 x = .missing ↔ gap check_01a011b1d5d0_15 x :=
  missing_iff check_01a011b1d5d0_15 x
example : tests check_01a011b1d5d0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十九条（节选）　市、区县（自治县）人民政府及有关部门应当发挥区域性股权市场基础平台作用，开展中小企业上市梯度培育。
并列两项任务
-/
def check_01a011b1d5d0_19 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "发挥区域性股权市场基础平台作用", "开展中小企业上市梯度培育", []⟩
theorem rule_01a011b1d5d0_19 (x : Record) :
    review check_01a011b1d5d0_19 x = .missing ↔ gap check_01a011b1d5d0_19 x :=
  missing_iff check_01a011b1d5d0_19 x
example : tests check_01a011b1d5d0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十三条（节选）　市、区县（自治县）人民政府及有关部门应当制定和完善鼓励创业的政策措施，改善创业环境，支持自然人、法人和非法人组织依法投资创办中小企业。
并列三项任务
-/
def check_01a011b1d5d0_23 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "制定和完善鼓励创业的政策措施", "改善创业环境", ["支持自然人、法人和非法人组织依法投资创办中小企业"]⟩
theorem rule_01a011b1d5d0_23 (x : Record) :
    review check_01a011b1d5d0_23 x = .missing ↔ gap check_01a011b1d5d0_23 x :=
  missing_iff check_01a011b1d5d0_23 x
example : tests check_01a011b1d5d0_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及有关部门应当引导和支持中小企业加大创新投入，开展技术、产品、管理模式、商业模式等创新。
并列两项任务
-/
def check_01a011b1d5d0_27 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "引导和支持中小企业加大创新投入", "开展技术、产品、管理模式、商业模式等创新", []⟩
theorem rule_01a011b1d5d0_27 (x : Record) :
    review check_01a011b1d5d0_27 x = .missing ↔ gap check_01a011b1d5d0_27 x :=
  missing_iff check_01a011b1d5d0_27 x
example : tests check_01a011b1d5d0_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十九条（节选）　市经济信息、教育、科技等部门应当组织本市中小企业、高等学校和科研机构开展产学研用项目交流合作，提高中小企业科技服务能级和科技成果转移转化水平。
并列两项任务
-/
def check_01a011b1d5d0_29 : Rule := ⟨"市经济信息、教育、科技等部门", "组织本市中小企业、高等学校和科研机构开展产学研用项目交流合作", "提高中小企业科技服务能级和科技成果转移转化水平", []⟩
theorem rule_01a011b1d5d0_29 (x : Record) :
    review check_01a011b1d5d0_29 x = .missing ↔ gap check_01a011b1d5d0_29 x :=
  missing_iff check_01a011b1d5d0_29 x
example : tests check_01a011b1d5d0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十条（节选）　市、区县（自治县）人民政府及有关部门应当推广先进的质量管理方法，提高中小企业的质量管理能力；
并列两项任务
-/
def check_01a011b1d5d0_30 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "推广先进的质量管理方法", "提高中小企业的质量管理能力", []⟩
theorem rule_01a011b1d5d0_30 (x : Record) :
    review check_01a011b1d5d0_30 x = .missing ↔ gap check_01a011b1d5d0_30 x :=
  missing_iff check_01a011b1d5d0_30 x
example : tests check_01a011b1d5d0_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十一条（节选）　市知识产权部门应当加强对中小企业海外知识产权纠纷的应对指导，支持中小企业开展知识产权风险预测预警。
并列两项任务
-/
def check_01a011b1d5d0_51 : Rule := ⟨"市知识产权部门", "加强对中小企业海外知识产权纠纷的应对指导", "支持中小企业开展知识产权风险预测预警", []⟩
theorem rule_01a011b1d5d0_51 (x : Record) :
    review check_01a011b1d5d0_51 x = .missing ↔ gap check_01a011b1d5d0_51 x :=
  missing_iff check_01a011b1d5d0_51 x
example : tests check_01a011b1d5d0_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六条（节选）　市、区县（自治县）人民政府教育督导机构应当建立义务教育督导评估制度、督导结果公告制度和限期整改制度，加强对学校、同级人民政府有关部门和下一级人民政府执行义务教育法律法规、推进义务教育均衡发展和推进素质教育等工作的督导。
并列两项任务
-/
def check_309203bf7c3a_6 : Rule := ⟨"市、区县（自治县）人民政府教育督导机构", "建立义务教育督导评估制度、督导结果公告制度和限期整改制度", "加强对学校、同级人民政府有关部门和下一级人民政府执行义务教育法律法规、推进义务教育均衡发展和推进素质教育等工作的督导", []⟩
theorem rule_309203bf7c3a_6 (x : Record) :
    review check_309203bf7c3a_6 x = .missing ↔ gap check_309203bf7c3a_6 x :=
  missing_iff check_309203bf7c3a_6 x
example : tests check_309203bf7c3a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十六条（节选）　市、区县（自治县）人民政府应当制定和完善学生就学资助政策，保障家庭经济困难和残疾适龄儿童、少年等接受义务教育。
并列两项任务
-/
def check_309203bf7c3a_56 : Rule := ⟨"市、区县（自治县）人民政府", "制定和完善学生就学资助政策", "保障家庭经济困难和残疾适龄儿童、少年等接受义务教育", []⟩
theorem rule_309203bf7c3a_56 (x : Record) :
    review check_309203bf7c3a_56 x = .missing ↔ gap check_309203bf7c3a_56 x :=
  missing_iff check_309203bf7c3a_56 x
example : tests check_309203bf7c3a_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第九条（节选）　市、区县（自治县）人民政府应当采取巩固提升农村集体产权制度改革成果，探索建立农村集体资产监督管理服务体系，探索新型农村集体经济发展路径和建立完善农村产权流转交易统一市场平台等举措，落实农村改革重点任务。
并列四项任务
-/
def check_50f12768379e_9 : Rule := ⟨"市、区县（自治县）人民政府", "采取巩固提升农村集体产权制度改革成果", "探索建立农村集体资产监督管理服务体系", ["探索新型农村集体经济发展路径和建立完善农村产权流转交易统一市场平台等举措", "落实农村改革重点任务"]⟩
theorem rule_50f12768379e_9 (x : Record) :
    review check_50f12768379e_9 x = .missing ↔ gap check_50f12768379e_9 x :=
  missing_iff check_50f12768379e_9 x
example : tests check_50f12768379e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十条（节选）　市、区县（自治县）人民政府应当引导和支持发展智慧农业，整合信息资源，构建线上线下融合发展的综合服务信息平台，提升农业生产经营管理和教育、医疗、文化、卫生等公共信息服务水平，加大市场、科技、金融、就业培训等涉农信息服务提供力度。
并列五项任务
-/
def check_50f12768379e_20 : Rule := ⟨"市、区县（自治县）人民政府", "引导和支持发展智慧农业", "整合信息资源", ["构建线上线下融合发展的综合服务信息平台", "提升农业生产经营管理和教育、医疗、文化、卫生等公共信息服务水平", "加大市场、科技、金融、就业培训等涉农信息服务提供力度"]⟩
theorem rule_50f12768379e_20 (x : Record) :
    review check_50f12768379e_20 x = .missing ↔ gap check_50f12768379e_20 x :=
  missing_iff check_50f12768379e_20 x
example : tests check_50f12768379e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十一条（节选）　各级人民政府应当加强家庭农场培育，鼓励农民申办个体工商户、兴办企业，推进农民专业合作社质量提升；
并列三项任务
-/
def check_50f12768379e_21 : Rule := ⟨"各级人民政府", "加强家庭农场培育", "鼓励农民申办个体工商户、兴办企业", ["推进农民专业合作社质量提升"]⟩
theorem rule_50f12768379e_21 (x : Record) :
    review check_50f12768379e_21 x = .missing ↔ gap check_50f12768379e_21 x :=
  missing_iff check_50f12768379e_21 x
example : tests check_50f12768379e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十四条（节选）　市、区县（自治县）人民政府及其教育行政部门应当指导、支持高等学校、职业学校设置涉农相关专业，加大农村专业人才培养力度，鼓励高等学校、职业学校毕业生到农村就业创业。
并列三项任务
-/
def check_50f12768379e_24 : Rule := ⟨"市、区县（自治县）人民政府及其教育行政部门", "指导、支持高等学校、职业学校设置涉农相关专业", "加大农村专业人才培养力度", ["鼓励高等学校、职业学校毕业生到农村就业创业"]⟩
theorem rule_50f12768379e_24 (x : Record) :
    review check_50f12768379e_24 x = .missing ↔ gap check_50f12768379e_24 x :=
  missing_iff check_50f12768379e_24 x
example : tests check_50f12768379e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十八条（节选）　乡镇人民政府应当指导基层群众性自治组织引导村民依法制定村规民约，发挥村规民约的激励和约束作用。
并列两项任务
-/
def check_50f12768379e_28 : Rule := ⟨"乡镇人民政府", "指导基层群众性自治组织引导村民依法制定村规民约", "发挥村规民约的激励和约束作用", []⟩
theorem rule_50f12768379e_28 (x : Record) :
    review check_50f12768379e_28 x = .missing ↔ gap check_50f12768379e_28 x :=
  missing_iff check_50f12768379e_28 x
example : tests check_50f12768379e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十七条（节选）　市人民政府应当采取措施加强对革命老区、民族地区、乡村振兴重点帮扶区县实施乡村振兴战略的政策支持和工作指导，推动相关部门、区县（自治县）落实对口帮扶措施。
并列两项任务
-/
def check_50f12768379e_47 : Rule := ⟨"市人民政府", "采取措施加强对革命老区、民族地区、乡村振兴重点帮扶区县实施乡村振兴战略的政策支持和工作指导", "推动相关部门、区县（自治县）落实对口帮扶措施", []⟩
theorem rule_50f12768379e_47 (x : Record) :
    review check_50f12768379e_47 x = .missing ↔ gap check_50f12768379e_47 x :=
  missing_iff check_50f12768379e_47 x
example : tests check_50f12768379e_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十条（节选）　市、区县（自治县）人民政府应当明确乡村建设项目产权，建立健全乡村基础设施管护责任制度，明确管护主体，保障乡村基础设施长期稳定发挥作用。
并列四项任务
-/
def check_50f12768379e_50 : Rule := ⟨"市、区县（自治县）人民政府", "明确乡村建设项目产权", "建立健全乡村基础设施管护责任制度", ["明确管护主体", "保障乡村基础设施长期稳定发挥作用"]⟩
theorem rule_50f12768379e_50 (x : Record) :
    review check_50f12768379e_50 x = .missing ↔ gap check_50f12768379e_50 x :=
  missing_iff check_50f12768379e_50 x
example : tests check_50f12768379e_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十八条（节选）　市、区县（自治县）人民政府应当建立健全多层次、广覆盖、可持续的农村金融服务体系，健全涉农信息整合共享机制和贷款风险分担机制，推动建立农户信用体系。
并列三项任务
-/
def check_50f12768379e_58 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全多层次、广覆盖、可持续的农村金融服务体系", "健全涉农信息整合共享机制和贷款风险分担机制", ["推动建立农户信用体系"]⟩
theorem rule_50f12768379e_58 (x : Record) :
    review check_50f12768379e_58 x = .missing ↔ gap check_50f12768379e_58 x :=
  missing_iff check_50f12768379e_58 x
example : tests check_50f12768379e_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十九条（节选）　市、区县（自治县）人民政府应当优化营商环境，完善支持政策，鼓励社会资本投入农业农村，发展现代农业、乡村产业，参与生态治理、基础设施和公共服务建设。
并列五项任务
-/
def check_50f12768379e_59 : Rule := ⟨"市、区县（自治县）人民政府", "优化营商环境", "完善支持政策", ["鼓励社会资本投入农业农村", "发展现代农业、乡村产业", "参与生态治理、基础设施和公共服务建设"]⟩
theorem rule_50f12768379e_59 (x : Record) :
    review check_50f12768379e_59 x = .missing ↔ gap check_50f12768379e_59 x :=
  missing_iff check_50f12768379e_59 x
example : tests check_50f12768379e_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十条（节选）　市、区县（自治县）人民政府应当推动建立多层次的农业保险体系，完善政策性农业保险制度，支持商业性保险公司开展多种形式的农业保险业务。
并列三项任务
-/
def check_50f12768379e_60 : Rule := ⟨"市、区县（自治县）人民政府", "推动建立多层次的农业保险体系", "完善政策性农业保险制度", ["支持商业性保险公司开展多种形式的农业保险业务"]⟩
theorem rule_50f12768379e_60 (x : Record) :
    review check_50f12768379e_60 x = .missing ↔ gap check_50f12768379e_60 x :=
  missing_iff check_50f12768379e_60 x
example : tests check_50f12768379e_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十条（节选）　乡、民族乡、镇人民代表大会代表应当宣传法律和法规，宣传上级人民代表大会及其常务委员会和本级人民代表大会的决议和决定。
并列两项任务
-/
def check_2469a33f4d6e_40 : Rule := ⟨"乡、民族乡、镇人民代表大会代表", "宣传法律和法规", "宣传上级人民代表大会及其常务委员会和本级人民代表大会的决议和决定", []⟩
theorem rule_2469a33f4d6e_40 (x : Record) :
    review check_2469a33f4d6e_40 x = .missing ↔ gap check_2469a33f4d6e_40 x :=
  missing_iff check_2469a33f4d6e_40 x
example : tests check_2469a33f4d6e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第九条（节选）　市、区县（自治县）人民政府应当引导和促进人力资源在机关、企业、事业单位、社会组织之间以及不同地区之间合理流动，鼓励和支持人才向艰苦边远地区和基层一线流动。
并列两项任务
-/
def check_36aa6ed1d30c_9 : Rule := ⟨"市、区县（自治县）人民政府", "引导和促进人力资源在机关、企业、事业单位、社会组织之间以及不同地区之间合理流动", "鼓励和支持人才向艰苦边远地区和基层一线流动", []⟩
theorem rule_36aa6ed1d30c_9 (x : Record) :
    review check_36aa6ed1d30c_9 x = .missing ↔ gap check_36aa6ed1d30c_9 x :=
  missing_iff check_36aa6ed1d30c_9 x
example : tests check_36aa6ed1d30c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当加强人力资源服务机构培育，引导人力资源服务机构细化专业分工，支持人力资源服务机构创建自主品牌，提升人力资源服务业的知名度、美誉度和社会影响力。
并列四项任务
-/
def check_36aa6ed1d30c_14 : Rule := ⟨"市、区县（自治县）人民政府", "加强人力资源服务机构培育", "引导人力资源服务机构细化专业分工", ["支持人力资源服务机构创建自主品牌", "提升人力资源服务业的知名度、美誉度和社会影响力"]⟩
theorem rule_36aa6ed1d30c_14 (x : Record) :
    review check_36aa6ed1d30c_14 x = .missing ↔ gap check_36aa6ed1d30c_14 x :=
  missing_iff check_36aa6ed1d30c_14 x
example : tests check_36aa6ed1d30c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当制定扶持激励政策，加强人力资源服务业人才队伍建设，提高人力资源服务从业人员的专业化、职业化水平。
并列三项任务
-/
def check_36aa6ed1d30c_16 : Rule := ⟨"市、区县（自治县）人民政府", "制定扶持激励政策", "加强人力资源服务业人才队伍建设", ["提高人力资源服务从业人员的专业化、职业化水平"]⟩
theorem rule_36aa6ed1d30c_16 (x : Record) :
    review check_36aa6ed1d30c_16 x = .missing ↔ gap check_36aa6ed1d30c_16 x :=
  missing_iff check_36aa6ed1d30c_16 x
example : tests check_36aa6ed1d30c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位和村民委员会、居民委员会应当开展经常性的人口与计划生育宣传教育及指导工作，倡导科学、文明、进步的婚育观念。
并列两项任务
-/
def check_300e74380f35_16 : Rule := ⟨"国家机关、社会团体、企业事业单位和村民委员会、居民委员会", "开展经常性的人口与计划生育宣传教育及指导工作", "倡导科学、文明、进步的婚育观念", []⟩
theorem rule_300e74380f35_16 (x : Record) :
    review check_300e74380f35_16 x = .missing ↔ gap check_300e74380f35_16 x :=
  missing_iff check_300e74380f35_16 x
example : tests check_300e74380f35_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第六条（节选）　常委会组成人员应当依法履行职责，参加集体行使职权的活动。
并列两项任务
-/
def check_e4757f3902c2_6 : Rule := ⟨"常委会组成人员", "依法履行职责", "参加集体行使职权的活动", []⟩
theorem rule_e4757f3902c2_6 (x : Record) :
    review check_e4757f3902c2_6 x = .missing ↔ gap check_e4757f3902c2_6 x :=
  missing_iff check_e4757f3902c2_6 x
example : tests check_e4757f3902c2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第三十九条（节选）　人民防空主管部门应当加强指导、监督，提供必要的保障。
并列两项任务
-/
def check_5bd3ef40f0e4_39 : Rule := ⟨"人民防空主管部门", "加强指导、监督", "提供必要的保障", []⟩
theorem rule_5bd3ef40f0e4_39 (x : Record) :
    review check_5bd3ef40f0e4_39 x = .missing ↔ gap check_5bd3ef40f0e4_39 x :=
  missing_iff check_5bd3ef40f0e4_39 x
example : tests check_5bd3ef40f0e4_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十五条（节选）　市、区县（自治县）人民政府及其有关部门应当完善政策措施、强化创新服务，鼓励和支持市场主体拓展创新空间，持续推进产品、技术、商业模式、管理等创新，充分发挥市场主体在科技创新、科技成果转化中的作用。
并列四项任务
-/
def check_f5a18c8da102_25 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "完善政策措施、强化创新服务", "鼓励和支持市场主体拓展创新空间", ["持续推进产品、技术、商业模式、管理等创新", "充分发挥市场主体在科技创新、科技成果转化中的作用"]⟩
theorem rule_f5a18c8da102_25 (x : Record) :
    review check_f5a18c8da102_25 x = .missing ↔ gap check_f5a18c8da102_25 x :=
  missing_iff check_f5a18c8da102_25 x
example : tests check_f5a18c8da102_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十八条（节选）　各级人民法院和司法鉴定、资产评估、审计审价等专业机构应当优化工作流程、压缩工作时限，提高合同等纠纷解决效率。
并列两项任务
-/
def check_f5a18c8da102_68 : Rule := ⟨"各级人民法院和司法鉴定、资产评估、审计审价等专业机构", "优化工作流程、压缩工作时限", "提高合同等纠纷解决效率", []⟩
theorem rule_f5a18c8da102_68 (x : Record) :
    review check_f5a18c8da102_68 x = .missing ↔ gap check_f5a18c8da102_68 x :=
  missing_iff check_f5a18c8da102_68 x
example : tests check_f5a18c8da102_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十四条（节选）　市、区县（自治县）人民政府应当保障公共法律服务供给，推动公共法律服务现代化，加快建设覆盖城乡、便捷高效、均等普惠的公共法律服务体系。
并列三项任务
-/
def check_f5a18c8da102_74 : Rule := ⟨"市、区县（自治县）人民政府", "保障公共法律服务供给", "推动公共法律服务现代化", ["加快建设覆盖城乡、便捷高效、均等普惠的公共法律服务体系"]⟩
theorem rule_f5a18c8da102_74 (x : Record) :
    review check_f5a18c8da102_74 x = .missing ↔ gap check_f5a18c8da102_74 x :=
  missing_iff check_f5a18c8da102_74 x
example : tests check_f5a18c8da102_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十一条（节选）　商会、行业协会应当规范发展，发挥行业服务、行业自律、行业代表和行业协调的功能，促进本行业开放。
并列三项任务
-/
def check_6021afe05ab6_11 : Rule := ⟨"商会、行业协会", "规范发展", "发挥行业服务、行业自律、行业代表和行业协调的功能", ["促进本行业开放"]⟩
theorem rule_6021afe05ab6_11 (x : Record) :
    review check_6021afe05ab6_11 x = .missing ↔ gap check_6021afe05ab6_11 x :=
  missing_iff check_6021afe05ab6_11 x
example : tests check_6021afe05ab6_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当加强区域经济合作，开展和推动国际经济技术交流与合作。
并列两项任务
-/
def check_6021afe05ab6_15 : Rule := ⟨"市、区县（自治县）人民政府", "加强区域经济合作", "开展和推动国际经济技术交流与合作", []⟩
theorem rule_6021afe05ab6_15 (x : Record) :
    review check_6021afe05ab6_15 x = .missing ↔ gap check_6021afe05ab6_15 x :=
  missing_iff check_6021afe05ab6_15 x
example : tests check_6021afe05ab6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十一条（节选）　市、区县（自治县）人民政府应当建立人才引进机制，制定有利于人才聚集的优惠政策，完善人才公共服务体系。
并列三项任务
-/
def check_6021afe05ab6_21 : Rule := ⟨"市、区县（自治县）人民政府", "建立人才引进机制", "制定有利于人才聚集的优惠政策", ["完善人才公共服务体系"]⟩
theorem rule_6021afe05ab6_21 (x : Record) :
    review check_6021afe05ab6_21 x = .missing ↔ gap check_6021afe05ab6_21 x :=
  missing_iff check_6021afe05ab6_21 x
example : tests check_6021afe05ab6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十二条（节选）　国家机关应当建立健全信访工作人员培训、交流、激励、保障机制，提高信访工作人员的素质和工作水平。
并列两项任务
-/
def check_1c2cf33144fc_12 : Rule := ⟨"国家机关", "建立健全信访工作人员培训、交流、激励、保障机制", "提高信访工作人员的素质和工作水平", []⟩
theorem rule_1c2cf33144fc_12 (x : Record) :
    review check_1c2cf33144fc_12 x = .missing ↔ gap check_1c2cf33144fc_12 x :=
  missing_iff check_1c2cf33144fc_12 x
example : tests check_1c2cf33144fc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十七条（节选）　市、区县（自治县）人民代表大会常务委员会应当设立信访工作机构，配备与任务相适应的专职工作人员。
并列两项任务
-/
def check_1c2cf33144fc_17 : Rule := ⟨"市、区县（自治县）人民代表大会常务委员会", "设立信访工作机构", "配备与任务相适应的专职工作人员", []⟩
theorem rule_1c2cf33144fc_17 (x : Record) :
    review check_1c2cf33144fc_17 x = .missing ↔ gap check_1c2cf33144fc_17 x :=
  missing_iff check_1c2cf33144fc_17 x
example : tests check_1c2cf33144fc_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第八条（节选）　全民健身社会组织应当发挥自身作用，引导本组织成员科学、文明、健康健身，提高健身素养。
并列三项任务
-/
def check_324ff434fc20_8 : Rule := ⟨"全民健身社会组织", "发挥自身作用", "引导本组织成员科学、文明、健康健身", ["提高健身素养"]⟩
theorem rule_324ff434fc20_8 (x : Record) :
    review check_324ff434fc20_8 x = .missing ↔ gap check_324ff434fc20_8 x :=
  missing_iff check_324ff434fc20_8 x
example : tests check_324ff434fc20_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十三条（节选）　市、区县（自治县）人民政府应当制定政策、提供支持，鼓励健身用品制造业、健身活动服务业的发展，培育和推广体育与文化、旅游、医疗、养老等相融合的健身休闲项目、体育旅游目的地、体育旅游精品线路等。
并列三项任务
-/
def check_324ff434fc20_33 : Rule := ⟨"市、区县（自治县）人民政府", "制定政策、提供支持", "鼓励健身用品制造业、健身活动服务业的发展", ["培育和推广体育与文化、旅游、医疗、养老等相融合的健身休闲项目、体育旅游目的地、体育旅游精品线路等"]⟩
theorem rule_324ff434fc20_33 (x : Record) :
    review check_324ff434fc20_33 x = .missing ↔ gap check_324ff434fc20_33 x :=
  missing_iff check_324ff434fc20_33 x
example : tests check_324ff434fc20_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强绿色出行宣传，引导公众优先选择公共汽车等出行方式。
并列两项任务
-/
def check_e8bbcef12b25_4 : Rule := ⟨"市、区县（自治县）人民政府", "加强绿色出行宣传", "引导公众优先选择公共汽车等出行方式", []⟩
theorem rule_e8bbcef12b25_4 (x : Record) :
    review check_e8bbcef12b25_4 x = .missing ↔ gap check_e8bbcef12b25_4 x :=
  missing_iff check_e8bbcef12b25_4 x
example : tests check_e8bbcef12b25_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当健全市、区县（自治县）、乡镇（街道）、村（社区）养老服务网络，优化以居家为基础、社区为依托、机构为专业支撑、医养相结合的养老服务供给格局，加快构建分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系。
并列三项任务
-/
def check_d1e863f783fb_11 : Rule := ⟨"市、区县（自治县）人民政府", "健全市、区县（自治县）、乡镇（街道）、村（社区）养老服务网络", "优化以居家为基础、社区为依托、机构为专业支撑、医养相结合的养老服务供给格局", ["加快构建分级分类、普惠可及、覆盖城乡、持续发展的养老服务体系"]⟩
theorem rule_d1e863f783fb_11 (x : Record) :
    review check_d1e863f783fb_11 x = .missing ↔ gap check_d1e863f783fb_11 x :=
  missing_iff check_d1e863f783fb_11 x
example : tests check_d1e863f783fb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十三条（节选）　区县（自治县）人民政府应当加强区域养老服务能力建设，支持优化整合乡镇（街道）敬老院，建设区域性养老服务中心。
并列三项任务
-/
def check_d1e863f783fb_13 : Rule := ⟨"区县（自治县）人民政府", "加强区域养老服务能力建设", "支持优化整合乡镇（街道）敬老院", ["建设区域性养老服务中心"]⟩
theorem rule_d1e863f783fb_13 (x : Record) :
    review check_d1e863f783fb_13 x = .missing ↔ gap check_d1e863f783fb_13 x :=
  missing_iff check_d1e863f783fb_13 x
example : tests check_d1e863f783fb_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当健全养老服务有关产业政策，促进养老照护、老年用品生产、智慧养老、康养地产等养老产业高质量发展，支持养老产业与生物医药、康复辅助器具、文化旅游等其他产业融合发展。
并列三项任务
-/
def check_d1e863f783fb_14 : Rule := ⟨"市、区县（自治县）人民政府", "健全养老服务有关产业政策", "促进养老照护、老年用品生产、智慧养老、康养地产等养老产业高质量发展", ["支持养老产业与生物医药、康复辅助器具、文化旅游等其他产业融合发展"]⟩
theorem rule_d1e863f783fb_14 (x : Record) :
    review check_d1e863f783fb_14 x = .missing ↔ gap check_d1e863f783fb_14 x :=
  missing_iff check_d1e863f783fb_14 x
example : tests check_d1e863f783fb_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当加强统筹协调，组织利用闲置资产改建养老服务设施。
并列两项任务
-/
def check_d1e863f783fb_19 : Rule := ⟨"市、区县（自治县）人民政府", "加强统筹协调", "组织利用闲置资产改建养老服务设施", []⟩
theorem rule_d1e863f783fb_19 (x : Record) :
    review check_d1e863f783fb_19 x = .missing ↔ gap check_d1e863f783fb_19 x :=
  missing_iff check_d1e863f783fb_19 x
example : tests check_d1e863f783fb_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十九条（节选）　市、区县（自治县）人民政府应当建立健全家庭养老支持政策，支持家庭承担养老功能。
并列两项任务
-/
def check_d1e863f783fb_29 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全家庭养老支持政策", "支持家庭承担养老功能", []⟩
theorem rule_d1e863f783fb_29 (x : Record) :
    review check_d1e863f783fb_29 x = .missing ↔ gap check_d1e863f783fb_29 x :=
  missing_iff check_d1e863f783fb_29 x
example : tests check_d1e863f783fb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十五条（节选）　市、区县（自治县）人民政府应当推进老年人认知障碍的早期预防和干预工作，制定认知障碍照护服务标准，明确认知障碍老年人筛选评估、服务评估、服务提供等要求。
并列三项任务
-/
def check_d1e863f783fb_45 : Rule := ⟨"市、区县（自治县）人民政府", "推进老年人认知障碍的早期预防和干预工作", "制定认知障碍照护服务标准", ["明确认知障碍老年人筛选评估、服务评估、服务提供等要求"]⟩
theorem rule_d1e863f783fb_45 (x : Record) :
    review check_d1e863f783fb_45 x = .missing ↔ gap check_d1e863f783fb_45 x :=
  missing_iff check_d1e863f783fb_45 x
example : tests check_d1e863f783fb_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十四条（节选）　市、区县（自治县）人民政府及其有关部门应当发挥中医药在老年人健康维护、疾病预防和康复中的作用，加强老年人中医药健康服务供给。
并列两项任务
-/
def check_d1e863f783fb_54 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "发挥中医药在老年人健康维护、疾病预防和康复中的作用", "加强老年人中医药健康服务供给", []⟩
theorem rule_d1e863f783fb_54 (x : Record) :
    review check_d1e863f783fb_54 x = .missing ↔ gap check_d1e863f783fb_54 x :=
  missing_iff check_d1e863f783fb_54 x
example : tests check_d1e863f783fb_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十九条（节选）　民政、人力社保、卫生健康、医疗保障等部门应当组织养老服务人员、从事养老服务的社区工作者、长期护理人员开展职业技能培训，提高养老行业服务水平。
并列两项任务
-/
def check_d1e863f783fb_59 : Rule := ⟨"民政、人力社保、卫生健康、医疗保障等部门", "组织养老服务人员、从事养老服务的社区工作者、长期护理人员开展职业技能培训", "提高养老行业服务水平", []⟩
theorem rule_d1e863f783fb_59 (x : Record) :
    review check_d1e863f783fb_59 x = .missing ↔ gap check_d1e863f783fb_59 x :=
  missing_iff check_d1e863f783fb_59 x
example : tests check_d1e863f783fb_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第五条（节选）　市、区县（自治县）农业农村主管部门应当促进农机农艺相结合，提高农业生产标准化、规模化和组织化水平。
并列两项任务
-/
def check_546193f402a3_5 : Rule := ⟨"市、区县（自治县）农业农村主管部门", "促进农机农艺相结合", "提高农业生产标准化、规模化和组织化水平", []⟩
theorem rule_546193f402a3_5 (x : Record) :
    review check_546193f402a3_5 x = .missing ↔ gap check_546193f402a3_5 x :=
  missing_iff check_546193f402a3_5 x
example : tests check_546193f402a3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第八条（节选）　市、区县（自治县）人民政府应当采取有效措施，促进农田宜机化改造，统筹相关财政资金，采取先建后补、包干奖补、贷款贴息、融资担保等方式，引导金融机构和社会资本加大农田宜机化改造的支持和投入力度。
并列五项任务
-/
def check_546193f402a3_8 : Rule := ⟨"市、区县（自治县）人民政府", "采取有效措施", "促进农田宜机化改造", ["统筹相关财政资金", "采取先建后补、包干奖补、贷款贴息、融资担保等方式", "引导金融机构和社会资本加大农田宜机化改造的支持和投入力度"]⟩
theorem rule_546193f402a3_8 (x : Record) :
    review check_546193f402a3_8 x = .missing ↔ gap check_546193f402a3_8 x :=
  missing_iff check_546193f402a3_8 x
example : tests check_546193f402a3_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当健全农业机械化技术推广体系，建立研发机构、企业、合作社、示范基地相结合的农业机械产品研发、生产、推广新模式。
并列两项任务
-/
def check_546193f402a3_16 : Rule := ⟨"市、区县（自治县）人民政府", "健全农业机械化技术推广体系", "建立研发机构、企业、合作社、示范基地相结合的农业机械产品研发、生产、推广新模式", []⟩
theorem rule_546193f402a3_16 (x : Record) :
    review check_546193f402a3_16 x = .missing ↔ gap check_546193f402a3_16 x :=
  missing_iff check_546193f402a3_16 x
example : tests check_546193f402a3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十七条（节选）　市、区县（自治县）农业农村主管部门应当建立健全农业机械化信息搜集、整理、发布制度，免费提供农业机械产品、技术、维修、作业市场和扶持措施等信息服务。
并列两项任务
-/
def check_546193f402a3_37 : Rule := ⟨"市、区县（自治县）农业农村主管部门", "建立健全农业机械化信息搜集、整理、发布制度", "免费提供农业机械产品、技术、维修、作业市场和扶持措施等信息服务", []⟩
theorem rule_546193f402a3_37 (x : Record) :
    review check_546193f402a3_37 x = .missing ↔ gap check_546193f402a3_37 x :=
  missing_iff check_546193f402a3_37 x
example : tests check_546193f402a3_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第八条（节选）　市、区县（自治县）交通运输主管部门应当强化数字赋能农村公路治理，推进农村公路建设、养护、使用、运营和管理全流程数字化建设，提高农村公路管理效能和治理水平。
并列三项任务
-/
def check_ad3359e67892_8 : Rule := ⟨"市、区县（自治县）交通运输主管部门", "强化数字赋能农村公路治理", "推进农村公路建设、养护、使用、运营和管理全流程数字化建设", ["提高农村公路管理效能和治理水平"]⟩
theorem rule_ad3359e67892_8 (x : Record) :
    review check_ad3359e67892_8 x = .missing ↔ gap check_ad3359e67892_8 x :=
  missing_iff check_ad3359e67892_8 x
example : tests check_ad3359e67892_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十三条（节选）　规划自然资源部门应当合理安排土地利用计划，保障农村公路发展需要。
并列两项任务
-/
def check_ad3359e67892_13 : Rule := ⟨"规划自然资源部门", "合理安排土地利用计划", "保障农村公路发展需要", []⟩
theorem rule_ad3359e67892_13 (x : Record) :
    review check_ad3359e67892_13 x = .missing ↔ gap check_ad3359e67892_13 x :=
  missing_iff check_ad3359e67892_13 x
example : tests check_ad3359e67892_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当采取措施，推进农村公路与沿线配套设施、产业园区、旅游景区等一体化建设，促进农村公路与农业、文化旅游、物流、能源、生态环境保护等产业融合发展。
并列三项任务
-/
def check_ad3359e67892_14 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施", "推进农村公路与沿线配套设施、产业园区、旅游景区等一体化建设", ["促进农村公路与农业、文化旅游、物流、能源、生态环境保护等产业融合发展"]⟩
theorem rule_ad3359e67892_14 (x : Record) :
    review check_ad3359e67892_14 x = .missing ↔ gap check_ad3359e67892_14 x :=
  missing_iff check_ad3359e67892_14 x
example : tests check_ad3359e67892_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四十七条（节选）　市、区县（自治县）人民政府应当加强医疗卫生监督体系建设，充实执法监管队伍，健全保障机制。
并列三项任务
-/
def check_7f757487f8e1_47 : Rule := ⟨"市、区县（自治县）人民政府", "加强医疗卫生监督体系建设", "充实执法监管队伍", ["健全保障机制"]⟩
theorem rule_7f757487f8e1_47 (x : Record) :
    review check_7f757487f8e1_47 x = .missing ↔ gap check_7f757487f8e1_47 x :=
  missing_iff check_7f757487f8e1_47 x
example : tests check_7f757487f8e1_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第五十一条（节选）　市、区县（自治县）卫生健康主管部门应当建立医疗机构服务质量控制体系，定期开展医疗服务质量评估。
并列两项任务
-/
def check_7f757487f8e1_51 : Rule := ⟨"市、区县（自治县）卫生健康主管部门", "建立医疗机构服务质量控制体系", "定期开展医疗服务质量评估", []⟩
theorem rule_7f757487f8e1_51 (x : Record) :
    review check_7f757487f8e1_51 x = .missing ↔ gap check_7f757487f8e1_51 x :=
  missing_iff check_7f757487f8e1_51 x
example : tests check_7f757487f8e1_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第五十四条（节选）　市、区县（自治县）卫生健康主管部门应当设立举报投诉电话、信箱、电子邮箱等，接受对医疗机构管理服务活动的投诉，并及时处理和反馈。
并列三项任务
-/
def check_7f757487f8e1_54 : Rule := ⟨"市、区县（自治县）卫生健康主管部门", "设立举报投诉电话、信箱、电子邮箱等", "接受对医疗机构管理服务活动的投诉", ["并及时处理和反馈"]⟩
theorem rule_7f757487f8e1_54 (x : Record) :
    review check_7f757487f8e1_54 x = .missing ↔ gap check_7f757487f8e1_54 x :=
  missing_iff check_7f757487f8e1_54 x
example : tests check_7f757487f8e1_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及其有关部门应当加强台湾同胞投资法律、法规和政策措施的宣传解读，发布行业动态、投资促进项目等信息，提供投资资讯、项目配对、投资对接等全方位、精准化的投资服务。
并列三项任务
-/
def check_da46986c004a_21 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强台湾同胞投资法律、法规和政策措施的宣传解读", "发布行业动态、投资促进项目等信息", ["提供投资资讯、项目配对、投资对接等全方位、精准化的投资服务"]⟩
theorem rule_da46986c004a_21 (x : Record) :
    review check_da46986c004a_21 x = .missing ↔ gap check_da46986c004a_21 x :=
  missing_iff check_da46986c004a_21 x
example : tests check_da46986c004a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十八条（节选）　市、区县（自治县）人民政府及其有关部门、企业事业单位应当采取措施，保障台湾同胞享受前三款规定的待遇。
并列两项任务
-/
def check_da46986c004a_28 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门、企业事业单位", "采取措施", "保障台湾同胞享受前三款规定的待遇", []⟩
theorem rule_da46986c004a_28 (x : Record) :
    review check_da46986c004a_28 x = .missing ↔ gap check_da46986c004a_28 x :=
  missing_iff check_da46986c004a_28 x
example : tests check_da46986c004a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六条（节选）　人大常委会应当加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设。
并列三项任务
-/
def check_db50c4654fe3_6 : Rule := ⟨"人大常委会", "加强对规范性文件备案审查工作的组织领导", "加强备案审查制度和能力建设", ["加强备案审查信息化建设"]⟩
theorem rule_db50c4654fe3_6 (x : Record) :
    review check_db50c4654fe3_6 x = .missing ↔ gap check_db50c4654fe3_6 x :=
  missing_iff check_db50c4654fe3_6 x
example : tests check_db50c4654fe3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第二十六条（节选）　市人大常委会应当健全规范性文件备案审查案例指导制度，加强规范性文件备案审查基准研究，推进审查内容标准化、规范化。
并列三项任务
-/
def check_db50c4654fe3_26 : Rule := ⟨"市人大常委会", "健全规范性文件备案审查案例指导制度", "加强规范性文件备案审查基准研究", ["推进审查内容标准化、规范化"]⟩
theorem rule_db50c4654fe3_26 (x : Record) :
    review check_db50c4654fe3_26 x = .missing ↔ gap check_db50c4654fe3_26 x :=
  missing_iff check_db50c4654fe3_26 x
example : tests check_db50c4654fe3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六十三条（节选）　人大常委会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展备案审查工作的监督，支持和推动有关方面加强对规范性文件的监督，提高规范性文件的制定水平和质量。
并列三项任务
-/
def check_db50c4654fe3_63 : Rule := ⟨"人大常委会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展备案审查工作的监督", "支持和推动有关方面加强对规范性文件的监督", ["提高规范性文件的制定水平和质量"]⟩
theorem rule_db50c4654fe3_63 (x : Record) :
    review check_db50c4654fe3_63 x = .missing ↔ gap check_db50c4654fe3_63 x :=
  missing_iff check_db50c4654fe3_63 x
example : tests check_db50c4654fe3_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第十九条（节选）　哲学社会科学机构应当履行科研诚信的主体责任，建立健全科研诚信管理机制。
并列两项任务
-/
def check_c7dc6621b01a_19 : Rule := ⟨"哲学社会科学机构", "履行科研诚信的主体责任", "建立健全科研诚信管理机制", []⟩
theorem rule_c7dc6621b01a_19 (x : Record) :
    review check_c7dc6621b01a_19 x = .missing ↔ gap check_c7dc6621b01a_19 x :=
  missing_iff check_c7dc6621b01a_19 x
example : tests check_c7dc6621b01a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十四条（节选）　市人力社保部门、市教育部门、市社会科学界联合会以及哲学社会科学机构应当加强社科类人才的培养，建立健全社科类社会组织研究人员、科普人员职称评定的支持政策和措施。
并列两项任务
-/
def check_c7dc6621b01a_24 : Rule := ⟨"市人力社保部门、市教育部门、市社会科学界联合会以及哲学社会科学机构", "加强社科类人才的培养", "建立健全社科类社会组织研究人员、科普人员职称评定的支持政策和措施", []⟩
theorem rule_c7dc6621b01a_24 (x : Record) :
    review check_c7dc6621b01a_24 x = .missing ↔ gap check_c7dc6621b01a_24 x :=
  missing_iff check_c7dc6621b01a_24 x
example : tests check_c7dc6621b01a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第五条（节选）　各级教育考试机构应当提高管理效能和服务水平，接受社会监督。
并列两项任务
-/
def check_dcc49163d979_5 : Rule := ⟨"各级教育考试机构", "提高管理效能和服务水平", "接受社会监督", []⟩
theorem rule_dcc49163d979_5 (x : Record) :
    review check_dcc49163d979_5 x = .missing ↔ gap check_dcc49163d979_5 x :=
  missing_iff check_dcc49163d979_5 x
example : tests check_dcc49163d979_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当支持和帮助承担军品科研、转产、扩大军品生产任务的单位开发、应用先进的军民两用技术，推广军民通用的技术标准，提高产品的军民两用兼容程度，提高转产、扩大生产军品的综合保障能力。
并列四项任务
-/
def check_b2f111a027c4_23 : Rule := ⟨"市、区县（自治县）人民政府", "支持和帮助承担军品科研、转产、扩大军品生产任务的单位开发、应用先进的军民两用技术", "推广军民通用的技术标准", ["提高产品的军民两用兼容程度", "提高转产、扩大生产军品的综合保障能力"]⟩
theorem rule_b2f111a027c4_23 (x : Record) :
    review check_b2f111a027c4_23 x = .missing ↔ gap check_b2f111a027c4_23 x :=
  missing_iff check_b2f111a027c4_23 x
example : tests check_b2f111a027c4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第三十二条（节选）　市、区县（自治县）人民政府应当加强对国防教育基地的规划、建设和管理，提供必要的工作保障。
并列两项任务
-/
def check_ea413b64fcc3_32 : Rule := ⟨"市、区县（自治县）人民政府", "加强对国防教育基地的规划、建设和管理", "提供必要的工作保障", []⟩
theorem rule_ea413b64fcc3_32 (x : Record) :
    review check_ea413b64fcc3_32 x = .missing ↔ gap check_ea413b64fcc3_32 x :=
  missing_iff check_ea413b64fcc3_32 x
example : tests check_ea413b64fcc3_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十五条（节选）　规划自然资源主管部门应当建立健全地籍数据库，建立地籍调查成果更新机制。
并列两项任务
-/
def check_22e4e7aa1373_15 : Rule := ⟨"规划自然资源主管部门", "建立健全地籍数据库", "建立地籍调查成果更新机制", []⟩
theorem rule_22e4e7aa1373_15 (x : Record) :
    review check_22e4e7aa1373_15 x = .missing ↔ gap check_22e4e7aa1373_15 x :=
  missing_iff check_22e4e7aa1373_15 x
example : tests check_22e4e7aa1373_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十三条（节选）　被征地农村集体经济组织应当公布集体所有部分补偿安置费用的收支情况，接受监督。
并列两项任务
-/
def check_22e4e7aa1373_43 : Rule := ⟨"被征地农村集体经济组织", "公布集体所有部分补偿安置费用的收支情况", "接受监督", []⟩
theorem rule_22e4e7aa1373_43 (x : Record) :
    review check_22e4e7aa1373_43 x = .missing ↔ gap check_22e4e7aa1373_43 x :=
  missing_iff check_22e4e7aa1373_43 x
example : tests check_22e4e7aa1373_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第六条（节选）　市、区县（自治县）人民政府应当建立健全地名管理工作协调机制，指导、督促、监督地名管理工作，协调解决地名管理工作中的重大问题；
并列三项任务
-/
def check_57ba35863e8a_6 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全地名管理工作协调机制", "指导、督促、监督地名管理工作", ["协调解决地名管理工作中的重大问题"]⟩
theorem rule_57ba35863e8a_6 (x : Record) :
    review check_57ba35863e8a_6 x = .missing ↔ gap check_57ba35863e8a_6 x :=
  missing_iff check_57ba35863e8a_6 x
example : tests check_57ba35863e8a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当开展地名文化的挖掘、保护、研究与传承，定期组织地名文化公益宣传活动。
并列两项任务
-/
def check_57ba35863e8a_27 : Rule := ⟨"市、区县（自治县）人民政府", "开展地名文化的挖掘、保护、研究与传承", "定期组织地名文化公益宣传活动", []⟩
theorem rule_57ba35863e8a_27 (x : Record) :
    review check_57ba35863e8a_27 x = .missing ↔ gap check_57ba35863e8a_27 x :=
  missing_iff check_57ba35863e8a_27 x
example : tests check_57ba35863e8a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第八条（节选）　市、区县（自治县）人民政府及有关部门应当采取多种形式普及金融法律、法规和金融知识，提高公众金融知识水平、金融风险识别能力和防范意识。
并列两项任务
-/
def check_c676c9272f7e_8 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "采取多种形式普及金融法律、法规和金融知识", "提高公众金融知识水平、金融风险识别能力和防范意识", []⟩
theorem rule_c676c9272f7e_8 (x : Record) :
    review check_c676c9272f7e_8 x = .missing ↔ gap check_c676c9272f7e_8 x :=
  missing_iff check_c676c9272f7e_8 x
example : tests check_c676c9272f7e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第九条（节选）　地方金融管理部门应当加强与国务院金融管理部门在渝机构的沟通协调，推动地方金融监督管理、金融风险防范与处置、金融消费者权益保护等工作的信息共享和协作配合。
并列两项任务
-/
def check_c676c9272f7e_9 : Rule := ⟨"地方金融管理部门", "加强与国务院金融管理部门在渝机构的沟通协调", "推动地方金融监督管理、金融风险防范与处置、金融消费者权益保护等工作的信息共享和协作配合", []⟩
theorem rule_c676c9272f7e_9 (x : Record) :
    review check_c676c9272f7e_9 x = .missing ↔ gap check_c676c9272f7e_9 x :=
  missing_iff check_c676c9272f7e_9 x
example : tests check_c676c9272f7e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十五条（节选）　地方金融管理部门应当建立健全投诉、举报机制，公开受理投诉、举报的联系方式，及时处理投诉、举报事项。
并列三项任务
-/
def check_c676c9272f7e_25 : Rule := ⟨"地方金融管理部门", "建立健全投诉、举报机制", "公开受理投诉、举报的联系方式", ["及时处理投诉、举报事项"]⟩
theorem rule_c676c9272f7e_25 (x : Record) :
    review check_c676c9272f7e_25 x = .missing ↔ gap check_c676c9272f7e_25 x :=
  missing_iff check_c676c9272f7e_25 x
example : tests check_c676c9272f7e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十八条（节选）　市级有关行业主管部门应当建立本行业、本领域涉金融风险的常态化监测预警机制，加强风险排查工作。
并列两项任务
-/
def check_c676c9272f7e_28 : Rule := ⟨"市级有关行业主管部门", "建立本行业、本领域涉金融风险的常态化监测预警机制", "加强风险排查工作", []⟩
theorem rule_c676c9272f7e_28 (x : Record) :
    review check_c676c9272f7e_28 x = .missing ↔ gap check_c676c9272f7e_28 x :=
  missing_iff check_c676c9272f7e_28 x
example : tests check_c676c9272f7e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十三条（节选）　市、区县（自治县）人民政府及有关部门和人民法院、人民检察院应当加强协作，推进金融领域执法和司法衔接，防范与处置金融风险。
并列三项任务
-/
def check_c676c9272f7e_33 : Rule := ⟨"市、区县（自治县）人民政府及有关部门和人民法院、人民检察院", "加强协作", "推进金融领域执法和司法衔接", ["防范与处置金融风险"]⟩
theorem rule_c676c9272f7e_33 (x : Record) :
    review check_c676c9272f7e_33 x = .missing ↔ gap check_c676c9272f7e_33 x :=
  missing_iff check_c676c9272f7e_33 x
example : tests check_c676c9272f7e_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第六条（节选）　市、区县（自治县）人民政府及其有关部门应当推进城市供水节水事业科技进步，鼓励供水节水科学技术研究，推广先进技术，提高城市供水节水智能化、信息化水平。
并列四项任务
-/
def check_53c41b5a7915_6 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "推进城市供水节水事业科技进步", "鼓励供水节水科学技术研究", ["推广先进技术", "提高城市供水节水智能化、信息化水平"]⟩
theorem rule_53c41b5a7915_6 (x : Record) :
    review check_53c41b5a7915_6 x = .missing ↔ gap check_53c41b5a7915_6 x :=
  missing_iff check_53c41b5a7915_6 x
example : tests check_53c41b5a7915_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十八条（节选）　市、区县（自治县）人民政府应当加强历史名园保护工作，建立历史名园档案。
并列两项任务
-/
def check_11d468cecb90_38 : Rule := ⟨"市、区县（自治县）人民政府", "加强历史名园保护工作", "建立历史名园档案", []⟩
theorem rule_11d468cecb90_38 (x : Record) :
    review check_11d468cecb90_38 x = .missing ↔ gap check_11d468cecb90_38 x :=
  missing_iff check_11d468cecb90_38 x
example : tests check_11d468cecb90_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十七条（节选）　市、区县（自治县）城市园林绿化主管部门应当建立城市园林绿化管理信息系统，加强城市园林绿化资源调查、统计和监控，建立园林绿化档案并及时更新，实行信息资源共享。
并列四项任务
-/
def check_11d468cecb90_47 : Rule := ⟨"市、区县（自治县）城市园林绿化主管部门", "建立城市园林绿化管理信息系统", "加强城市园林绿化资源调查、统计和监控", ["建立园林绿化档案并及时更新", "实行信息资源共享"]⟩
theorem rule_11d468cecb90_47 (x : Record) :
    review check_11d468cecb90_47 x = .missing ↔ gap check_11d468cecb90_47 x :=
  missing_iff check_11d468cecb90_47 x
example : tests check_11d468cecb90_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当加强对城市管线安全运行的监督管理，建立风险监测、分析预警、联动处置机制，组织有关部门定期开展安全检查和专项整治。
并列三项任务
-/
def check_7b5d1b11c9b6_23 : Rule := ⟨"市、区县（自治县）人民政府", "加强对城市管线安全运行的监督管理", "建立风险监测、分析预警、联动处置机制", ["组织有关部门定期开展安全检查和专项整治"]⟩
theorem rule_7b5d1b11c9b6_23 (x : Record) :
    review check_7b5d1b11c9b6_23 x = .missing ↔ gap check_7b5d1b11c9b6_23 x :=
  missing_iff check_7b5d1b11c9b6_23 x
example : tests check_7b5d1b11c9b6_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十一条（节选）　市城市管线综合管理部门应当收集各行业管线全量数据，整合形成城市管线数字孪生地图。
并列两项任务
-/
def check_7b5d1b11c9b6_41 : Rule := ⟨"市城市管线综合管理部门", "收集各行业管线全量数据", "整合形成城市管线数字孪生地图", []⟩
theorem rule_7b5d1b11c9b6_41 (x : Record) :
    review check_7b5d1b11c9b6_41 x = .missing ↔ gap check_7b5d1b11c9b6_41 x :=
  missing_iff check_7b5d1b11c9b6_41 x
example : tests check_7b5d1b11c9b6_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第七条（节选）　市、区县（自治县）人民政府应当鼓励和支持大气环境保护科学技术研究，开展大气污染成因、治理技术和防治对策等研究，促进科技成果转化，推广应用先进适用的大气污染防治技术和装备。
并列四项任务
-/
def check_01c5111672d9_7 : Rule := ⟨"市、区县（自治县）人民政府", "鼓励和支持大气环境保护科学技术研究", "开展大气污染成因、治理技术和防治对策等研究", ["促进科技成果转化", "推广应用先进适用的大气污染防治技术和装备"]⟩
theorem rule_01c5111672d9_7 (x : Record) :
    review check_01c5111672d9_7 x = .missing ↔ gap check_01c5111672d9_7 x :=
  missing_iff check_01c5111672d9_7 x
example : tests check_01c5111672d9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当建立大气污染防治联席会议、督查督办等制度，协调解决大气污染防治工作中的重要问题。
并列两项任务
-/
def check_01c5111672d9_26 : Rule := ⟨"市、区县（自治县）人民政府", "建立大气污染防治联席会议、督查督办等制度", "协调解决大气污染防治工作中的重要问题", []⟩
theorem rule_01c5111672d9_26 (x : Record) :
    review check_01c5111672d9_26 x = .missing ↔ gap check_01c5111672d9_26 x :=
  missing_iff check_01c5111672d9_26 x
example : tests check_01c5111672d9_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十条（节选）　大足石刻保护管理机构应当加强大足石刻历史、艺术、科学、社会、文化等价值的研究和传播，支持与大足石刻相关的非物质文化遗产的传承。
并列两项任务
-/
def check_b84bd87824c1_20 : Rule := ⟨"大足石刻保护管理机构", "加强大足石刻历史、艺术、科学、社会、文化等价值的研究和传播", "支持与大足石刻相关的非物质文化遗产的传承", []⟩
theorem rule_b84bd87824c1_20 (x : Record) :
    review check_b84bd87824c1_20 x = .missing ↔ gap check_b84bd87824c1_20 x :=
  missing_iff check_b84bd87824c1_20 x
example : tests check_b84bd87824c1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当建立健全天然气应急储备制度，组织编制天然气供应应急预案，采取综合措施提高天然气应急保障能力。
并列三项任务
-/
def check_bb459f0b56b4_14 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全天然气应急储备制度", "组织编制天然气供应应急预案", ["采取综合措施提高天然气应急保障能力"]⟩
theorem rule_bb459f0b56b4_14 (x : Record) :
    review check_bb459f0b56b4_14 x = .missing ↔ gap check_bb459f0b56b4_14 x :=
  missing_iff check_bb459f0b56b4_14 x
example : tests check_bb459f0b56b4_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十三条（节选）　乡、民族乡、镇的人民代表大会主席团和区县（自治县）人民代表大会常务委员会街道工作委员会应当建立健全代表联络机制，加强工作力量建设。
并列两项任务
-/
def check_a75e051f3c19_13 : Rule := ⟨"乡、民族乡、镇的人民代表大会主席团和区县（自治县）人民代表大会常务委员会街道工作委员会", "建立健全代表联络机制", "加强工作力量建设", []⟩
theorem rule_a75e051f3c19_13 (x : Record) :
    review check_a75e051f3c19_13 x = .missing ↔ gap check_a75e051f3c19_13 x :=
  missing_iff check_a75e051f3c19_13 x
example : tests check_a75e051f3c19_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十二条（节选）　市、区县（自治县）电影管理机构应当组织开展农村电影放映和社区惠民电影放映活动以及校园惠民放映活动，加强爱国主义教育影片放映。
并列两项任务
-/
def check_e5e70d0fa486_32 : Rule := ⟨"市、区县（自治县）电影管理机构", "组织开展农村电影放映和社区惠民电影放映活动以及校园惠民放映活动", "加强爱国主义教育影片放映", []⟩
theorem rule_e5e70d0fa486_32 (x : Record) :
    review check_e5e70d0fa486_32 x = .missing ↔ gap check_e5e70d0fa486_32 x :=
  missing_iff check_e5e70d0fa486_32 x
example : tests check_e5e70d0fa486_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第三条（节选）　村（居）民委员会、农村集体经济组织应当协助乡镇人民政府（街道办事处）开展工作，鼓励、支持、引导农民专业合作社发展。
并列两项任务
-/
def check_e7d876fb22de_3 : Rule := ⟨"村（居）民委员会、农村集体经济组织", "协助乡镇人民政府（街道办事处）开展工作", "鼓励、支持、引导农民专业合作社发展", []⟩
theorem rule_e7d876fb22de_3 (x : Record) :
    review check_e7d876fb22de_3 x = .missing ↔ gap check_e7d876fb22de_3 x :=
  missing_iff check_e7d876fb22de_3 x
example : tests check_e7d876fb22de_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十九条（节选）　市、区县（自治县）商务、教育、农业农村、乡村振兴等部门和供销合作社等组织应当帮助具备条件的农民专业合作社与连锁超市、食品加工企业、学校等单位搭建产销对接平台，拓展产品流通渠道。
并列两项任务
-/
def check_e7d876fb22de_29 : Rule := ⟨"市、区县（自治县）商务、教育、农业农村、乡村振兴等部门和供销合作社等组织", "帮助具备条件的农民专业合作社与连锁超市、食品加工企业、学校等单位搭建产销对接平台", "拓展产品流通渠道", []⟩
theorem rule_e7d876fb22de_29 (x : Record) :
    review check_e7d876fb22de_29 x = .missing ↔ gap check_e7d876fb22de_29 x :=
  missing_iff check_e7d876fb22de_29 x
example : tests check_e7d876fb22de_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十六条（节选）　人民法院、人民检察院应当加强反家庭暴力典型案例的收集、整理和发布工作，开展以案释法和警示教育等活动。
并列两项任务
-/
def check_dc0456dfb0b0_16 : Rule := ⟨"人民法院、人民检察院", "加强反家庭暴力典型案例的收集、整理和发布工作", "开展以案释法和警示教育等活动", []⟩
theorem rule_dc0456dfb0b0_16 (x : Record) :
    review check_dc0456dfb0b0_16 x = .missing ↔ gap check_dc0456dfb0b0_16 x :=
  missing_iff check_dc0456dfb0b0_16 x
example : tests check_dc0456dfb0b0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第九条（节选）　市人大常委会应当建设全市统一的人大数字化监督工作平台，建立健全数据共享和多跨协同机制，深化预算和国有资产联网监督，完善听取和审议专项工作报告、执法检查、规范性文件备案审查等数字化监督应用场景，提高监督工作质量和效率。
并列五项任务
-/
def check_5da8a2c44507_9 : Rule := ⟨"市人大常委会", "建设全市统一的人大数字化监督工作平台", "建立健全数据共享和多跨协同机制", ["深化预算和国有资产联网监督", "完善听取和审议专项工作报告、执法检查、规范性文件备案审查等数字化监督应用场景", "提高监督工作质量和效率"]⟩
theorem rule_5da8a2c44507_9 (x : Record) :
    review check_5da8a2c44507_9 x = .missing ↔ gap check_5da8a2c44507_9 x :=
  missing_iff check_5da8a2c44507_9 x
example : tests check_5da8a2c44507_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十六条（节选）　市、区县（自治县）水行政主管部门及其直属的水土保持机构应当加大科技研发推广力度，做好水土流失动态监测评估和预防治理工作。
并列两项任务
-/
def check_8216a44c56b8_36 : Rule := ⟨"市、区县（自治县）水行政主管部门及其直属的水土保持机构", "加大科技研发推广力度", "做好水土流失动态监测评估和预防治理工作", []⟩
theorem rule_8216a44c56b8_36 (x : Record) :
    review check_8216a44c56b8_36 x = .missing ↔ gap check_8216a44c56b8_36 x :=
  missing_iff check_8216a44c56b8_36 x
example : tests check_8216a44c56b8_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十二条（节选）　市人民政府应当统筹职业教育产教融合工作，制定促进职业教育产教融合激励措施，研究解决产教融合中的重大问题，建立健全考核评价机制。
并列四项任务
-/
def check_7886f47ea6fe_12 : Rule := ⟨"市人民政府", "统筹职业教育产教融合工作", "制定促进职业教育产教融合激励措施", ["研究解决产教融合中的重大问题", "建立健全考核评价机制"]⟩
theorem rule_7886f47ea6fe_12 (x : Record) :
    review check_7886f47ea6fe_12 x = .missing ↔ gap check_7886f47ea6fe_12 x :=
  missing_iff check_7886f47ea6fe_12 x
example : tests check_7886f47ea6fe_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十三条（节选）　职业学校应当优化校企合作工作机制，制定校企合作计划，建立符合校企合作要求的教育教学组织方式和管理制度，加强与具备条件的企业开展合作。
并列四项任务
-/
def check_7886f47ea6fe_13 : Rule := ⟨"职业学校", "优化校企合作工作机制", "制定校企合作计划", ["建立符合校企合作要求的教育教学组织方式和管理制度", "加强与具备条件的企业开展合作"]⟩
theorem rule_7886f47ea6fe_13 (x : Record) :
    review check_7886f47ea6fe_13 x = .missing ↔ gap check_7886f47ea6fe_13 x :=
  missing_iff check_7886f47ea6fe_13 x
example : tests check_7886f47ea6fe_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十七条（节选）　教育、人力资源社会保障等部门应当完善职业学校教师职称（职务）评聘制度和专业技术岗位管理制度，提高支撑本市重点产业领域的高水平专业高级专业技术岗位的比例。
并列两项任务
-/
def check_7886f47ea6fe_17 : Rule := ⟨"教育、人力资源社会保障等部门", "完善职业学校教师职称（职务）评聘制度和专业技术岗位管理制度", "提高支撑本市重点产业领域的高水平专业高级专业技术岗位的比例", []⟩
theorem rule_7886f47ea6fe_17 (x : Record) :
    review check_7886f47ea6fe_17 x = .missing ↔ gap check_7886f47ea6fe_17 x :=
  missing_iff check_7886f47ea6fe_17 x
example : tests check_7886f47ea6fe_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当加强职业教育科研力量建设，实施科研和教学成果激励。
并列两项任务
-/
def check_7886f47ea6fe_19 : Rule := ⟨"市、区县（自治县）人民政府", "加强职业教育科研力量建设", "实施科研和教学成果激励", []⟩
theorem rule_7886f47ea6fe_19 (x : Record) :
    review check_7886f47ea6fe_19 x = .missing ↔ gap check_7886f47ea6fe_19 x :=
  missing_iff check_7886f47ea6fe_19 x
example : tests check_7886f47ea6fe_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十五条（节选）　用人单位应当发挥主体作用，组织职工开展职业培训、职业技能竞赛，提高职工技术技能水平和创新能力。
并列三项任务
-/
def check_7886f47ea6fe_25 : Rule := ⟨"用人单位", "发挥主体作用", "组织职工开展职业培训、职业技能竞赛", ["提高职工技术技能水平和创新能力"]⟩
theorem rule_7886f47ea6fe_25 (x : Record) :
    review check_7886f47ea6fe_25 x = .missing ↔ gap check_7886f47ea6fe_25 x :=
  missing_iff check_7886f47ea6fe_25 x
example : tests check_7886f47ea6fe_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十一条（节选）　审计机关应当建立与监察机关、检察机关等的工作协作机制，加强监督部门协调配合。
并列两项任务
-/
def check_81c1be8200d1_31 : Rule := ⟨"审计机关", "建立与监察机关、检察机关等的工作协作机制", "加强监督部门协调配合", []⟩
theorem rule_81c1be8200d1_31 (x : Record) :
    review check_81c1be8200d1_31 x = .missing ↔ gap check_81c1be8200d1_31 x :=
  missing_iff check_81c1be8200d1_31 x
example : tests check_81c1be8200d1_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十八条（节选）　市、区县（自治县）人民政府应当完善进城务工人员未成年子女入学、招生、住房等政策措施，保障未成年子女在父母务工地就近入（托）学、参加考试、居住。
并列两项任务
-/
def check_c88e19429304_38 : Rule := ⟨"市、区县（自治县）人民政府", "完善进城务工人员未成年子女入学、招生、住房等政策措施", "保障未成年子女在父母务工地就近入（托）学、参加考试、居住", []⟩
theorem rule_c88e19429304_38 (x : Record) :
    review check_c88e19429304_38 x = .missing ↔ gap check_c88e19429304_38 x :=
  missing_iff check_c88e19429304_38 x
example : tests check_c88e19429304_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第五条（节选）　用人单位应当提供公平的就业机会，保障劳动者合法权益。
并列两项任务
-/
def check_e3ea40d64a96_5 : Rule := ⟨"用人单位", "提供公平的就业机会", "保障劳动者合法权益", []⟩
theorem rule_e3ea40d64a96_5 (x : Record) :
    review check_e3ea40d64a96_5 x = .missing ↔ gap check_e3ea40d64a96_5 x :=
  missing_iff check_e3ea40d64a96_5 x
example : tests check_e3ea40d64a96_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第六条（节选）　市、区县（自治县）人民政府应当设立统一的统筹城乡就业工作协调机构，建立相应的工作协调机制，明确各成员单位工作职责，实施促进就业目标责任考核制度，协调解决本行政区域促进就业工作中的重大问题。
并列五项任务
-/
def check_e3ea40d64a96_6 : Rule := ⟨"市、区县（自治县）人民政府", "设立统一的统筹城乡就业工作协调机构", "建立相应的工作协调机制", ["明确各成员单位工作职责", "实施促进就业目标责任考核制度", "协调解决本行政区域促进就业工作中的重大问题"]⟩
theorem rule_e3ea40d64a96_6 (x : Record) :
    review check_e3ea40d64a96_6 x = .missing ↔ gap check_e3ea40d64a96_6 x :=
  missing_iff check_e3ea40d64a96_6 x
example : tests check_e3ea40d64a96_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当完善进城务工人员户籍迁移、子女就学、公共卫生、住房租购和社会保障等政策措施，维护进城务工人员合法权益。
并列两项任务
-/
def check_e3ea40d64a96_15 : Rule := ⟨"市、区县（自治县）人民政府", "完善进城务工人员户籍迁移、子女就学、公共卫生、住房租购和社会保障等政策措施", "维护进城务工人员合法权益", []⟩
theorem rule_e3ea40d64a96_15 (x : Record) :
    review check_e3ea40d64a96_15 x = .missing ↔ gap check_e3ea40d64a96_15 x :=
  missing_iff check_e3ea40d64a96_15 x
example : tests check_e3ea40d64a96_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十六条（节选）　市、区县（自治县）人民政府及有关部门应当建立和完善促进高校毕业生就业服务体系，建立高校毕业生就业见习制度，加强高校毕业生见习基地建设，引导高校毕业生到城乡基层、非公有制企业和中小企业就业，鼓励高校毕业生自主创业。
并列五项任务
-/
def check_e3ea40d64a96_16 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "建立和完善促进高校毕业生就业服务体系", "建立高校毕业生就业见习制度", ["加强高校毕业生见习基地建设", "引导高校毕业生到城乡基层、非公有制企业和中小企业就业", "鼓励高校毕业生自主创业"]⟩
theorem rule_e3ea40d64a96_16 (x : Record) :
    review check_e3ea40d64a96_16 x = .missing ↔ gap check_e3ea40d64a96_16 x :=
  missing_iff check_e3ea40d64a96_16 x
example : tests check_e3ea40d64a96_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十八条（节选）　公共就业服务机构应当加强对有创业愿望和具备创业条件劳动者的创业指导，提供项目开发、创业培训、创业咨询、跟踪扶持等服务。
并列两项任务
-/
def check_e3ea40d64a96_18 : Rule := ⟨"公共就业服务机构", "加强对有创业愿望和具备创业条件劳动者的创业指导", "提供项目开发、创业培训、创业咨询、跟踪扶持等服务", []⟩
theorem rule_e3ea40d64a96_18 (x : Record) :
    review check_e3ea40d64a96_18 x = .missing ↔ gap check_e3ea40d64a96_18 x :=
  missing_iff check_e3ea40d64a96_18 x
example : tests check_e3ea40d64a96_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十四条（节选）　市、区县（自治县）人民政府应当加强人力资源市场信息网络及相关设施建设，构建互联互通、安全可靠、统一规范的人力资源市场信息服务体系。
并列两项任务
-/
def check_e3ea40d64a96_24 : Rule := ⟨"市、区县（自治县）人民政府", "加强人力资源市场信息网络及相关设施建设", "构建互联互通、安全可靠、统一规范的人力资源市场信息服务体系", []⟩
theorem rule_e3ea40d64a96_24 (x : Record) :
    review check_e3ea40d64a96_24 x = .missing ↔ gap check_e3ea40d64a96_24 x :=
  missing_iff check_e3ea40d64a96_24 x
example : tests check_e3ea40d64a96_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十五条（节选）　市、区县（自治县）人民政府应当建立健全覆盖全市街道（乡镇）、社区（村）的公共就业服务体系，设立相应的公共就业服务机构。
并列两项任务
-/
def check_e3ea40d64a96_25 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全覆盖全市街道（乡镇）、社区（村）的公共就业服务体系", "设立相应的公共就业服务机构", []⟩
theorem rule_e3ea40d64a96_25 (x : Record) :
    review check_e3ea40d64a96_25 x = .missing ↔ gap check_e3ea40d64a96_25 x :=
  missing_iff check_e3ea40d64a96_25 x
example : tests check_e3ea40d64a96_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十七条（节选）　市、区县（自治县）文化和旅游主管部门应当加强对川剧艺术表演团体的指导，完善川剧创作演出评价机制，提升川剧艺术创作水平；
并列三项任务
-/
def check_4efb20da22f9_17 : Rule := ⟨"市、区县（自治县）文化和旅游主管部门", "加强对川剧艺术表演团体的指导", "完善川剧创作演出评价机制", ["提升川剧艺术创作水平"]⟩
theorem rule_4efb20da22f9_17 (x : Record) :
    review check_4efb20da22f9_17 x = .missing ↔ gap check_4efb20da22f9_17 x :=
  missing_iff check_4efb20da22f9_17 x
example : tests check_4efb20da22f9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十九条（节选）　市、区县（自治县）文化和旅游主管部门应当支持川剧艺术表演团体开拓演出市场，开展驻场演出、巡回演出、展演汇演等。
并列两项任务
-/
def check_4efb20da22f9_19 : Rule := ⟨"市、区县（自治县）文化和旅游主管部门", "支持川剧艺术表演团体开拓演出市场", "开展驻场演出、巡回演出、展演汇演等", []⟩
theorem rule_4efb20da22f9_19 (x : Record) :
    review check_4efb20da22f9_19 x = .missing ↔ gap check_4efb20da22f9_19 x :=
  missing_iff check_4efb20da22f9_19 x
example : tests check_4efb20da22f9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十二条（节选）　市、区县（自治县）人民政府及其文化旅游、教育、广播电视等有关部门应当加大宣传力度，组织开展川剧传播推广、展示展演等活动，提高川剧文化影响力。
并列三项任务
-/
def check_4efb20da22f9_22 : Rule := ⟨"市、区县（自治县）人民政府及其文化旅游、教育、广播电视等有关部门", "加大宣传力度", "组织开展川剧传播推广、展示展演等活动", ["提高川剧文化影响力"]⟩
theorem rule_4efb20da22f9_22 (x : Record) :
    review check_4efb20da22f9_22 x = .missing ↔ gap check_4efb20da22f9_22 x :=
  missing_iff check_4efb20da22f9_22 x
example : tests check_4efb20da22f9_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十三条（节选）　市、区县（自治县）文化和旅游等有关部门应当加强川剧文献档案、剧目表演、声腔曲牌、影音资料等数字化建设，建立川剧资源数据库和信息共享交流网络平台，开展数字化保护与传承。
并列三项任务
-/
def check_4efb20da22f9_23 : Rule := ⟨"市、区县（自治县）文化和旅游等有关部门", "加强川剧文献档案、剧目表演、声腔曲牌、影音资料等数字化建设", "建立川剧资源数据库和信息共享交流网络平台", ["开展数字化保护与传承"]⟩
theorem rule_4efb20da22f9_23 (x : Record) :
    review check_4efb20da22f9_23 x = .missing ↔ gap check_4efb20da22f9_23 x :=
  missing_iff check_4efb20da22f9_23 x
example : tests check_4efb20da22f9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十二条（节选）　教育、科技、经济信息等部门应当支持普通高等学校、职业学校、科研机构和企业开展基础性、通用性、前瞻性的工业设计理论研究和技术研发，推动工业设计科研成果的转化利用。
并列两项任务
-/
def check_0603ba94536e_12 : Rule := ⟨"教育、科技、经济信息等部门", "支持普通高等学校、职业学校、科研机构和企业开展基础性、通用性、前瞻性的工业设计理论研究和技术研发", "推动工业设计科研成果的转化利用", []⟩
theorem rule_0603ba94536e_12 (x : Record) :
    review check_0603ba94536e_12 x = .missing ↔ gap check_0603ba94536e_12 x :=
  missing_iff check_0603ba94536e_12 x
example : tests check_0603ba94536e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十三条（节选）　教育、经济信息、人力社保等部门应当完善工业设计人才评价、培养、激励、流动、服务保障机制，加强工业设计专业化人才队伍建设。
并列两项任务
-/
def check_0603ba94536e_13 : Rule := ⟨"教育、经济信息、人力社保等部门", "完善工业设计人才评价、培养、激励、流动、服务保障机制", "加强工业设计专业化人才队伍建设", []⟩
theorem rule_0603ba94536e_13 (x : Record) :
    review check_0603ba94536e_13 x = .missing ↔ gap check_0603ba94536e_13 x :=
  missing_iff check_0603ba94536e_13 x
example : tests check_0603ba94536e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十五条（节选）　市、区县（自治县）人民政府及其有关部门应当支持举办工业设计比赛、论坛、展会，引进国内外知名设计品牌活动，建设具有国际影响力的专业活动交流平台。
并列三项任务
-/
def check_0603ba94536e_15 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "支持举办工业设计比赛、论坛、展会", "引进国内外知名设计品牌活动", ["建设具有国际影响力的专业活动交流平台"]⟩
theorem rule_0603ba94536e_15 (x : Record) :
    review check_0603ba94536e_15 x = .missing ↔ gap check_0603ba94536e_15 x :=
  missing_iff check_0603ba94536e_15 x
example : tests check_0603ba94536e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十七条（节选）　市、区县（自治县）人民政府及其有关部门应当支持和指导企业、工业设计机构将工业设计应用于外观造型、功能创新、结构优化、新材料应用等环节，推动装备制造、电子信息、消费品等产业提质增效；
并列两项任务
-/
def check_0603ba94536e_17 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "支持和指导企业、工业设计机构将工业设计应用于外观造型、功能创新、结构优化、新材料应用等环节", "推动装备制造、电子信息、消费品等产业提质增效", []⟩
theorem rule_0603ba94536e_17 (x : Record) :
    review check_0603ba94536e_17 x = .missing ↔ gap check_0603ba94536e_17 x :=
  missing_iff check_0603ba94536e_17 x
example : tests check_0603ba94536e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十八条（节选）　城市管理、交通运输、民政、卫生健康等部门应当支持和指导企业、工业设计机构运用设计思维，促进工业设计在城市管理、交通、养老、医疗等公共服务领域的应用。
并列两项任务
-/
def check_0603ba94536e_18 : Rule := ⟨"城市管理、交通运输、民政、卫生健康等部门", "支持和指导企业、工业设计机构运用设计思维", "促进工业设计在城市管理、交通、养老、医疗等公共服务领域的应用", []⟩
theorem rule_0603ba94536e_18 (x : Record) :
    review check_0603ba94536e_18 x = .missing ↔ gap check_0603ba94536e_18 x :=
  missing_iff check_0603ba94536e_18 x
example : tests check_0603ba94536e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及其有关部门应当加强工业设计知识产权保护，提供知识产权检索、咨询、申请、注册、登记、维权等公共服务。
并列两项任务
-/
def check_0603ba94536e_21 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强工业设计知识产权保护", "提供知识产权检索、咨询、申请、注册、登记、维权等公共服务", []⟩
theorem rule_0603ba94536e_21 (x : Record) :
    review check_0603ba94536e_21 x = .missing ↔ gap check_0603ba94536e_21 x :=
  missing_iff check_0603ba94536e_21 x
example : tests check_0603ba94536e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十一条（节选）　行业协会商会等社会团体应当发挥行业自律作用，指导和支持会员参与平安建设，协助行业主管部门开展平安建设相关工作。
并列三项任务
-/
def check_0efdf1de99bd_11 : Rule := ⟨"行业协会商会等社会团体", "发挥行业自律作用", "指导和支持会员参与平安建设", ["协助行业主管部门开展平安建设相关工作"]⟩
theorem rule_0efdf1de99bd_11 (x : Record) :
    review check_0efdf1de99bd_11 x = .missing ↔ gap check_0efdf1de99bd_11 x :=
  missing_iff check_0efdf1de99bd_11 x
example : tests check_0efdf1de99bd_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十七条（节选）　平安建设统筹协调机构成员单位应当建立健全安全稳定风险隐患排查机制，组织本行业本系统加强对重点区域、重点行业、重点人群的全面排查、滚动排查和专项排查。
并列两项任务
-/
def check_0efdf1de99bd_17 : Rule := ⟨"平安建设统筹协调机构成员单位", "建立健全安全稳定风险隐患排查机制", "组织本行业本系统加强对重点区域、重点行业、重点人群的全面排查、滚动排查和专项排查", []⟩
theorem rule_0efdf1de99bd_17 (x : Record) :
    review check_0efdf1de99bd_17 x = .missing ↔ gap check_0efdf1de99bd_17 x :=
  missing_iff check_0efdf1de99bd_17 x
example : tests check_0efdf1de99bd_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十一条（节选）　平安建设统筹协调机构及其成员单位应当加强安全稳定风险隐患协同防控，建立健全信息互通和资源共享机制、重大安全稳定风险隐患联合研判机制、重大疑难问题联合会商机制、重点任务联合督查督办机制、突发案（事）件和事故联合处置机制，提升风险隐患防控、化解和处置整体合力。
并列三项任务
-/
def check_0efdf1de99bd_21 : Rule := ⟨"平安建设统筹协调机构及其成员单位", "加强安全稳定风险隐患协同防控", "建立健全信息互通和资源共享机制、重大安全稳定风险隐患联合研判机制、重大疑难问题联合会商机制、重点任务联合督查督办机制、突发案（事）件和事故联合处置机制", ["提升风险隐患防控、化解和处置整体合力"]⟩
theorem rule_0efdf1de99bd_21 (x : Record) :
    review check_0efdf1de99bd_21 x = .missing ↔ gap check_0efdf1de99bd_21 x :=
  missing_iff check_0efdf1de99bd_21 x
example : tests check_0efdf1de99bd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十三条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当加强平安建设宣传和教育，普及平安建设知识。
并列两项任务
-/
def check_0efdf1de99bd_23 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", "加强平安建设宣传和教育", "普及平安建设知识", []⟩
theorem rule_0efdf1de99bd_23 (x : Record) :
    review check_0efdf1de99bd_23 x = .missing ↔ gap check_0efdf1de99bd_23 x :=
  missing_iff check_0efdf1de99bd_23 x
example : tests check_0efdf1de99bd_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十六条（节选）　国家机关、人民团体、企业事业单位应当加强内部治安保卫工作，完善和落实巡逻检查、守卫防护、要害保卫、治安隐患和问题排查处理等各项制度。
并列两项任务
-/
def check_0efdf1de99bd_26 : Rule := ⟨"国家机关、人民团体、企业事业单位", "加强内部治安保卫工作", "完善和落实巡逻检查、守卫防护、要害保卫、治安隐患和问题排查处理等各项制度", []⟩
theorem rule_0efdf1de99bd_26 (x : Record) :
    review check_0efdf1de99bd_26 x = .missing ↔ gap check_0efdf1de99bd_26 x :=
  missing_iff check_0efdf1de99bd_26 x
example : tests check_0efdf1de99bd_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第二十九条（节选）　公安、民政、司法行政、卫生健康、人力社保等部门应当加强对吸毒人员、流浪乞讨人员、社区矫正对象等的服务管理，落实教育矫正、医疗救助、困难帮扶、职业培训、就业指导、心理疏导等措施，建立健全政府、社会、家庭相结合的服务管理体系。
并列三项任务
-/
def check_0efdf1de99bd_29 : Rule := ⟨"公安、民政、司法行政、卫生健康、人力社保等部门", "加强对吸毒人员、流浪乞讨人员、社区矫正对象等的服务管理", "落实教育矫正、医疗救助、困难帮扶、职业培训、就业指导、心理疏导等措施", ["建立健全政府、社会、家庭相结合的服务管理体系"]⟩
theorem rule_0efdf1de99bd_29 (x : Record) :
    review check_0efdf1de99bd_29 x = .missing ↔ gap check_0efdf1de99bd_29 x :=
  missing_iff check_0efdf1de99bd_29 x
example : tests check_0efdf1de99bd_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十六条（节选）　相关电子商务平台、企业应当建立健全利益分配、诉求表达处理机制，依法维护劳动者合法权益，加强对从业人员的安全教育和管理，提高风险识别和预警能力。
并列四项任务
-/
def check_0efdf1de99bd_36 : Rule := ⟨"相关电子商务平台、企业", "建立健全利益分配、诉求表达处理机制", "依法维护劳动者合法权益", ["加强对从业人员的安全教育和管理", "提高风险识别和预警能力"]⟩
theorem rule_0efdf1de99bd_36 (x : Record) :
    review check_0efdf1de99bd_36 x = .missing ↔ gap check_0efdf1de99bd_36 x :=
  missing_iff check_0efdf1de99bd_36 x
example : tests check_0efdf1de99bd_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十九条（节选）　网信、公安、大数据发展等部门应当建立健全网络综合治理体系，完善网络安全、数据安全和个人信息保护制度，建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置机制。
并列三项任务
-/
def check_0efdf1de99bd_39 : Rule := ⟨"网信、公安、大数据发展等部门", "建立健全网络综合治理体系", "完善网络安全、数据安全和个人信息保护制度", ["建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置机制"]⟩
theorem rule_0efdf1de99bd_39 (x : Record) :
    review check_0efdf1de99bd_39 x = .missing ↔ gap check_0efdf1de99bd_39 x :=
  missing_iff check_0efdf1de99bd_39 x
example : tests check_0efdf1de99bd_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十六条（节选）　各级人民政府以及有关部门、单位应当推动基层智治体系建设，健全与基层智治体系相适应的乡镇、街道管理体制机制，加强网格化服务管理，提供相应保障，提高平安建设的基层组织、基础工作、基本能力建设水平，提升基层治理效能。
并列六项任务
-/
def check_0efdf1de99bd_46 : Rule := ⟨"各级人民政府以及有关部门、单位", "推动基层智治体系建设", "健全与基层智治体系相适应的乡镇、街道管理体制机制", ["加强网格化服务管理", "提供相应保障", "提高平安建设的基层组织、基础工作、基本能力建设水平", "提升基层治理效能"]⟩
theorem rule_0efdf1de99bd_46 (x : Record) :
    review check_0efdf1de99bd_46 x = .missing ↔ gap check_0efdf1de99bd_46 x :=
  missing_iff check_0efdf1de99bd_46 x
example : tests check_0efdf1de99bd_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第六条（节选）　市、区县（自治县）人民政府应当鼓励建筑节能的科学研究和技术开发，推广应用节能型建筑技术，促进可再生能源在民用建筑中的开发利用，发挥社会中介组织在推进建筑节能工作中的作用。
并列四项任务
-/
def check_16d9b2888cc0_6 : Rule := ⟨"市、区县（自治县）人民政府", "鼓励建筑节能的科学研究和技术开发", "推广应用节能型建筑技术", ["促进可再生能源在民用建筑中的开发利用", "发挥社会中介组织在推进建筑节能工作中的作用"]⟩
theorem rule_16d9b2888cc0_6 (x : Record) :
    review check_16d9b2888cc0_6 x = .missing ↔ gap check_16d9b2888cc0_6 x :=
  missing_iff check_16d9b2888cc0_6 x
example : tests check_16d9b2888cc0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当建立健全开发区财政体制，完善开发区财政预算管理和核算制度，明确投入和收益分配机制，支持和促进开发区发展。
并列四项任务
-/
def check_319d75fe0530_19 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全开发区财政体制", "完善开发区财政预算管理和核算制度", ["明确投入和收益分配机制", "支持和促进开发区发展"]⟩
theorem rule_319d75fe0530_19 (x : Record) :
    review check_319d75fe0530_19 x = .missing ↔ gap check_319d75fe0530_19 x :=
  missing_iff check_319d75fe0530_19 x
example : tests check_319d75fe0530_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十条（节选）　开发区管理机构应当加强统计基础建设，落实开发区统计工作的具体责任。
并列两项任务
-/
def check_319d75fe0530_20 : Rule := ⟨"开发区管理机构", "加强统计基础建设", "落实开发区统计工作的具体责任", []⟩
theorem rule_319d75fe0530_20 (x : Record) :
    review check_319d75fe0530_20 x = .missing ↔ gap check_319d75fe0530_20 x :=
  missing_iff check_319d75fe0530_20 x
example : tests check_319d75fe0530_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及其有关部门应当加强对开发区用地情况的监管，加强土地利用动态巡查，实施土地节约集约利用评价，督促开发区合理高效用地。
并列四项任务
-/
def check_319d75fe0530_27 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强对开发区用地情况的监管", "加强土地利用动态巡查", ["实施土地节约集约利用评价", "督促开发区合理高效用地"]⟩
theorem rule_319d75fe0530_27 (x : Record) :
    review check_319d75fe0530_27 x = .missing ↔ gap check_319d75fe0530_27 x :=
  missing_iff check_319d75fe0530_27 x
example : tests check_319d75fe0530_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十五条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当统筹推进开发区降碳、减污，发展高效节能、先进环保和资源循环利用产业。
并列两项任务
-/
def check_319d75fe0530_35 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", "统筹推进开发区降碳、减污", "发展高效节能、先进环保和资源循环利用产业", []⟩
theorem rule_319d75fe0530_35 (x : Record) :
    review check_319d75fe0530_35 x = .missing ↔ gap check_319d75fe0530_35 x :=
  missing_iff check_319d75fe0530_35 x
example : tests check_319d75fe0530_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
