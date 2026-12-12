import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十六条（节选）　相关工作委员会在研究处理代表议案时，可以邀请提出议案的代表参加调研、座谈等，进行联系和沟通，听取提议案代表对议案处理的意见。
许可条件与完整事项
-/
def check_6c0ccca11d67_16 : Rule := ⟨.may, some "相关工作委员会在研究处理代表议案时", none, .none, "邀请提出议案的代表参加调研、座谈等，进行联系和沟通，听取提议案代表对议案处理的意见"⟩
theorem rule_6c0ccca11d67_16 (e : Evidence) :
    review check_6c0ccca11d67_16 e = .allowed ↔ established check_6c0ccca11d67_16 e :=
  established_iff check_6c0ccca11d67_16 e
example : tests check_6c0ccca11d67_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第七条（节选）　居民委员会、村民委员会、业主委员会可以召集居民会议、村民会议、业主会议，就本居住地区有关养犬管理事项依法制定公约，组织监督实施。
许可条件与完整事项
-/
def check_9526c430861e_7 : Rule := ⟨.may, none, some "居民委员会、村民委员会、业主委员会", .none, "召集居民会议、村民会议、业主会议，就本居住地区有关养犬管理事项依法制定公约，组织监督实施"⟩
theorem rule_9526c430861e_7 (e : Evidence) :
    review check_9526c430861e_7 e = .allowed ↔ established check_9526c430861e_7 e :=
  established_iff check_9526c430861e_7 e
example : tests check_9526c430861e_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关自治州、设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与完整事项
-/
def check_4fb05441b184_12 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关自治州、设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_4fb05441b184_12 (e : Evidence) :
    review check_4fb05441b184_12 e = .allowed ↔ established check_4fb05441b184_12 e :=
  established_iff check_4fb05441b184_12 e
example : tests check_4fb05441b184_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十五条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_4fb05441b184_15 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_4fb05441b184_15 (e : Evidence) :
    review check_4fb05441b184_15 e = .allowed ↔ established check_4fb05441b184_15 e :=
  established_iff check_4fb05441b184_15 e
example : tests check_4fb05441b184_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十三条（节选）　经主任会议决定，公民可以到会旁听。
许可条件与完整事项
-/
def check_4fb05441b184_33 : Rule := ⟨.may, some "经主任会议决定", some "公民", .none, "到会旁听"⟩
theorem rule_4fb05441b184_33 (e : Evidence) :
    review check_4fb05441b184_33 e = .allowed ↔ established check_4fb05441b184_33 e :=
  established_iff check_4fb05441b184_33 e
example : tests check_4fb05441b184_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十六条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_4fb05441b184_36 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_4fb05441b184_36 (e : Evidence) :
    review check_4fb05441b184_36 e = .allowed ↔ established check_4fb05441b184_36 e :=
  established_iff check_4fb05441b184_36 e
example : tests check_4fb05441b184_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会和区（县）人民代表大会常务委员会可以向市人民代表大会常务委员会提出本市地方性法规解释要求。
许可条件与完整事项
-/
def check_4fb05441b184_45 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会和区（县）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出本市地方性法规解释要求"⟩
theorem rule_4fb05441b184_45 (e : Evidence) :
    review check_4fb05441b184_45 e = .allowed ↔ established check_4fb05441b184_45 e :=
  established_iff check_4fb05441b184_45 e
example : tests check_4fb05441b184_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十八条（节选）　人民法院、人民检察院在办理案件时，可以采取司法建议、检察建议等形式，为投资者和企业在生产经营中涉及法律的有关问题提供有效服务，避免和减少纠纷，做好预防犯罪工作。
许可条件与方式
-/
def check_55bb1cc815a9_48 : Rule := ⟨.may, some "人民法院、人民检察院在办理案件时", none, .method "采取司法建议、检察建议等形式", "为投资者和企业在生产经营中涉及法律的有关问题提供有效服务，避免和减少纠纷，做好预防犯罪工作"⟩
theorem rule_55bb1cc815a9_48 (e : Evidence) :
    review check_55bb1cc815a9_48 e = .allowed ↔ established check_55bb1cc815a9_48 e :=
  established_iff check_55bb1cc815a9_48 e
example : tests check_55bb1cc815a9_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十条（节选）　市人民政府可以根据大气环境质量状况，对高污染排放车辆采取限制区域、限制时间行驶的交通管理措施，并向社会公告。
许可条件与依据
-/
def check_bb0aee8de5a2_10 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气环境质量状况", "对高污染排放车辆采取限制区域、限制时间行驶的交通管理措施，并向社会公告"⟩
theorem rule_bb0aee8de5a2_10 (e : Evidence) :
    review check_bb0aee8de5a2_10 e = .allowed ↔ established check_bb0aee8de5a2_10 e :=
  established_iff check_bb0aee8de5a2_10 e
example : tests check_bb0aee8de5a2_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第十三条（节选）　开发区可以设立专项发展资金和发展基金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出。
许可条件与完整事项
-/
def check_e5b16929f94c_13 : Rule := ⟨.may, none, some "开发区", .none, "设立专项发展资金和发展基金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出"⟩
theorem rule_e5b16929f94c_13 (e : Evidence) :
    review check_e5b16929f94c_13 e = .allowed ↔ established check_e5b16929f94c_13 e :=
  established_iff check_e5b16929f94c_13 e
example : tests check_e5b16929f94c_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十一条（节选）　开发区可以根据建设发展需要，推行聘任制和雇员制等模式，按照相关规定制定引进人才工资制度。
许可条件与依据
-/
def check_e5b16929f94c_21 : Rule := ⟨.may, none, some "开发区", .basis "根据建设发展需要", "推行聘任制和雇员制等模式，按照相关规定制定引进人才工资制度"⟩
theorem rule_e5b16929f94c_21 (e : Evidence) :
    review check_e5b16929f94c_21 e = .allowed ↔ established check_e5b16929f94c_21 e :=
  established_iff check_e5b16929f94c_21 e
example : tests check_e5b16929f94c_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
