import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十五条（节选）　片区管理机构根据建设发展需要，可以依法向省、片区所在市人民政府申请行使有关经济社会管理权限。
许可条件与完整事项
-/
def check_d2f6b02d9abf_15 : Rule := ⟨.may, some "片区管理机构根据建设发展需要", none, .none, "依法向省、片区所在市人民政府申请行使有关经济社会管理权限"⟩
theorem rule_d2f6b02d9abf_15 (e : Evidence) :
    review check_d2f6b02d9abf_15 e = .allowed ↔ established check_d2f6b02d9abf_15 e :=
  established_iff check_d2f6b02d9abf_15 e
example : tests check_d2f6b02d9abf_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十七条（节选）　自贸试验区内银行机构可以将经营范围内合法的、确定的、可转让的且尚未到期的境内贸易融资资产向境外机构进行跨境转让并以人民币进行跨境结算，同时做好相关人民币跨境资金流动风险监测预警管理。
许可条件与完整事项
-/
def check_d2f6b02d9abf_27 : Rule := ⟨.may, none, some "自贸试验区内银行机构", .none, "将经营范围内合法的、确定的、可转让的且尚未到期的境内贸易融资资产向境外机构进行跨境转让并以人民币进行跨境结算，同时做好相关人民币跨境资金流动风险监测预警管理"⟩
theorem rule_d2f6b02d9abf_27 (e : Evidence) :
    review check_d2f6b02d9abf_27 e = .allowed ↔ established check_d2f6b02d9abf_27 e :=
  established_iff check_d2f6b02d9abf_27 e
example : tests check_d2f6b02d9abf_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十五条（节选）　农村中小学校、幼儿园建设用地经依法批准，可以使用集体建设用地。
许可条件与完整事项
-/
def check_a8312104dc2c_15 : Rule := ⟨.may, some "农村中小学校、幼儿园建设用地经依法批准", none, .none, "使用集体建设用地"⟩
theorem rule_a8312104dc2c_15 (e : Evidence) :
    review check_a8312104dc2c_15 e = .allowed ↔ established check_a8312104dc2c_15 e :=
  established_iff check_a8312104dc2c_15 e
example : tests check_a8312104dc2c_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十条（节选）　乡镇人民代表大会举行会议时，可以根据实际情况设立预算审查小组、议案审查小组，在主席团领导下承担预算、决算审查和议案审查的具体工作。
许可条件与完整事项
-/
def check_42ec4a660a56_10 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, .none, "根据实际情况设立预算审查小组、议案审查小组，在主席团领导下承担预算、决算审查和议案审查的具体工作"⟩
theorem rule_42ec4a660a56_10 (e : Evidence) :
    review check_42ec4a660a56_10 e = .allowed ↔ established check_42ec4a660a56_10 e :=
  established_iff check_42ec4a660a56_10 e
example : tests check_42ec4a660a56_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十条（节选）　县级以上人民政府可以采取政府购买服务的方式，委托人力资源服务机构开展专场招聘、人才引进、人员测评、人力资源培训等人力资源服务活动。
许可条件与方式
-/
def check_06004adb6b71_10 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取政府购买服务的方式", "委托人力资源服务机构开展专场招聘、人才引进、人员测评、人力资源培训等人力资源服务活动"⟩
theorem rule_06004adb6b71_10 (e : Evidence) :
    review check_06004adb6b71_10 e = .allowed ↔ established check_06004adb6b71_10 e :=
  established_iff check_06004adb6b71_10 e
example : tests check_06004adb6b71_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十条（节选）　省人大常委会主任会议、省人民政府、省监察委员会、省高级人民法院、省人民检察院以及省人民代表大会各专门委员会可以向省人大常委会提出属于省人大常委会职权范围内的有关重大事项的报告。
许可条件与完整事项
-/
def check_89b11d5aa2ba_10 : Rule := ⟨.may, none, some "省人大常委会主任会议、省人民政府、省监察委员会、省高级人民法院、省人民检察院以及省人民代表大会各专门委员会", .none, "向省人大常委会提出属于省人大常委会职权范围内的有关重大事项的报告"⟩
theorem rule_89b11d5aa2ba_10 (e : Evidence) :
    review check_89b11d5aa2ba_10 e = .allowed ↔ established check_89b11d5aa2ba_10 e :=
  established_iff check_89b11d5aa2ba_10 e
example : tests check_89b11d5aa2ba_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第七条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会专门委员会、常务委员会办事机构和工作机构可以向主任会议提出常务委员会会议建议议程。
许可条件与完整事项
-/
def check_6c4c3da238b9_7 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会专门委员会、常务委员会办事机构和工作机构", .none, "向主任会议提出常务委员会会议建议议程"⟩
theorem rule_6c4c3da238b9_7 (e : Evidence) :
    review check_6c4c3da238b9_7 e = .allowed ↔ established check_6c4c3da238b9_7 e :=
  established_iff check_6c4c3da238b9_7 e
example : tests check_6c4c3da238b9_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十七条（节选）　主任会议根据工作需要，可以委托省人民代表大会专门委员会、常务委员会办事机构、工作机构代拟议案草案。
许可条件与完整事项
-/
def check_6c4c3da238b9_17 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托省人民代表大会专门委员会、常务委员会办事机构、工作机构代拟议案草案"⟩
theorem rule_6c4c3da238b9_17 (e : Evidence) :
    review check_6c4c3da238b9_17 e = .allowed ↔ established check_6c4c3da238b9_17 e :=
  established_iff check_6c4c3da238b9_17 e
example : tests check_6c4c3da238b9_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十九条（节选）　省人民代表大会会议可以举行新闻发布会、记者招待会。
许可条件与完整事项
-/
def check_af71b7de1f3a_19 : Rule := ⟨.may, none, some "省人民代表大会会议", .none, "举行新闻发布会、记者招待会"⟩
theorem rule_af71b7de1f3a_19 (e : Evidence) :
    review check_af71b7de1f3a_19 e = .allowed ↔ established check_af71b7de1f3a_19 e :=
  established_iff check_af71b7de1f3a_19 e
example : tests check_af71b7de1f3a_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十九条（节选）　主席团认为必要，可以将报告印发会议。
许可条件与完整事项
-/
def check_af71b7de1f3a_49 : Rule := ⟨.may, some "主席团认为必要", none, .none, "将报告印发会议"⟩
theorem rule_af71b7de1f3a_49 (e : Evidence) :
    review check_af71b7de1f3a_49 e = .allowed ↔ established check_af71b7de1f3a_49 e :=
  established_iff check_af71b7de1f3a_49 e
example : tests check_af71b7de1f3a_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第五条（节选）　设区的市、自治州、县、不设区的市人民政府可以根据省人民政府的授权，按照《湖南省定价目录》规定的定价权限和具体适用范围制定在本地区执行的政府指导价、政府定价。
许可条件与完整事项
-/
def check_44b241a4025d_5 : Rule := ⟨.may, none, some "设区的市、自治州、县、不设区的市人民政府", .none, "根据省人民政府的授权，按照《湖南省定价目录》规定的定价权限和具体适用范围制定在本地区执行的政府指导价、政府定价"⟩
theorem rule_44b241a4025d_5 (e : Evidence) :
    review check_44b241a4025d_5 e = .allowed ↔ established check_44b241a4025d_5 e :=
  established_iff check_44b241a4025d_5 e
example : tests check_44b241a4025d_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第十二条（节选）　各级人民政府可以建立招商引资项目落地服务保障机制，组织、协调、督促有关部门协同推进重点项目落地。
许可条件与完整事项
-/
def check_383ee5cc2574_12 : Rule := ⟨.may, none, some "各级人民政府", .none, "建立招商引资项目落地服务保障机制，组织、协调、督促有关部门协同推进重点项目落地"⟩
theorem rule_383ee5cc2574_12 (e : Evidence) :
    review check_383ee5cc2574_12 e = .allowed ↔ established check_383ee5cc2574_12 e :=
  established_iff check_383ee5cc2574_12 e
example : tests check_383ee5cc2574_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第十一条（节选）　县级以上人民政府体育行政部门可以将具有体育优势项目的体育后备人才培养机构，确定为体育后备人才基地。
许可条件与完整事项
-/
def check_0014102361e9_11 : Rule := ⟨.may, none, some "县级以上人民政府体育行政部门", .none, "将具有体育优势项目的体育后备人才培养机构，确定为体育后备人才基地"⟩
theorem rule_0014102361e9_11 (e : Evidence) :
    review check_0014102361e9_11 e = .allowed ↔ established check_0014102361e9_11 e :=
  established_iff check_0014102361e9_11 e
example : tests check_0014102361e9_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十三条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_937e2cef25da_13 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_937e2cef25da_13 (e : Evidence) :
    review check_937e2cef25da_13 e = .allowed ↔ established check_937e2cef25da_13 e :=
  established_iff check_937e2cef25da_13 e
example : tests check_937e2cef25da_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十六条（节选）　主任会议可以决定将报告提请常务委员会审议。
许可条件与完整事项
-/
def check_937e2cef25da_16 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告提请常务委员会审议"⟩
theorem rule_937e2cef25da_16 (e : Evidence) :
    review check_937e2cef25da_16 e = .allowed ↔ established check_937e2cef25da_16 e :=
  established_iff check_937e2cef25da_16 e
example : tests check_937e2cef25da_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十三条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查，并发挥乡镇人民代表大会主席团和县级人民代表大会常务委员会街道工作委员会的作用。
许可条件与完整事项
-/
def check_937e2cef25da_33 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查，并发挥乡镇人民代表大会主席团和县级人民代表大会常务委员会街道工作委员会的作用"⟩
theorem rule_937e2cef25da_33 (e : Evidence) :
    review check_937e2cef25da_33 e = .allowed ↔ established check_937e2cef25da_33 e :=
  established_iff check_937e2cef25da_33 e
example : tests check_937e2cef25da_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十三条（节选）　主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_937e2cef25da_53 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_937e2cef25da_53 (e : Evidence) :
    review check_937e2cef25da_53 e = .allowed ↔ established check_937e2cef25da_53 e :=
  established_iff check_937e2cef25da_53 e
example : tests check_937e2cef25da_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十四条（节选）　特定问题的调查委员会根据实际需要，可以聘请有关专家参加调查工作。
许可条件与完整事项
-/
def check_937e2cef25da_54 : Rule := ⟨.may, some "特定问题的调查委员会根据实际需要", none, .none, "聘请有关专家参加调查工作"⟩
theorem rule_937e2cef25da_54 (e : Evidence) :
    review check_937e2cef25da_54 e = .allowed ↔ established check_937e2cef25da_54 e :=
  established_iff check_937e2cef25da_54 e
example : tests check_937e2cef25da_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fc8a9b27dd84_8 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fc8a9b27dd84_8 (e : Evidence) :
    review check_fc8a9b27dd84_8 e = .allowed ↔ established check_fc8a9b27dd84_8 e :=
  established_iff check_fc8a9b27dd84_8 e
example : tests check_fc8a9b27dd84_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十四条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_fc8a9b27dd84_24 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_fc8a9b27dd84_24 (e : Evidence) :
    review check_fc8a9b27dd84_24 e = .allowed ↔ established check_fc8a9b27dd84_24 e :=
  established_iff check_fc8a9b27dd84_24 e
example : tests check_fc8a9b27dd84_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十一条（节选）　自治州、自治县人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报省人民代表大会常务委员会批准后施行。
行使条件与依据
-/
def check_fc8a9b27dd84_41 : Rule := ⟨.right, none, some "自治州、自治县人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例，报省人民代表大会常务委员会批准后施行"⟩
theorem rule_fc8a9b27dd84_41 (e : Evidence) :
    review check_fc8a9b27dd84_41 e = .entitled ↔ established check_fc8a9b27dd84_41 e :=
  established_iff check_fc8a9b27dd84_41 e
example : tests check_fc8a9b27dd84_41 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十六条（节选）　省人民政府和设区的市、自治州人民政府可以根据法律、行政法规和本省的地方性法规，制定规章。
许可条件与完整事项
-/
def check_fc8a9b27dd84_46 : Rule := ⟨.may, none, some "省人民政府和设区的市、自治州人民政府", .none, "根据法律、行政法规和本省的地方性法规，制定规章"⟩
theorem rule_fc8a9b27dd84_46 (e : Evidence) :
    review check_fc8a9b27dd84_46 e = .allowed ↔ established check_fc8a9b27dd84_46 e :=
  established_iff check_fc8a9b27dd84_46 e
example : tests check_fc8a9b27dd84_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第八条（节选）　生产经营单位的工会有权依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工的合法权益。
行使条件与完整事项
-/
def check_a33ab50857a3_8 : Rule := ⟨.right, none, some "生产经营单位的工会", .none, "依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工的合法权益"⟩
theorem rule_a33ab50857a3_8 (e : Evidence) :
    review check_a33ab50857a3_8 e = .entitled ↔ established check_a33ab50857a3_8 e :=
  established_iff check_a33ab50857a3_8 e
example : tests check_a33ab50857a3_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第六条（节选）　县级以上人民政府可以通过风险补偿支持金融机构开展知识产权、股权质押贷款等金融业务，重点加强对初创期科技型中小企业的直接融资支持。
许可条件与完整事项
-/
def check_47414119b925_6 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "通过风险补偿支持金融机构开展知识产权、股权质押贷款等金融业务，重点加强对初创期科技型中小企业的直接融资支持"⟩
theorem rule_47414119b925_6 (e : Evidence) :
    review check_47414119b925_6 e = .allowed ↔ established check_47414119b925_6 e :=
  established_iff check_47414119b925_6 e
example : tests check_47414119b925_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十一条（节选）　经征得单位同意，可以离岗创业。
许可条件与完整事项
-/
def check_47414119b925_21 : Rule := ⟨.may, some "经征得单位同意", none, .none, "离岗创业"⟩
theorem rule_47414119b925_21 (e : Evidence) :
    review check_47414119b925_21 e = .allowed ↔ established check_47414119b925_21 e :=
  established_iff check_47414119b925_21 e
example : tests check_47414119b925_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十二条（节选）　劳动者自主创业的，可以向创业项目所在地的公共就业服务机构提出小额贷款担保申请，经有关部门审核后，到指定金融机构办理贷款手续。
许可条件与完整事项
-/
def check_af64e3cfc67c_12 : Rule := ⟨.may, some "劳动者自主创业的", none, .none, "向创业项目所在地的公共就业服务机构提出小额贷款担保申请，经有关部门审核后，到指定金融机构办理贷款手续"⟩
theorem rule_af64e3cfc67c_12 (e : Evidence) :
    review check_af64e3cfc67c_12 e = .allowed ↔ established check_af64e3cfc67c_12 e :=
  established_iff check_af64e3cfc67c_12 e
example : tests check_af64e3cfc67c_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第八条（节选）　企业、事业单位、机关女职工人数较多的，可以建立工会女职工委员会，在同级工会领导下开展工作；
许可条件与完整事项
-/
def check_5b42be4ab311_8 : Rule := ⟨.may, some "企业、事业单位、机关女职工人数较多的", none, .none, "建立工会女职工委员会，在同级工会领导下开展工作"⟩
theorem rule_5b42be4ab311_8 (e : Evidence) :
    review check_5b42be4ab311_8 e = .allowed ↔ established check_5b42be4ab311_8 e :=
  established_iff check_5b42be4ab311_8 e
example : tests check_5b42be4ab311_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十八条（节选）　建议无效且情况紧急时，有权支持职工停止操作，撤离危险现场。
行使条件与完整事项
-/
def check_5b42be4ab311_18 : Rule := ⟨.right, some "建议无效且情况紧急时", none, .none, "支持职工停止操作，撤离危险现场"⟩
theorem rule_5b42be4ab311_18 (e : Evidence) :
    review check_5b42be4ab311_18 e = .entitled ↔ established check_5b42be4ab311_18 e :=
  established_iff check_5b42be4ab311_18 e
example : tests check_5b42be4ab311_18 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十二条（节选）　县级以上地方各级总工会可以为职工和所属工会提供法律服务。
许可条件与完整事项
-/
def check_5b42be4ab311_22 : Rule := ⟨.may, none, some "县级以上地方各级总工会", .none, "为职工和所属工会提供法律服务"⟩
theorem rule_5b42be4ab311_22 (e : Evidence) :
    review check_5b42be4ab311_22 e = .allowed ↔ established check_5b42be4ab311_22 e :=
  established_iff check_5b42be4ab311_22 e
example : tests check_5b42be4ab311_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第五条（节选）　归侨、侨眷社会团体可以按照章程依法开展社会活动，合法权益受法律保护；
许可条件与完整事项
-/
def check_b1fc0502039e_5 : Rule := ⟨.may, none, some "归侨、侨眷社会团体", .none, "按照章程依法开展社会活动，合法权益受法律保护"⟩
theorem rule_b1fc0502039e_5 (e : Evidence) :
    review check_b1fc0502039e_5 e = .allowed ↔ established check_b1fc0502039e_5 e :=
  established_iff check_b1fc0502039e_5 e
example : tests check_b1fc0502039e_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第五条（节选）　村民委员会可以根据本村实际情况，将妇女村民代表和人数较少的民族的村民代表名额分配至村民小组。
许可条件与依据
-/
def check_6e5d76538edc_5 : Rule := ⟨.may, none, some "村民委员会", .basis "根据本村实际情况", "将妇女村民代表和人数较少的民族的村民代表名额分配至村民小组"⟩
theorem rule_6e5d76538edc_5 (e : Evidence) :
    review check_6e5d76538edc_5 e = .allowed ↔ established check_6e5d76538edc_5 e :=
  established_iff check_6e5d76538edc_5 e
example : tests check_6e5d76538edc_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十一条（节选）　接受婚前医学检查的人员对检查结果有异议的，可以依照本办法第五章的规定，向母婴保健医学技术鉴定组织申请医学技术鉴定，取得医学鉴定证明。
许可条件与依据
-/
def check_d836c11ece02_11 : Rule := ⟨.may, some "接受婚前医学检查的人员对检查结果有异议的", none, .basis "依照本办法第五章的规定", "向母婴保健医学技术鉴定组织申请医学技术鉴定，取得医学鉴定证明"⟩
theorem rule_d836c11ece02_11 (e : Evidence) :
    review check_d836c11ece02_11 e = .allowed ↔ established check_d836c11ece02_11 e :=
  established_iff check_d836c11ece02_11 e
example : tests check_d836c11ece02_11 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十五条（节选）　审计机关有权对与财政、财务收支有关的特定事项和各种专项资金、基金的征集、管理、使用情况，向被调查的地方、部门、单位进行专项审计调查。
行使条件与完整事项
-/
def check_eea4adf1c38c_25 : Rule := ⟨.right, none, some "审计机关", .none, "对与财政、财务收支有关的特定事项和各种专项资金、基金的征集、管理、使用情况，向被调查的地方、部门、单位进行专项审计调查"⟩
theorem rule_eea4adf1c38c_25 (e : Evidence) :
    review check_eea4adf1c38c_25 e = .entitled ↔ established check_eea4adf1c38c_25 e :=
  established_iff check_eea4adf1c38c_25 e
example : tests check_eea4adf1c38c_25 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十条（节选）　开发区可以将设计、建设、招商、运营、服务等事项，通过政府购买服务、委托外包等方式交由市场承担。
许可条件与完整事项
-/
def check_119c4f63454a_10 : Rule := ⟨.may, none, some "开发区", .none, "将设计、建设、招商、运营、服务等事项，通过政府购买服务、委托外包等方式交由市场承担"⟩
theorem rule_119c4f63454a_10 (e : Evidence) :
    review check_119c4f63454a_10 e = .allowed ↔ established check_119c4f63454a_10 e :=
  established_iff check_119c4f63454a_10 e
example : tests check_119c4f63454a_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十七条（节选）　档案主管部门可以依托国家档案馆，对属于国家所有的具有永久保存价值的，反映经济、政治、文化、社会、生态文明等方面活动的档案目录数据进行分类汇集，并建立专题档案数据库。
许可条件与完整事项
-/
def check_8a4430e6e9e7_17 : Rule := ⟨.may, none, some "档案主管部门", .none, "依托国家档案馆，对属于国家所有的具有永久保存价值的，反映经济、政治、文化、社会、生态文明等方面活动的档案目录数据进行分类汇集，并建立专题档案数据库"⟩
theorem rule_8a4430e6e9e7_17 (e : Evidence) :
    review check_8a4430e6e9e7_17 e = .allowed ↔ established check_8a4430e6e9e7_17 e :=
  established_iff check_8a4430e6e9e7_17 e
example : tests check_8a4430e6e9e7_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十八条（节选）　县级人民政府根据生态环境保护的需要，可以决定对本行政区域内的河道砂石资源依法实行统一开采管理。
许可条件与完整事项
-/
def check_21f949f58c39_18 : Rule := ⟨.may, some "县级人民政府根据生态环境保护的需要", none, .none, "决定对本行政区域内的河道砂石资源依法实行统一开采管理"⟩
theorem rule_21f949f58c39_18 (e : Evidence) :
    review check_21f949f58c39_18 e = .allowed ↔ established check_21f949f58c39_18 e :=
  established_iff check_21f949f58c39_18 e
example : tests check_21f949f58c39_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十四条（节选）　市州、县（市、区）消费者权益保护委员会可以向省消费者权益保护委员会及时反映消费者投诉情况，提出消费者诉讼建议，并为省消费者权益保护委员会提起诉讼提供必要的协助。
许可条件与完整事项
-/
def check_9719d3949c56_54 : Rule := ⟨.may, none, some "市州、县（市、区）消费者权益保护委员会", .none, "向省消费者权益保护委员会及时反映消费者投诉情况，提出消费者诉讼建议，并为省消费者权益保护委员会提起诉讼提供必要的协助"⟩
theorem rule_9719d3949c56_54 (e : Evidence) :
    review check_9719d3949c56_54 e = .allowed ↔ established check_9719d3949c56_54 e :=
  established_iff check_9719d3949c56_54 e
example : tests check_9719d3949c56_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第七条（节选）　湘江保护事务涉及政府多个部门的，可以建立由相关事务的主管部门牵头、有关部门参加的部门联席会议，协调处理湘江保护的有关工作。
许可条件与完整事项
-/
def check_e44140fc931c_7 : Rule := ⟨.may, some "湘江保护事务涉及政府多个部门的", none, .none, "建立由相关事务的主管部门牵头、有关部门参加的部门联席会议，协调处理湘江保护的有关工作"⟩
theorem rule_e44140fc931c_7 (e : Evidence) :
    review check_e44140fc931c_7 e = .allowed ↔ established check_e44140fc931c_7 e :=
  established_iff check_e44140fc931c_7 e
example : tests check_e44140fc931c_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十一条（节选）　设区的市（自治州）、县（市、区）人民政府统计机构可以对省人民政府统计机构制定的统计调查项目进行补充，报省人民政府统计机构审批。
许可条件与完整事项
-/
def check_e7735d7e2f8d_11 : Rule := ⟨.may, none, some "设区的市（自治州）、县（市、区）人民政府统计机构", .none, "对省人民政府统计机构制定的统计调查项目进行补充，报省人民政府统计机构审批"⟩
theorem rule_e7735d7e2f8d_11 (e : Evidence) :
    review check_e7735d7e2f8d_11 e = .allowed ↔ established check_e7735d7e2f8d_11 e :=
  established_iff check_e7735d7e2f8d_11 e
example : tests check_e7735d7e2f8d_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第十五条（节选）　行政执法监督机构可以建立行政执法监督咨询论证机制，为重大行政执法监督案件办理、行政执法监督工作中的重大事项和共性问题研究等提供咨询意见。
许可条件与完整事项
-/
def check_2212b37bff8f_15 : Rule := ⟨.may, none, some "行政执法监督机构", .none, "建立行政执法监督咨询论证机制，为重大行政执法监督案件办理、行政执法监督工作中的重大事项和共性问题研究等提供咨询意见"⟩
theorem rule_2212b37bff8f_15 (e : Evidence) :
    review check_2212b37bff8f_15 e = .allowed ↔ established check_2212b37bff8f_15 e :=
  established_iff check_2212b37bff8f_15 e
example : tests check_2212b37bff8f_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十五条（节选）　县级以上人大常委会可以对事关重大改革和政策调整，涉及法律、法规重要修改，关系公众切身利益，引发社会广泛关注等方面的规范性文件进行专项审查。
许可条件与完整事项
-/
def check_2c926628545b_15 : Rule := ⟨.may, none, some "县级以上人大常委会", .none, "对事关重大改革和政策调整，涉及法律、法规重要修改，关系公众切身利益，引发社会广泛关注等方面的规范性文件进行专项审查"⟩
theorem rule_2c926628545b_15 (e : Evidence) :
    review check_2c926628545b_15 e = .allowed ↔ established check_2c926628545b_15 e :=
  established_iff check_2c926628545b_15 e
example : tests check_2c926628545b_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五十四条（节选）　邮政企业在提供邮政普遍服务的同时，可以利用农村邮政网络资源开展农业生产资料、日用消费品和农副产品配送服务。
许可条件与完整事项
-/
def check_02f218506635_54 : Rule := ⟨.may, some "邮政企业在提供邮政普遍服务的同时", none, .none, "利用农村邮政网络资源开展农业生产资料、日用消费品和农副产品配送服务"⟩
theorem rule_02f218506635_54 (e : Evidence) :
    review check_02f218506635_54 e = .allowed ↔ established check_02f218506635_54 e :=
  established_iff check_02f218506635_54 e
example : tests check_02f218506635_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十三条（节选）　省人民政府住房和城乡建设主管部门可以委托具有相应资质等级的单位按照相关技术规范和标准，对省级风景名胜区规划进行评估。
许可条件与完整事项
-/
def check_5c502569772d_13 : Rule := ⟨.may, none, some "省人民政府住房和城乡建设主管部门", .none, "委托具有相应资质等级的单位按照相关技术规范和标准，对省级风景名胜区规划进行评估"⟩
theorem rule_5c502569772d_13 (e : Evidence) :
    review check_5c502569772d_13 e = .allowed ↔ established check_5c502569772d_13 e :=
  established_iff check_5c502569772d_13 e
example : tests check_5c502569772d_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十三条（节选）　省人民政府及其有关行政部门和设区的市、自治州人民政府在各自的职责范围内，可以依法将高新区内经济管理、基本建设的相关行政管理以及其他管理事项授权高新区管理委员会办理。
许可条件与完整事项
-/
def check_416b856e0530_33 : Rule := ⟨.may, some "省人民政府及其有关行政部门和设区的市、自治州人民政府在各自的职责范围内", none, .none, "依法将高新区内经济管理、基本建设的相关行政管理以及其他管理事项授权高新区管理委员会办理"⟩
theorem rule_416b856e0530_33 (e : Evidence) :
    review check_416b856e0530_33 e = .allowed ↔ established check_416b856e0530_33 e :=
  established_iff check_416b856e0530_33 e
example : tests check_416b856e0530_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
