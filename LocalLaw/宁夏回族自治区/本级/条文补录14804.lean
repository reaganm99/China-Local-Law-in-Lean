import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十六条（节选）　销售者应当加强质量管理工作，建立和健全质量责任制，严格执行进货检查验收制度。
同一义务下的连续要求记录
-/
def check_1b117e7da3da_26 : Rule :=
  ⟨"销售者", ["加强质量管理工作", "建立和健全质量责任制", "严格执行进货检查验收制度"]⟩
theorem rule_1b117e7da3da_26 (e : Evidence) :
    complete check_1b117e7da3da_26 e = true ↔ e.sameCase = true ∧ e.context check_1b117e7da3da_26.subject = .yes ∧
      (∃ a ∈ check_1b117e7da3da_26.actions, documented check_1b117e7da3da_26 e a = true) ∧
      ∀ a ∈ check_1b117e7da3da_26.actions, e.applicable a = .no ∨ documented check_1b117e7da3da_26 e a = true :=
  complete_iff check_1b117e7da3da_26 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十四条（节选）　听证报告应当作为审议地方性法规草案的附件材料，及时印发法制委员会会议、常委会主任会议和常委会会议参阅。
同一义务下的连续要求记录
-/
def check_56df9d197ce4_24 : Rule :=
  ⟨"听证报告", ["作为审议地方性法规草案的附件材料", "及时印发法制委员会会议、常委会主任会议和常委会会议参阅"]⟩
theorem rule_56df9d197ce4_24 (e : Evidence) :
    complete check_56df9d197ce4_24 e = true ↔ e.sameCase = true ∧ e.context check_56df9d197ce4_24.subject = .yes ∧
      (∃ a ∈ check_56df9d197ce4_24.actions, documented check_56df9d197ce4_24 e a = true) ∧
      ∀ a ∈ check_56df9d197ce4_24.actions, e.applicable a = .no ∨ documented check_56df9d197ce4_24 e a = true :=
  complete_iff check_56df9d197ce4_24 e
set_option maxRecDepth 4096 in
example : tests check_56df9d197ce4_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十三条（节选）　农业机械生产者、销售者应当承担零配件供应和培训、咨询等售后服务，保证销售产品的质量。
同一义务下的连续要求记录
-/
def check_7e82613b92be_13 : Rule :=
  ⟨"农业机械生产者、销售者", ["承担零配件供应和培训、咨询等售后服务", "保证销售产品的质量"]⟩
theorem rule_7e82613b92be_13 (e : Evidence) :
    complete check_7e82613b92be_13 e = true ↔ e.sameCase = true ∧ e.context check_7e82613b92be_13.subject = .yes ∧
      (∃ a ∈ check_7e82613b92be_13.actions, documented check_7e82613b92be_13 e a = true) ∧
      ∀ a ∈ check_7e82613b92be_13.actions, e.applicable a = .no ∨ documented check_7e82613b92be_13 e a = true :=
  complete_iff check_7e82613b92be_13 e
set_option maxRecDepth 4096 in
example : tests check_7e82613b92be_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五条（节选）　用人单位和劳动者应当依法参加社会保险，及时足额缴纳社会保险费。
同一义务下的连续要求记录
-/
def check_99e644f36e45_5 : Rule :=
  ⟨"用人单位和劳动者", ["依法参加社会保险", "及时足额缴纳社会保险费"]⟩
theorem rule_99e644f36e45_5 (e : Evidence) :
    complete check_99e644f36e45_5 e = true ↔ e.sameCase = true ∧ e.context check_99e644f36e45_5.subject = .yes ∧
      (∃ a ∈ check_99e644f36e45_5.actions, documented check_99e644f36e45_5 e a = true) ∧
      ∀ a ∈ check_99e644f36e45_5.actions, e.applicable a = .no ∨ documented check_99e644f36e45_5 e a = true :=
  complete_iff check_99e644f36e45_5 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十三条（节选）　用人单位及归侨、侨眷职工应当依法参加所在地的社会保险，及时、足额交纳社会保险费用。
同一义务下的连续要求记录
-/
def check_a65552261a7d_23 : Rule :=
  ⟨"用人单位及归侨、侨眷职工", ["依法参加所在地的社会保险", "及时、足额交纳社会保险费用"]⟩
theorem rule_a65552261a7d_23 (e : Evidence) :
    complete check_a65552261a7d_23 e = true ↔ e.sameCase = true ∧ e.context check_a65552261a7d_23.subject = .yes ∧
      (∃ a ∈ check_a65552261a7d_23.actions, documented check_a65552261a7d_23 e a = true) ∧
      ∀ a ∈ check_a65552261a7d_23.actions, e.applicable a = .no ∨ documented check_a65552261a7d_23 e a = true :=
  complete_iff check_a65552261a7d_23 e
set_option maxRecDepth 4096 in
example : tests check_a65552261a7d_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十条（节选）　自治区教育行政部门应当按照国家有关规定，制定幼儿园、中小学及中等职业学校教师考核办法，并对考核工作进行指导、监督。
同一义务下的连续要求记录
-/
def check_0b1039559448_10 : Rule :=
  ⟨"自治区教育行政部门", ["按照国家有关规定", "制定幼儿园、中小学及中等职业学校教师考核办法", "并对考核工作进行指导、监督"]⟩
theorem rule_0b1039559448_10 (e : Evidence) :
    complete check_0b1039559448_10 e = true ↔ e.sameCase = true ∧ e.context check_0b1039559448_10.subject = .yes ∧
      (∃ a ∈ check_0b1039559448_10.actions, documented check_0b1039559448_10 e a = true) ∧
      ∀ a ∈ check_0b1039559448_10.actions, e.applicable a = .no ∨ documented check_0b1039559448_10 e a = true :=
  complete_iff check_0b1039559448_10 e
set_option maxRecDepth 4096 in
example : tests check_0b1039559448_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十一条（节选）　自治区人民政府建设行政主管部门应当依照国家有关规定，制定环境卫生设施标准并向社会公布。
同一义务下的连续要求记录
-/
def check_788d88d6087e_11 : Rule :=
  ⟨"自治区人民政府建设行政主管部门", ["依照国家有关规定", "制定环境卫生设施标准并向社会公布"]⟩
theorem rule_788d88d6087e_11 (e : Evidence) :
    complete check_788d88d6087e_11 e = true ↔ e.sameCase = true ∧ e.context check_788d88d6087e_11.subject = .yes ∧
      (∃ a ∈ check_788d88d6087e_11.actions, documented check_788d88d6087e_11 e a = true) ∧
      ∀ a ∈ check_788d88d6087e_11.actions, e.applicable a = .no ∨ documented check_788d88d6087e_11 e a = true :=
  complete_iff check_788d88d6087e_11 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十九条（节选）　建设工程勘察、设计的发包方与承包方应当签订合同，执行国家和自治区有关建设工程勘察费、设计费的管理规定。
同一义务下的连续要求记录
-/
def check_6ee58cbdb214_19 : Rule :=
  ⟨"建设工程勘察、设计的发包方与承包方", ["签订合同", "执行国家和自治区有关建设工程勘察费、设计费的管理规定"]⟩
theorem rule_6ee58cbdb214_19 (e : Evidence) :
    complete check_6ee58cbdb214_19 e = true ↔ e.sameCase = true ∧ e.context check_6ee58cbdb214_19.subject = .yes ∧
      (∃ a ∈ check_6ee58cbdb214_19.actions, documented check_6ee58cbdb214_19 e a = true) ∧
      ∀ a ∈ check_6ee58cbdb214_19.actions, e.applicable a = .no ∨ documented check_6ee58cbdb214_19 e a = true :=
  complete_iff check_6ee58cbdb214_19 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十条（节选）　收费公路经营管理者应当按照国家规定的标准，结合公路交通状况、沿线设施等情况设置交通标志、标线。
同一义务下的连续要求记录
-/
def check_7c328f5835db_20 : Rule :=
  ⟨"收费公路经营管理者", ["按照国家规定的标准", "结合公路交通状况、沿线设施等情况设置交通标志、标线"]⟩
theorem rule_7c328f5835db_20 (e : Evidence) :
    complete check_7c328f5835db_20 e = true ↔ e.sameCase = true ∧ e.context check_7c328f5835db_20.subject = .yes ∧
      (∃ a ∈ check_7c328f5835db_20.actions, documented check_7c328f5835db_20 e a = true) ∧
      ∀ a ∈ check_7c328f5835db_20.actions, e.applicable a = .no ∨ documented check_7c328f5835db_20 e a = true :=
  complete_iff check_7c328f5835db_20 e
set_option maxRecDepth 4096 in
example : tests check_7c328f5835db_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第九条（节选）　水工程建设项目应当按照国家有关规定，实行项目法人责任制、招标投标制和监理制。
同一义务下的连续要求记录
-/
def check_1c7120a31bcb_9 : Rule :=
  ⟨"水工程建设项目", ["按照国家有关规定", "实行项目法人责任制、招标投标制和监理制"]⟩
theorem rule_1c7120a31bcb_9 (e : Evidence) :
    complete check_1c7120a31bcb_9 e = true ↔ e.sameCase = true ∧ e.context check_1c7120a31bcb_9.subject = .yes ∧
      (∃ a ∈ check_1c7120a31bcb_9.actions, documented check_1c7120a31bcb_9 e a = true) ∧
      ∀ a ∈ check_1c7120a31bcb_9.actions, e.applicable a = .no ∨ documented check_1c7120a31bcb_9 e a = true :=
  complete_iff check_1c7120a31bcb_9 e
set_option maxRecDepth 4096 in
example : tests check_1c7120a31bcb_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第八条（节选）　担任领导职务的人员、国家机关工作人员应当带头学法、用法，提高依法决策、依法行政、公正司法、依法管理的能力和水平。
同一义务下的连续要求记录
-/
def check_e83f645c482c_8 : Rule :=
  ⟨"担任领导职务的人员、国家机关工作人员", ["带头学法、用法", "提高依法决策、依法行政、公正司法、依法管理的能力和水平"]⟩
theorem rule_e83f645c482c_8 (e : Evidence) :
    complete check_e83f645c482c_8 e = true ↔ e.sameCase = true ∧ e.context check_e83f645c482c_8.subject = .yes ∧
      (∃ a ∈ check_e83f645c482c_8.actions, documented check_e83f645c482c_8 e a = true) ∧
      ∀ a ∈ check_e83f645c482c_8.actions, e.applicable a = .no ∨ documented check_e83f645c482c_8 e a = true :=
  complete_iff check_e83f645c482c_8 e
set_option maxRecDepth 4096 in
example : tests check_e83f645c482c_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第八条（节选）　担任领导职务的人员、国家机关工作人员应当带头学法、用法，提高依法决策、依法行政、公正司法、依法管理的能力和水平。
同一义务下的连续要求记录
-/
def check_66198c7e8493_8 : Rule :=
  ⟨"担任领导职务的人员、国家机关工作人员", ["带头学法、用法", "提高依法决策、依法行政、公正司法、依法管理的能力和水平"]⟩
theorem rule_66198c7e8493_8 (e : Evidence) :
    complete check_66198c7e8493_8 e = true ↔ e.sameCase = true ∧ e.context check_66198c7e8493_8.subject = .yes ∧
      (∃ a ∈ check_66198c7e8493_8.actions, documented check_66198c7e8493_8 e a = true) ∧
      ∀ a ∈ check_66198c7e8493_8.actions, e.applicable a = .no ∨ documented check_66198c7e8493_8 e a = true :=
  complete_iff check_66198c7e8493_8 e
set_option maxRecDepth 4096 in
example : tests check_66198c7e8493_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第四条（节选）　从事测绘活动应当使用国家统一的测绘基准和测绘系统，执行国家规定的测绘技术规范和标准。
同一义务下的连续要求记录
-/
def check_2ddb56b6a1aa_4 : Rule :=
  ⟨"从事测绘活动", ["使用国家统一的测绘基准和测绘系统", "执行国家规定的测绘技术规范和标准"]⟩
theorem rule_2ddb56b6a1aa_4 (e : Evidence) :
    complete check_2ddb56b6a1aa_4 e = true ↔ e.sameCase = true ∧ e.context check_2ddb56b6a1aa_4.subject = .yes ∧
      (∃ a ∈ check_2ddb56b6a1aa_4.actions, documented check_2ddb56b6a1aa_4 e a = true) ∧
      ∀ a ∈ check_2ddb56b6a1aa_4.actions, e.applicable a = .no ∨ documented check_2ddb56b6a1aa_4 e a = true :=
  complete_iff check_2ddb56b6a1aa_4 e
set_option maxRecDepth 4096 in
example : tests check_2ddb56b6a1aa_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十八条（节选）　编制地图应当采用最新资料，正确反映各种地理要素。
同一义务下的连续要求记录
-/
def check_2ddb56b6a1aa_28 : Rule :=
  ⟨"编制地图", ["采用最新资料", "正确反映各种地理要素"]⟩
theorem rule_2ddb56b6a1aa_28 (e : Evidence) :
    complete check_2ddb56b6a1aa_28 e = true ↔ e.sameCase = true ∧ e.context check_2ddb56b6a1aa_28.subject = .yes ∧
      (∃ a ∈ check_2ddb56b6a1aa_28.actions, documented check_2ddb56b6a1aa_28 e a = true) ∧
      ∀ a ∈ check_2ddb56b6a1aa_28.actions, e.applicable a = .no ∨ documented check_2ddb56b6a1aa_28 e a = true :=
  complete_iff check_2ddb56b6a1aa_28 e
set_option maxRecDepth 4096 in
example : tests check_2ddb56b6a1aa_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十三条（节选）　科协应当向人民政府提出有关科学技术发展和经济建设及社会发展的意见和建议，组织科学技术工作者协助有关部门对重大科学技术项目进行科学论证、技术咨询等工作。
同一义务下的连续要求记录
-/
def check_ae48ca3e0447_13 : Rule :=
  ⟨"科协", ["向人民政府提出有关科学技术发展和经济建设及社会发展的意见和建议", "组织科学技术工作者协助有关部门对重大科学技术项目进行科学论证、技术咨询等工作"]⟩
theorem rule_ae48ca3e0447_13 (e : Evidence) :
    complete check_ae48ca3e0447_13 e = true ↔ e.sameCase = true ∧ e.context check_ae48ca3e0447_13.subject = .yes ∧
      (∃ a ∈ check_ae48ca3e0447_13.actions, documented check_ae48ca3e0447_13 e a = true) ∧
      ∀ a ∈ check_ae48ca3e0447_13.actions, e.applicable a = .no ∨ documented check_ae48ca3e0447_13 e a = true :=
  complete_iff check_ae48ca3e0447_13 e
set_option maxRecDepth 4096 in
example : tests check_ae48ca3e0447_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第六条（节选）　统计部门、统计机构和统计调查对象应当加强统计基础建设，建立健全统计档案、原始记录、统计台账、原始凭证等资料的管理制度。
同一义务下的连续要求记录
-/
def check_08ed4e88bc27_6 : Rule :=
  ⟨"统计部门、统计机构和统计调查对象", ["加强统计基础建设", "建立健全统计档案、原始记录、统计台账、原始凭证等资料的管理制度"]⟩
theorem rule_08ed4e88bc27_6 (e : Evidence) :
    complete check_08ed4e88bc27_6 e = true ↔ e.sameCase = true ∧ e.context check_08ed4e88bc27_6.subject = .yes ∧
      (∃ a ∈ check_08ed4e88bc27_6.actions, documented check_08ed4e88bc27_6 e a = true) ∧
      ∀ a ∈ check_08ed4e88bc27_6.actions, e.applicable a = .no ∨ documented check_08ed4e88bc27_6 e a = true :=
  complete_iff check_08ed4e88bc27_6 e
set_option maxRecDepth 4096 in
example : tests check_08ed4e88bc27_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第六条（节选）　全社会应当支持见义勇为，尊重和保护见义勇为人员。
同一义务下的连续要求记录
-/
def check_d13b2347e786_6 : Rule :=
  ⟨"全社会", ["支持见义勇为", "尊重和保护见义勇为人员"]⟩
theorem rule_d13b2347e786_6 (e : Evidence) :
    complete check_d13b2347e786_6 e = true ↔ e.sameCase = true ∧ e.context check_d13b2347e786_6.subject = .yes ∧
      (∃ a ∈ check_d13b2347e786_6.actions, documented check_d13b2347e786_6 e a = true) ∧
      ∀ a ∈ check_d13b2347e786_6.actions, e.applicable a = .no ∨ documented check_d13b2347e786_6 e a = true :=
  complete_iff check_d13b2347e786_6 e
set_option maxRecDepth 4096 in
example : tests check_d13b2347e786_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
