import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十一条（节选）　市人民政府发展改革、交通运输、商务、口岸等主管部门应当推动联运转运设施建设，支持具备条件的港口航运、铁路货运、航空寄递、货运代理企业等向多式联运经营人转变，促进多式联运发展。
并列三项任务
-/
def check_a847682e649c_11 : Rule := ⟨"市人民政府发展改革、交通运输、商务、口岸等主管部门", "推动联运转运设施建设", "支持具备条件的港口航运、铁路货运、航空寄递、货运代理企业等向多式联运经营人转变", ["促进多式联运发展"]⟩
theorem rule_a847682e649c_11 (x : Record) :
    review check_a847682e649c_11 x = .missing ↔ gap check_a847682e649c_11 x :=
  missing_iff check_a847682e649c_11 x
example : tests check_a847682e649c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十二条（节选）　市人民政府发展改革、商务等主管部门应当优化冷链物流布局，完善重点产业冷链物流体系，推进建设国家骨干冷链物流基地，推动冷链物流成为本市特色产业。
并列四项任务
-/
def check_a847682e649c_22 : Rule := ⟨"市人民政府发展改革、商务等主管部门", "优化冷链物流布局", "完善重点产业冷链物流体系", ["推进建设国家骨干冷链物流基地", "推动冷链物流成为本市特色产业"]⟩
theorem rule_a847682e649c_22 (x : Record) :
    review check_a847682e649c_22 x = .missing ↔ gap check_a847682e649c_22 x :=
  missing_iff check_a847682e649c_22 x
example : tests check_a847682e649c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第二十四条（节选）　市人民政府商务主管部门、市邮政管理部门应当推动本市跨境电子商务、国际快递等发展，推进跨境电子商务综合试验区建设。
并列两项任务
-/
def check_a847682e649c_24 : Rule := ⟨"市人民政府商务主管部门、市邮政管理部门", "推动本市跨境电子商务、国际快递等发展", "推进跨境电子商务综合试验区建设", []⟩
theorem rule_a847682e649c_24 (x : Record) :
    review check_a847682e649c_24 x = .missing ↔ gap check_a847682e649c_24 x :=
  missing_iff check_a847682e649c_24 x
example : tests check_a847682e649c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十六条（节选）　市及区（市）县人民政府应当制定扶持政策，支持企业上市、挂牌、融资。
并列两项任务
-/
def check_69e62f032dd4_16 : Rule := ⟨"市及区（市）县人民政府", "制定扶持政策", "支持企业上市、挂牌、融资", []⟩
theorem rule_69e62f032dd4_16 (x : Record) :
    review check_69e62f032dd4_16 x = .missing ↔ gap check_69e62f032dd4_16 x :=
  missing_iff check_69e62f032dd4_16 x
example : tests check_69e62f032dd4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第六条（节选）　医学会、医师协会、护理学会等行业学会、协会应当加强行业自律，引导、促进医疗机构及其医务人员加强医德医风建设，提高医疗服务水平和质量。
并列三项任务
-/
def check_f52d7f10f5c5_6 : Rule := ⟨"医学会、医师协会、护理学会等行业学会、协会", "加强行业自律", "引导、促进医疗机构及其医务人员加强医德医风建设", ["提高医疗服务水平和质量"]⟩
theorem rule_f52d7f10f5c5_6 (x : Record) :
    review check_f52d7f10f5c5_6 x = .missing ↔ gap check_f52d7f10f5c5_6 x :=
  missing_iff check_f52d7f10f5c5_6 x
example : tests check_f52d7f10f5c5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十九条（节选）　乡镇人民政府、街道办事处、居（村）民委员会应当明确专兼职爱国卫生工作人员，推进城乡环境卫生综合整治，开展健康知识科普，倡导居（村）民养成文明健康、绿色环保的生活方式。
并列四项任务
-/
def check_39094a5725f9_19 : Rule := ⟨"乡镇人民政府、街道办事处、居（村）民委员会", "明确专兼职爱国卫生工作人员", "推进城乡环境卫生综合整治", ["开展健康知识科普", "倡导居（村）民养成文明健康、绿色环保的生活方式"]⟩
theorem rule_39094a5725f9_19 (x : Record) :
    review check_39094a5725f9_19 x = .missing ↔ gap check_39094a5725f9_19 x :=
  missing_iff check_39094a5725f9_19 x
example : tests check_39094a5725f9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十七条（节选）　市、区（市）县人民政府及其有关部门应当规范对外商投资企业的行政检查活动，统筹安全生产、环境保护、产品质量等涉企执法检查事项。
并列两项任务
-/
def check_f976b1814a85_27 : Rule := ⟨"市、区（市）县人民政府及其有关部门", "规范对外商投资企业的行政检查活动", "统筹安全生产、环境保护、产品质量等涉企执法检查事项", []⟩
theorem rule_f976b1814a85_27 (x : Record) :
    review check_f976b1814a85_27 x = .missing ↔ gap check_f976b1814a85_27 x :=
  missing_iff check_f976b1814a85_27 x
example : tests check_f976b1814a85_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四十三条（节选）　负有安全生产监督管理职责的部门应当建立举报奖励制度，完善处置流程。
并列两项任务
-/
def check_a35407d43299_43 : Rule := ⟨"负有安全生产监督管理职责的部门", "建立举报奖励制度", "完善处置流程", []⟩
theorem rule_a35407d43299_43 (x : Record) :
    review check_a35407d43299_43 x = .missing ↔ gap check_a35407d43299_43 x :=
  missing_iff check_a35407d43299_43 x
example : tests check_a35407d43299_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十三条（节选）　教育主管部门、学校和其他教育机构应当加强青少年学生志愿服务意识的培养，鼓励和支持高等院校、中等职业学校和普通中学学生利用课余时间参加志愿服务活动。
并列两项任务
-/
def check_674908747713_33 : Rule := ⟨"教育主管部门、学校和其他教育机构", "加强青少年学生志愿服务意识的培养", "鼓励和支持高等院校、中等职业学校和普通中学学生利用课余时间参加志愿服务活动", []⟩
theorem rule_674908747713_33 (x : Record) :
    review check_674908747713_33 x = .missing ↔ gap check_674908747713_33 x :=
  missing_iff check_674908747713_33 x
example : tests check_674908747713_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十五条（节选）　有关部门、志愿服务组织应当建立志愿服务信息平台，完善志愿服务信息统计、公开和共享工作制度。
并列两项任务
-/
def check_674908747713_35 : Rule := ⟨"有关部门、志愿服务组织", "建立志愿服务信息平台", "完善志愿服务信息统计、公开和共享工作制度", []⟩
theorem rule_674908747713_35 (x : Record) :
    review check_674908747713_35 x = .missing ↔ gap check_674908747713_35 x :=
  missing_iff check_674908747713_35 x
example : tests check_674908747713_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第九条（节选）　市及有关区（市）县人民政府水行政主管部门应当建立健全水资源管理日常检查制度和投诉举报制度，加强对违反水资源管理行为的监督检查和处理。
并列两项任务
-/
def check_0e48293ea89e_9 : Rule := ⟨"市及有关区（市）县人民政府水行政主管部门", "建立健全水资源管理日常检查制度和投诉举报制度", "加强对违反水资源管理行为的监督检查和处理", []⟩
theorem rule_0e48293ea89e_9 (x : Record) :
    review check_0e48293ea89e_9 x = .missing ↔ gap check_0e48293ea89e_9 x :=
  missing_iff check_0e48293ea89e_9 x
example : tests check_0e48293ea89e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十二条（节选）　市及有关区（市）县人民政府应当建立健全饮用水水源地保护补偿机制，促进水源地保护区经济社会发展。
并列两项任务
-/
def check_0e48293ea89e_22 : Rule := ⟨"市及有关区（市）县人民政府", "建立健全饮用水水源地保护补偿机制", "促进水源地保护区经济社会发展", []⟩
theorem rule_0e48293ea89e_22 (x : Record) :
    review check_0e48293ea89e_22 x = .missing ↔ gap check_0e48293ea89e_22 x :=
  missing_iff check_0e48293ea89e_22 x
example : tests check_0e48293ea89e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十四条（节选）　市人民政府应当组织生态环境、城市管理、交通运输等主管部门和海事管理机构定期召开联席会议，评估联合机制运行情况，并协调解决联合监管中的突出问题。
并列三项任务
-/
def check_5dad91f0e2d5_44 : Rule := ⟨"市人民政府", "组织生态环境、城市管理、交通运输等主管部门和海事管理机构定期召开联席会议", "评估联合机制运行情况", ["并协调解决联合监管中的突出问题"]⟩
theorem rule_5dad91f0e2d5_44 (x : Record) :
    review check_5dad91f0e2d5_44 x = .missing ↔ gap check_5dad91f0e2d5_44 x :=
  missing_iff check_5dad91f0e2d5_44 x
example : tests check_5dad91f0e2d5_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第四条（节选）　市及区（市）县人民政府应当加强对湿地保护工作的领导，建立湿地保护联席会议制度，协调解决湿地保护工作中的重大、争议事项。
并列三项任务
-/
def check_417873be954a_4 : Rule := ⟨"市及区（市）县人民政府", "加强对湿地保护工作的领导", "建立湿地保护联席会议制度", ["协调解决湿地保护工作中的重大、争议事项"]⟩
theorem rule_417873be954a_4 (x : Record) :
    review check_417873be954a_4 x = .missing ↔ gap check_417873be954a_4 x :=
  missing_iff check_417873be954a_4 x
example : tests check_417873be954a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十六条（节选）　企业事业单位和其他生产经营者应当建立健全环境保护责任制度，明确负责人和环境保护岗位等相关人员的责任。
并列两项任务
-/
def check_320925f3caed_36 : Rule := ⟨"企业事业单位和其他生产经营者", "建立健全环境保护责任制度", "明确负责人和环境保护岗位等相关人员的责任", []⟩
theorem rule_320925f3caed_36 (x : Record) :
    review check_320925f3caed_36 x = .missing ↔ gap check_320925f3caed_36 x :=
  missing_iff check_320925f3caed_36 x
example : tests check_320925f3caed_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十三条（节选）　市及区（市）县人民政府农业农村、商务等主管部门应当加强对蔬菜生产基地、农贸市场、农产品批发市场、标准化菜场、超市的管理，组织净菜上市。
并列两项任务
-/
def check_4f9a76a581cd_23 : Rule := ⟨"市及区（市）县人民政府农业农村、商务等主管部门", "加强对蔬菜生产基地、农贸市场、农产品批发市场、标准化菜场、超市的管理", "组织净菜上市", []⟩
theorem rule_4f9a76a581cd_23 (x : Record) :
    review check_4f9a76a581cd_23 x = .missing ↔ gap check_4f9a76a581cd_23 x :=
  missing_iff check_4f9a76a581cd_23 x
example : tests check_4f9a76a581cd_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第八条（节选）　市及区（市）县人民政府知识产权主管部门、知识产权管理部门应当鼓励和支持企业、高等学校、科研院所等建立健全覆盖知识产权产生、获得、维护、风险管理、开发利用等全链条的管理制度体系，加强知识产权规范化管理。
并列两项任务
-/
def check_7c7a67370032_8 : Rule := ⟨"市及区（市）县人民政府知识产权主管部门、知识产权管理部门", "鼓励和支持企业、高等学校、科研院所等建立健全覆盖知识产权产生、获得、维护、风险管理、开发利用等全链条的管理制度体系", "加强知识产权规范化管理", []⟩
theorem rule_7c7a67370032_8 (x : Record) :
    review check_7c7a67370032_8 x = .missing ↔ gap check_7c7a67370032_8 x :=
  missing_iff check_7c7a67370032_8 x
example : tests check_7c7a67370032_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第二十三条（节选）　市、区（市）县人民政府及其有关部门应当促进庄河剪纸、复州皮影戏、大连贝雕等非物质文化遗产以及老字号、中医药等领域的知识产权运用，支持企事业单位、社会团体和个人利用知识产权相关制度实现文化传承和创新发展。
并列两项任务
-/
def check_7c7a67370032_23 : Rule := ⟨"市、区（市）县人民政府及其有关部门", "促进庄河剪纸、复州皮影戏、大连贝雕等非物质文化遗产以及老字号、中医药等领域的知识产权运用", "支持企事业单位、社会团体和个人利用知识产权相关制度实现文化传承和创新发展", []⟩
theorem rule_7c7a67370032_23 (x : Record) :
    review check_7c7a67370032_23 x = .missing ↔ gap check_7c7a67370032_23 x :=
  missing_iff check_7c7a67370032_23 x
example : tests check_7c7a67370032_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第二十四条（节选）　市、区（市）县人民政府及其有关部门应当加强对地理标志的培育，鼓励申请注册地理标志集体商标、证明商标和申请地理标志产品保护，发挥经营主体、行业组织、产业联盟的作用，培育有品牌影响力的地理标志产品和特色产业集群。
并列四项任务
-/
def check_7c7a67370032_24 : Rule := ⟨"市、区（市）县人民政府及其有关部门", "加强对地理标志的培育", "鼓励申请注册地理标志集体商标、证明商标和申请地理标志产品保护", ["发挥经营主体、行业组织、产业联盟的作用", "培育有品牌影响力的地理标志产品和特色产业集群"]⟩
theorem rule_7c7a67370032_24 (x : Record) :
    review check_7c7a67370032_24 x = .missing ↔ gap check_7c7a67370032_24 x :=
  missing_iff check_7c7a67370032_24 x
example : tests check_7c7a67370032_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第二十六条（节选）　市及区（市）县人民政府知识产权主管部门、知识产权管理部门应当依法保护数据采集、存储、加工、使用等过程中形成的著作权、专利权、商业秘密等知识产权，促进数据领域知识产权转化应用。
并列两项任务
-/
def check_7c7a67370032_26 : Rule := ⟨"市及区（市）县人民政府知识产权主管部门、知识产权管理部门", "依法保护数据采集、存储、加工、使用等过程中形成的著作权、专利权、商业秘密等知识产权", "促进数据领域知识产权转化应用", []⟩
theorem rule_7c7a67370032_26 (x : Record) :
    review check_7c7a67370032_26 x = .missing ↔ gap check_7c7a67370032_26 x :=
  missing_iff check_7c7a67370032_26 x
example : tests check_7c7a67370032_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十三条（节选）　市人民政府口岸主管部门应当协调推进国际贸易单一窗口建设，推动实现海关、海事、边检等监管部门之间信息互换、监管互认、执法互助。
并列两项任务
-/
def check_7ac28435bc4a_13 : Rule := ⟨"市人民政府口岸主管部门", "协调推进国际贸易单一窗口建设", "推动实现海关、海事、边检等监管部门之间信息互换、监管互认、执法互助", []⟩
theorem rule_7ac28435bc4a_13 (x : Record) :
    review check_7ac28435bc4a_13 x = .missing ↔ gap check_7ac28435bc4a_13 x :=
  missing_iff check_7ac28435bc4a_13 x
example : tests check_7ac28435bc4a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第二十一条（节选）　市、区（市）县人民政府及其有关部门应当深化政府、金融机构和经营主体金融服务对接机制，提高服务精准度；
并列两项任务
-/
def check_7ac28435bc4a_21 : Rule := ⟨"市、区（市）县人民政府及其有关部门", "深化政府、金融机构和经营主体金融服务对接机制", "提高服务精准度", []⟩
theorem rule_7ac28435bc4a_21 (x : Record) :
    review check_7ac28435bc4a_21 x = .missing ↔ gap check_7ac28435bc4a_21 x :=
  missing_iff check_7ac28435bc4a_21 x
example : tests check_7ac28435bc4a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第二十二条（节选）　市及区（市）县人民政府及其有关部门和乡镇人民政府、街道办事处、居民委员会、村民委员会应当组织开展地震应急知识的宣传普及活动和地震应急救援演练，提高公众的防震减灾意识和应对地震灾害能力。
并列两项任务
-/
def check_ed5be2a05b62_22 : Rule := ⟨"市及区（市）县人民政府及其有关部门和乡镇人民政府、街道办事处、居民委员会、村民委员会", "组织开展地震应急知识的宣传普及活动和地震应急救援演练", "提高公众的防震减灾意识和应对地震灾害能力", []⟩
theorem rule_ed5be2a05b62_22 (x : Record) :
    review check_ed5be2a05b62_22 x = .missing ↔ gap check_ed5be2a05b62_22 x :=
  missing_iff check_ed5be2a05b62_22 x
example : tests check_ed5be2a05b62_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
