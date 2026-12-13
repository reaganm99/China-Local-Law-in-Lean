import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十三条（节选）　不动产登记机构受理登记申请后，应当对申请材料进行查验，
对字限定与同案行为核对
-/
def check_bf55877ae53a_13 : Rule :=
  ⟨"不动产登记机构受理登记申请后，", false, .regarding, "申请材料", "进行", "查验"⟩
theorem rule_bf55877ae53a_13 (e : Evidence) :
    review check_bf55877ae53a_13 e = .matched ↔ confirmed check_bf55877ae53a_13 e :=
  matched_iff check_bf55877ae53a_13 e
example : tests check_bf55877ae53a_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十九条（节选）　学生的父母或者其他监护人应当与学校密切配合，
与字限定与同案行为核对
-/
def check_528fa7c693c3_19 : Rule :=
  ⟨"学生的父母或者其他监护人", false, .withParty, "学校密切", "配合", ""⟩
theorem rule_528fa7c693c3_19 (e : Evidence) :
    review check_528fa7c693c3_19 e = .matched ↔ confirmed check_528fa7c693c3_19 e :=
  matched_iff check_528fa7c693c3_19 e
example : tests check_528fa7c693c3_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十二条（节选）　提供服务应当在其经营场所的醒目位置公布其收费价目表，
在字限定与同案行为核对
-/
def check_af5ba4684db7_22 : Rule :=
  ⟨"提供服务", false, .setting, "其经营场所的醒目位置", "公布", "其收费价目表"⟩
theorem rule_af5ba4684db7_22 (e : Evidence) :
    review check_af5ba4684db7_22 e = .matched ↔ confirmed check_af5ba4684db7_22 e :=
  matched_iff check_af5ba4684db7_22 e
example : tests check_af5ba4684db7_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十七条（节选）　本市建立的产权交易市场和非上市企业股权托管登记中心，应当为中小企业产权交易和股权登记、托管、转让等提供指导和服务。
为字限定与同案行为核对
-/
def check_475433db1909_17 : Rule :=
  ⟨"本市建立的产权交易市场和非上市企业股权托管登记中心，", false, .forParty, "中小企业产权交易和股权登记、托管、转让等", "提供", "指导和服务"⟩
theorem rule_475433db1909_17 (e : Evidence) :
    review check_475433db1909_17 e = .matched ↔ confirmed check_475433db1909_17 e :=
  matched_iff check_475433db1909_17 e
example : tests check_475433db1909_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十七条（节选）　从事电子商务的企业在互联网上以商业广告等公示方式，对商品或者服务的质量、价格、售后责任等向消费者作出许诺的，其提供的商品或者服务的质量、价格、售后责任等应当与许诺相一致。
与字限定与同案行为核对
-/
def check_22cbefb63cac_17 : Rule :=
  ⟨"从事电子商务的企业在互联网上以商业广告等公示方式，对商品或者服务的质量、价格、售后责任等向消费者作出许诺的，其提供的商品或者服务的质量、价格、售后责任等", false, .withParty, "许诺", "相一致", ""⟩
theorem rule_22cbefb63cac_17 (e : Evidence) :
    review check_22cbefb63cac_17 e = .matched ↔ confirmed check_22cbefb63cac_17 e :=
  matched_iff check_22cbefb63cac_17 e
example : tests check_22cbefb63cac_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十条（节选）　本市应当与相关省市建立公共卫生事件联防联控机制，
与字限定与同案行为核对
-/
def check_ebc060a6c84f_10 : Rule :=
  ⟨"本市", false, .withParty, "相关省市", "建立", "公共卫生事件联防联控机制"⟩
theorem rule_ebc060a6c84f_10 (e : Evidence) :
    review check_ebc060a6c84f_10 e = .matched ↔ confirmed check_ebc060a6c84f_10 e :=
  matched_iff check_ebc060a6c84f_10 e
example : tests check_ebc060a6c84f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十条（节选）　市运输管理处、区运输管理机构应当对经营者的线路行车作业计划的执行情况进行监督检查。
对字限定与同案行为核对
-/
def check_af824487afce_20 : Rule :=
  ⟨"市运输管理处、区运输管理机构", false, .regarding, "经营者的线路行车作业计划的执行情况", "进行", "监督检查"⟩
theorem rule_af824487afce_20 (e : Evidence) :
    review check_af824487afce_20 e = .matched ↔ confirmed check_af824487afce_20 e :=
  matched_iff check_af824487afce_20 e
example : tests check_af824487afce_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十二条（节选）　国土空间规划的制定、实施应当与发展规划进行衔接协调，
与字限定与同案行为核对
-/
def check_0cdb7b1f3301_12 : Rule :=
  ⟨"国土空间规划的制定、实施", false, .withParty, "发展规划", "进行", "衔接协调"⟩
theorem rule_0cdb7b1f3301_12 (e : Evidence) :
    review check_0cdb7b1f3301_12 e = .matched ↔ confirmed check_0cdb7b1f3301_12 e :=
  matched_iff check_0cdb7b1f3301_12 e
example : tests check_0cdb7b1f3301_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第七条（节选）　外商投资企业应当为本企业工会提供必要的活动条件。
为字限定与同案行为核对
-/
def check_c9d2e14e3855_7 : Rule :=
  ⟨"外商投资企业", false, .forParty, "本企业工会", "提供", "必要的活动条件"⟩
theorem rule_c9d2e14e3855_7 (e : Evidence) :
    review check_c9d2e14e3855_7 e = .matched ↔ confirmed check_c9d2e14e3855_7 e :=
  matched_iff check_c9d2e14e3855_7 e
example : tests check_c9d2e14e3855_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十条（节选）　外国投资者投资市、区重点发展领域内的项目，市、区人民政府可以在权限范围内制定相关费用减免、用地指标保障等鼓励措施。
在字限定与同案行为核对
-/
def check_c9d2e14e3855_20 : Rule :=
  ⟨"外国投资者投资市、区重点发展领域内的项目，市、区人民政府", true, .setting, "权限范围内", "制定", "相关费用减免、用地指标保障等鼓励措施"⟩
theorem rule_c9d2e14e3855_20 (e : Evidence) :
    review check_c9d2e14e3855_20 e = .matched ↔ confirmed check_c9d2e14e3855_20 e :=
  matched_iff check_c9d2e14e3855_20 e
example : tests check_c9d2e14e3855_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七十二条（节选）　市人民政府应当与长三角区域相关省协商，
与字限定与同案行为核对
-/
def check_8cf39f0bccc5_72 : Rule :=
  ⟨"市人民政府", false, .withParty, "长三角区域相关省", "协商", ""⟩
theorem rule_8cf39f0bccc5_72 (e : Evidence) :
    review check_8cf39f0bccc5_72 e = .matched ↔ confirmed check_8cf39f0bccc5_72 e :=
  matched_iff check_8cf39f0bccc5_72 e
example : tests check_8cf39f0bccc5_72 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十三条（节选）　市和区、县人民政府的有关部门，乡、镇人民政府和街道办事处应当为归侨、侨眷的生产、就业提供指导、培训等方面的扶持与服务。
为字限定与同案行为核对
-/
def check_ddbce27c6e02_13 : Rule :=
  ⟨"市和区、县人民政府的有关部门，乡、镇人民政府和街道办事处", false, .forParty, "归侨、侨眷的生产、就业", "提供", "指导、培训等方面的扶持与服务"⟩
theorem rule_ddbce27c6e02_13 (e : Evidence) :
    review check_ddbce27c6e02_13 e = .matched ↔ confirmed check_ddbce27c6e02_13 e :=
  matched_iff check_ddbce27c6e02_13 e
example : tests check_ddbce27c6e02_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二十二条（节选）　教育行政部门应当在接到申诉的三十日内作出处理。
在字限定与同案行为核对
-/
def check_338df1f281c2_22 : Rule :=
  ⟨"教育行政部门", false, .setting, "接到申诉的三十日内", "作出", "处理"⟩
theorem rule_338df1f281c2_22 (e : Evidence) :
    review check_338df1f281c2_22 e = .matched ↔ confirmed check_338df1f281c2_22 e :=
  matched_iff check_338df1f281c2_22 e
example : tests check_338df1f281c2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第十条（节选）　司法机关应当对不通晓汉语、汉文的诉讼参与人提供翻译。
对字限定与同案行为核对
-/
def check_6ff44c957235_10 : Rule :=
  ⟨"司法机关", false, .regarding, "不通晓汉语、汉文的诉讼参与人", "提供", "翻译"⟩
theorem rule_6ff44c957235_10 (e : Evidence) :
    review check_6ff44c957235_10 e = .matched ↔ confirmed check_6ff44c957235_10 e :=
  matched_iff check_6ff44c957235_10 e
example : tests check_6ff44c957235_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第六条（节选）　市和区人民政府对居民委员会的工作给予指导，其职能部门应当对居民委员会的工作给予支持和帮助。
对字限定与同案行为核对
-/
def check_142b5a1330fc_6 : Rule :=
  ⟨"市和区人民政府对居民委员会的工作给予指导，其职能部门", false, .regarding, "居民委员会的工作", "给予", "支持和帮助"⟩
theorem rule_142b5a1330fc_6 (e : Evidence) :
    review check_142b5a1330fc_6 e = .matched ↔ confirmed check_142b5a1330fc_6 e :=
  matched_iff check_142b5a1330fc_6 e
example : tests check_142b5a1330fc_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第十七条（节选）　居民委员会应当在便于居民阅览的地点设置固定的居务公开栏，
在字限定与同案行为核对
-/
def check_142b5a1330fc_17 : Rule :=
  ⟨"居民委员会", false, .setting, "便于居民阅览的地点", "设置", "固定的居务公开栏"⟩
theorem rule_142b5a1330fc_17 (e : Evidence) :
    review check_142b5a1330fc_17 e = .matched ↔ confirmed check_142b5a1330fc_17 e :=
  matched_iff check_142b5a1330fc_17 e
example : tests check_142b5a1330fc_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十四条（节选）　各级人民政府和用人单位，应当为同级工会提供必要的办公场所和设施。
为字限定与同案行为核对
-/
def check_104aa92e6ec7_44 : Rule :=
  ⟨"各级人民政府和用人单位，", false, .forParty, "同级工会", "提供", "必要的办公场所和设施"⟩
theorem rule_104aa92e6ec7_44 (e : Evidence) :
    review check_104aa92e6ec7_44 e = .matched ↔ confirmed check_104aa92e6ec7_44 e :=
  matched_iff check_104aa92e6ec7_44 e
example : tests check_104aa92e6ec7_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十五条（节选）　本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、健康社区（村）等卫生健康创建活动，应当将市容环境卫生管理相关情况纳入创建标准。
将字限定与同案行为核对
-/
def check_99d08ad3a950_65 : Rule :=
  ⟨"本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、健康社区（村）等卫生健康创建活动，", false, .object, "市容环境卫生管理相关情况", "纳入", "创建标准"⟩
theorem rule_99d08ad3a950_65 (e : Evidence) :
    review check_99d08ad3a950_65 e = .matched ↔ confirmed check_99d08ad3a950_65 e :=
  matched_iff check_99d08ad3a950_65 e
example : tests check_99d08ad3a950_65 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十一条（节选）　勘察、设计单位应当对勘察、设计质量负责。
对字限定与同案行为核对
-/
def check_d7062fcb715b_21 : Rule :=
  ⟨"勘察、设计单位", false, .regarding, "勘察、设计质量", "负责", ""⟩
theorem rule_d7062fcb715b_21 (e : Evidence) :
    review check_d7062fcb715b_21 e = .matched ↔ confirmed check_d7062fcb715b_21 e :=
  matched_iff check_d7062fcb715b_21 e
example : tests check_d7062fcb715b_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十条（节选）　市、区水务部门应当对排水管道及检查井进行周期性检测评估，
对字限定与同案行为核对
-/
def check_efc9d9465cf8_40 : Rule :=
  ⟨"市、区水务部门", false, .regarding, "排水管道及检查井", "进行", "周期性检测评估"⟩
theorem rule_efc9d9465cf8_40 (e : Evidence) :
    review check_efc9d9465cf8_40 e = .matched ↔ confirmed check_efc9d9465cf8_40 e :=
  matched_iff check_efc9d9465cf8_40 e
example : tests check_efc9d9465cf8_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十九条（节选）　市交通、发展改革、经济信息化、商务、司法行政、数据、地方金融、气象等部门应当为航运企业提供航运风险研判、纠纷解决等方面的指导和服务。
为字限定与同案行为核对
-/
def check_508530a13f21_39 : Rule :=
  ⟨"市交通、发展改革、经济信息化、商务、司法行政、数据、地方金融、气象等部门", false, .forParty, "航运企业", "提供", "航运风险研判、纠纷解决等方面的指导和服务"⟩
theorem rule_508530a13f21_39 (e : Evidence) :
    review check_508530a13f21_39 e = .matched ↔ confirmed check_508530a13f21_39 e :=
  matched_iff check_508530a13f21_39 e
example : tests check_508530a13f21_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十条（节选）　环保、水务、卫生等行政管理部门应当对本行政区域内饮用水水源、公共供水、二次供水和用户水龙头出水的水质等饮用水安全状况进行监测、评估。
对字限定与同案行为核对
-/
def check_fd9a52212196_10 : Rule :=
  ⟨"环保、水务、卫生等行政管理部门", false, .regarding, "本行政区域内饮用水水源、公共供水、二次供水和用户水龙头出水的水质等饮用水安全状况", "进行", "监测、评估"⟩
theorem rule_fd9a52212196_10 (e : Evidence) :
    review check_fd9a52212196_10 e = .matched ↔ confirmed check_fd9a52212196_10 e :=
  matched_iff check_fd9a52212196_10 e
example : tests check_fd9a52212196_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十七条（节选）　有关部门应当在规定时限内予以处理。
在字限定与同案行为核对
-/
def check_177d5a71248a_37 : Rule :=
  ⟨"有关部门", false, .setting, "规定时限内", "予以", "处理"⟩
theorem rule_177d5a71248a_37 (e : Evidence) :
    review check_177d5a71248a_37 e = .matched ↔ confirmed check_177d5a71248a_37 e :=
  matched_iff check_177d5a71248a_37 e
example : tests check_177d5a71248a_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十五条（节选）　本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，应当将生活垃圾分类管理相关情况纳入评选标准。
将字限定与同案行为核对
-/
def check_247de5fb2342_45 : Rule :=
  ⟨"本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，", false, .object, "生活垃圾分类管理相关情况", "纳入", "评选标准"⟩
theorem rule_247de5fb2342_45 (e : Evidence) :
    review check_247de5fb2342_45 e = .matched ↔ confirmed check_247de5fb2342_45 e :=
  matched_iff check_247de5fb2342_45 e
example : tests check_247de5fb2342_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十五条（节选）　补选全国和市人民代表大会代表，市和区人民代表大会常务委员会必须将补选结果报告报送上一级人民代表大会常务委员会。
将字限定与同案行为核对
-/
def check_a0cea540447a_25 : Rule :=
  ⟨"补选全国和市人民代表大会代表，市和区人民代表大会常务委员会", false, .object, "补选结果报告", "报送", "上一级人民代表大会常务委员会"⟩
theorem rule_a0cea540447a_25 (e : Evidence) :
    review check_a0cea540447a_25 e = .matched ↔ confirmed check_a0cea540447a_25 e :=
  matched_iff check_a0cea540447a_25 e
example : tests check_a0cea540447a_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十一条（节选）　市、区交通行政管理部门应当与长江三角洲区域相关省、市交通行政管理部门建立沟通协调机制，
与字限定与同案行为核对
-/
def check_3b2b686147cd_31 : Rule :=
  ⟨"市、区交通行政管理部门", false, .withParty, "长江三角洲区域相关省、市交通行政管理部门", "建立", "沟通协调机制"⟩
theorem rule_3b2b686147cd_31 (e : Evidence) :
    review check_3b2b686147cd_31 e = .matched ↔ confirmed check_3b2b686147cd_31 e :=
  matched_iff check_3b2b686147cd_31 e
example : tests check_3b2b686147cd_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十五条（节选）　市交通行政管理部门应当与长江三角洲区域相关省人民政府交通行政管理部门协商，
与字限定与同案行为核对
-/
def check_3b2b686147cd_35 : Rule :=
  ⟨"市交通行政管理部门", false, .withParty, "长江三角洲区域相关省人民政府交通行政管理部门", "协商", ""⟩
theorem rule_3b2b686147cd_35 (e : Evidence) :
    review check_3b2b686147cd_35 e = .matched ↔ confirmed check_3b2b686147cd_35 e :=
  matched_iff check_3b2b686147cd_35 e
example : tests check_3b2b686147cd_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十四条（节选）　本市应当与长江三角洲区域相关省加强船舶污染防治沟通协调，
与字限定与同案行为核对
-/
def check_9a97b3fe4cc8_44 : Rule :=
  ⟨"本市", false, .withParty, "长江三角洲区域相关省", "加强", "船舶污染防治沟通协调"⟩
theorem rule_9a97b3fe4cc8_44 (e : Evidence) :
    review check_9a97b3fe4cc8_44 e = .matched ↔ confirmed check_9a97b3fe4cc8_44 e :=
  matched_iff check_9a97b3fe4cc8_44 e
example : tests check_9a97b3fe4cc8_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十五条（节选）　船舶污染防治主管部门和其他相关部门应当与长江三角洲区域相关省、市有关部门加强协商，
与字限定与同案行为核对
-/
def check_9a97b3fe4cc8_45 : Rule :=
  ⟨"船舶污染防治主管部门和其他相关部门", false, .withParty, "长江三角洲区域相关省、市有关部门", "加强", "协商"⟩
theorem rule_9a97b3fe4cc8_45 (e : Evidence) :
    review check_9a97b3fe4cc8_45 e = .matched ↔ confirmed check_9a97b3fe4cc8_45 e :=
  matched_iff check_9a97b3fe4cc8_45 e
example : tests check_9a97b3fe4cc8_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十四条（节选）　实施列入市级范围的重大工程、重大项目、重大技术改造项目的单位，应当对计量单位的使用和计量器具的选用等是否符合国家规定进行审查，
对字限定与同案行为核对
-/
def check_65e3201e740e_24 : Rule :=
  ⟨"实施列入市级范围的重大工程、重大项目、重大技术改造项目的单位，", false, .regarding, "计量单位的使用和计量器具的选用等是否符合国家规定", "进行", "审查"⟩
theorem rule_65e3201e740e_24 (e : Evidence) :
    review check_65e3201e740e_24 e = .matched ↔ confirmed check_65e3201e740e_24 e :=
  matched_iff check_65e3201e740e_24 e
example : tests check_65e3201e740e_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十六条（节选）　管委会根据市场主体的信用等级实施差异化监管，可以对守信主体在贸易监管、外汇管理、税收征管、政府采购、招标等方面提供便利；
对字限定与同案行为核对
-/
def check_cfdad18b2283_46 : Rule :=
  ⟨"管委会根据市场主体的信用等级实施差异化监管，", true, .regarding, "守信主体在贸易监管、外汇管理、税收征管、政府采购、招标等方面", "提供", "便利"⟩
theorem rule_cfdad18b2283_46 (e : Evidence) :
    review check_cfdad18b2283_46 e = .matched ↔ confirmed check_cfdad18b2283_46 e :=
  matched_iff check_cfdad18b2283_46 e
example : tests check_cfdad18b2283_46 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
