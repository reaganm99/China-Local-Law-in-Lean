import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第八条（节选）　招生范围有调整的，应当召开听证会，听取社会各界代表意见和建议。
条件履责分支核对
-/
def check_6d460a97e7f6_8 : Rule := ⟨"招生范围有调整的", .caseFact, "", .duty, "召开听证会，听取社会各界代表意见和建议"⟩
theorem rule_6d460a97e7f6_8 (e : Evidence) :
    favorable (review check_6d460a97e7f6_8 e) ↔ supported check_6d460a97e7f6_8 e :=
  review_iff check_6d460a97e7f6_8 e
example : tests check_6d460a97e7f6_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第八条（节选）　建设单位不具备国家和本省规定的项目建设管理能力的，应当委托符合要求的代建单位进行项目建设管理，代建单位按照有关规定和合同约定承担工程质量、安全、投资及工期等管理责任。
条件履责分支核对
-/
def check_88fe87251209_8 : Rule := ⟨"建设单位不具备国家和本省规定的项目建设管理能力的", .caseFact, "", .duty, "委托符合要求的代建单位进行项目建设管理，代建单位按照有关规定和合同约定承担工程质量、安全、投资及工期等管理责任"⟩
theorem rule_88fe87251209_8 (e : Evidence) :
    favorable (review check_88fe87251209_8 e) ↔ supported check_88fe87251209_8 e :=
  review_iff check_88fe87251209_8 e
example : tests check_88fe87251209_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十七条（节选）　交通建设工程项目有多个勘察、设计单位的，建设单位应当指定负责整体勘察、设计总体协调的单位，统一勘察、设计要求。
条件履责分支核对
-/
def check_88fe87251209_17 : Rule := ⟨"交通建设工程项目有多个勘察、设计单位的", .caseFact, "建设单位", .duty, "指定负责整体勘察、设计总体协调的单位，统一勘察、设计要求"⟩
theorem rule_88fe87251209_17 (e : Evidence) :
    favorable (review check_88fe87251209_17 e) ↔ supported check_88fe87251209_17 e :=
  review_iff check_88fe87251209_17 e
example : tests check_88fe87251209_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十一条（节选）　常务委员会会议第二次审议时，对法规案有关问题存在较大意见分歧或者有重要问题需要进一步研究的，可以经三次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_a8dc95d80edd_21 : Rule := ⟨"常务委员会会议第二次审议时，对法规案有关问题存在较大意见分歧或者有重要问题需要进一步研究的", .caseFact, "", .permission, "经三次常务委员会会议审议后交付表决"⟩
theorem rule_a8dc95d80edd_21 (e : Evidence) :
    favorable (review check_a8dc95d80edd_21 e) ↔ supported check_a8dc95d80edd_21 e :=
  review_iff check_a8dc95d80edd_21 e
example : tests check_a8dc95d80edd_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十六条（节选）　审议省人民政府组成人员、省监察委员会副主任和委员、省高级人民法院副院长、省人民检察院副检察长的任命案时，拟任命人员应当到会作供职发言，回答询问。
当时履责分支核对
-/
def check_810702b3ed5d_16 : Rule := ⟨"审议省人民政府组成人员、省监察委员会副主任和委员、省高级人民法院副院长、省人民检察院副检察长的任命案时", .atEvent, "拟任命人员", .duty, "到会作供职发言，回答询问"⟩
theorem rule_810702b3ed5d_16 (e : Evidence) :
    favorable (review check_810702b3ed5d_16 e) ↔ supported check_810702b3ed5d_16 e :=
  review_iff check_810702b3ed5d_16 e
example : tests check_810702b3ed5d_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十条（节选）　省人民代表大会代表在大会闭会期间提出的议案，属于法规案的，可以依照《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》的规定先向常务委员会提出；
条件授权分支核对
-/
def check_4a0f2003a56d_20 : Rule := ⟨"省人民代表大会代表在大会闭会期间提出的议案，属于法规案的", .caseFact, "", .permission, "依照《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》的规定先向常务委员会提出"⟩
theorem rule_4a0f2003a56d_20 (e : Evidence) :
    favorable (review check_4a0f2003a56d_20 e) ↔ supported check_4a0f2003a56d_20 e :=
  review_iff check_4a0f2003a56d_20 e
example : tests check_4a0f2003a56d_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十七条（节选）　常务委员会全体会议听取报告后，可以由分组会议或者联组会议进行审议。
事后授权分支核对
-/
def check_4a0f2003a56d_37 : Rule := ⟨"常务委员会全体会议听取报告后", .after, "", .permission, "由分组会议或者联组会议进行审议"⟩
theorem rule_4a0f2003a56d_37 (e : Evidence) :
    favorable (review check_4a0f2003a56d_37 e) ↔ supported check_4a0f2003a56d_37 e :=
  review_iff check_4a0f2003a56d_37 e
example : tests check_4a0f2003a56d_37 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十一条（节选）　地方国家机关依法制定或者修改涉及企业和企业经营管理者权益的地方性法规、政府规章和其他规范性文件时，应当听取工商业联合会和企业与企业家联合会，以及相关行业协会、商会等社会团体和组织、企业和企业经营管理者的意见和建议。
当时履责分支核对
-/
def check_88be323fca16_11 : Rule := ⟨"地方国家机关依法制定或者修改涉及企业和企业经营管理者权益的地方性法规、政府规章和其他规范性文件时", .atEvent, "", .duty, "听取工商业联合会和企业与企业家联合会，以及相关行业协会、商会等社会团体和组织、企业和企业经营管理者的意见和建议"⟩
theorem rule_88be323fca16_11 (e : Evidence) :
    favorable (review check_88be323fca16_11 e) ↔ supported check_88be323fca16_11 e :=
  review_iff check_88be323fca16_11 e
example : tests check_88be323fca16_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第六十一条（节选）　检察机关在履行法律监督职责中，发现行政机关违法行使职权或者不行使职权，损害市场主体合法权益的，可以依法督促其纠正。
条件授权分支核对
-/
def check_4cd3ec951b68_61 : Rule := ⟨"检察机关在履行法律监督职责中，发现行政机关违法行使职权或者不行使职权，损害市场主体合法权益的", .caseFact, "", .permission, "依法督促其纠正"⟩
theorem rule_4cd3ec951b68_61 (e : Evidence) :
    favorable (review check_4cd3ec951b68_61 e) ↔ supported check_4cd3ec951b68_61 e :=
  review_iff check_4cd3ec951b68_61 e
example : tests check_4cd3ec951b68_61 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十一条（节选）　建设项目涉及传统风貌建筑的，设区的市、县（市、区）人民政府自然资源主管部门在土地出让或者划拨前，应当征求传统风貌建筑主管部门、文化和旅游主管部门的意见，将传统风貌建筑保护要求纳入用地规划条件；
事前履责分支核对
-/
def check_541ff0189d65_31 : Rule := ⟨"建设项目涉及传统风貌建筑的，设区的市、县（市、区）人民政府自然资源主管部门在土地出让或者划拨前", .before, "", .duty, "征求传统风貌建筑主管部门、文化和旅游主管部门的意见，将传统风貌建筑保护要求纳入用地规划条件"⟩
theorem rule_541ff0189d65_31 (e : Evidence) :
    favorable (review check_541ff0189d65_31 e) ↔ supported check_541ff0189d65_31 e :=
  review_iff check_541ff0189d65_31 e
example : tests check_541ff0189d65_31 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第四十条（节选）　政策措施起草单位未依法开展公平竞争审查的，经市场监督管理部门督促，逾期未整改的，上一级市场监督管理部门可以对其负责人进行约谈。
条件授权分支核对
-/
def check_189e56389d61_40 : Rule := ⟨"政策措施起草单位未依法开展公平竞争审查的，经市场监督管理部门督促，逾期未整改的", .caseFact, "上一级市场监督管理部门", .permission, "对其负责人进行约谈"⟩
theorem rule_189e56389d61_40 (e : Evidence) :
    favorable (review check_189e56389d61_40 e) ↔ supported check_189e56389d61_40 e :=
  review_iff check_189e56389d61_40 e
example : tests check_189e56389d61_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十三条（节选）　作价投资的，应当确认股权和出资比例，并对科技成果的权属、作价、折股数量或者出资比例、无形资产投资退出等事项作出明确约定。
条件履责分支核对
-/
def check_36b1793e431f_13 : Rule := ⟨"作价投资的", .caseFact, "", .duty, "确认股权和出资比例，并对科技成果的权属、作价、折股数量或者出资比例、无形资产投资退出等事项作出明确约定"⟩
theorem rule_36b1793e431f_13 (e : Evidence) :
    favorable (review check_36b1793e431f_13 e) ↔ supported check_36b1793e431f_13 e :=
  review_iff check_36b1793e431f_13 e
example : tests check_36b1793e431f_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十二条（节选）　职务科技成果的权属单位组织实施科技成果转化时，应当保障科技成果完成人和参加人的知情权，并按照规定或者与科技人员的约定，给予奖励和报酬。
当时履责分支核对
-/
def check_36b1793e431f_42 : Rule := ⟨"职务科技成果的权属单位组织实施科技成果转化时", .atEvent, "", .duty, "保障科技成果完成人和参加人的知情权，并按照规定或者与科技人员的约定，给予奖励和报酬"⟩
theorem rule_36b1793e431f_42 (e : Evidence) :
    favorable (review check_36b1793e431f_42 e) ↔ supported check_36b1793e431f_42 e :=
  review_iff check_36b1793e431f_42 e
example : tests check_36b1793e431f_42 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十五条（节选）　研究开发机构、高等院校等事业单位以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，扣除成本支出后，可以对完成项目的科技人员给予奖励。
事后授权分支核对
-/
def check_36b1793e431f_45 : Rule := ⟨"研究开发机构、高等院校等事业单位以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，扣除成本支出后", .after, "", .permission, "对完成项目的科技人员给予奖励"⟩
theorem rule_36b1793e431f_45 (e : Evidence) :
    favorable (review check_36b1793e431f_45 e) ↔ supported check_36b1793e431f_45 e :=
  review_iff check_36b1793e431f_45 e
example : tests check_36b1793e431f_45 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十七条（节选）　研究开发机构、高等院校等事业单位及其所属具有独立法人资格的单位负责人，是职务科技成果主要完成人，或者对职务科技成果转化做出直接重要贡献的，可以按照有关规定获取奖励和报酬。
条件授权分支核对
-/
def check_36b1793e431f_47 : Rule := ⟨"研究开发机构、高等院校等事业单位及其所属具有独立法人资格的单位负责人，是职务科技成果主要完成人，或者对职务科技成果转化做出直接重要贡献的", .caseFact, "", .permission, "按照有关规定获取奖励和报酬"⟩
theorem rule_36b1793e431f_47 (e : Evidence) :
    favorable (review check_36b1793e431f_47 e) ↔ supported check_36b1793e431f_47 e :=
  review_iff check_36b1793e431f_47 e
example : tests check_36b1793e431f_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二条（节选）　在本省行政区域内从事茶产业相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_f3dcf22360fa_2 : Rule := ⟨"在本省行政区域内从事茶产业相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_f3dcf22360fa_2 (e : Evidence) :
    favorable (review check_f3dcf22360fa_2 e) ↔ supported check_f3dcf22360fa_2 e :=
  review_iff check_f3dcf22360fa_2 e
example : tests check_f3dcf22360fa_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十九条（节选）　闽台现代农业合作示范区内的土地整理、标准农田建设、农田水利等基础设施建设项目，符合条件的，有关部门应当列入相关计划。
条件履责分支核对
-/
def check_ef0f175013c2_29 : Rule := ⟨"闽台现代农业合作示范区内的土地整理、标准农田建设、农田水利等基础设施建设项目，符合条件的", .caseFact, "有关部门", .duty, "列入相关计划"⟩
theorem rule_ef0f175013c2_29 (e : Evidence) :
    favorable (review check_ef0f175013c2_29 e) ↔ supported check_ef0f175013c2_29 e :=
  review_iff check_ef0f175013c2_29 e
example : tests check_ef0f175013c2_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第十条（节选）　依照法律或租赁合同的约定，租期满后应迁出华侨房屋的承租人，逾期未迁出的，出租人可以依法向人民法院提起诉讼。
条件授权分支核对
-/
def check_6e78ac9ad7a7_10 : Rule := ⟨"依照法律或租赁合同的约定，租期满后应迁出华侨房屋的承租人，逾期未迁出的", .caseFact, "出租人", .permission, "依法向人民法院提起诉讼"⟩
theorem rule_6e78ac9ad7a7_10 (e : Evidence) :
    favorable (review check_6e78ac9ad7a7_10 e) ↔ supported check_6e78ac9ad7a7_10 e :=
  review_iff check_6e78ac9ad7a7_10 e
example : tests check_6e78ac9ad7a7_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十一条（节选）　在公路、公路用地范围内进行施工作业的，应当在施工现场两端设置规范的施工标志，采取有效的安全措施，保证车辆安全通行。
条件履责分支核对
-/
def check_aafcd7199ffd_11 : Rule := ⟨"在公路、公路用地范围内进行施工作业的", .caseFact, "", .duty, "在施工现场两端设置规范的施工标志，采取有效的安全措施，保证车辆安全通行"⟩
theorem rule_aafcd7199ffd_11 (e : Evidence) :
    favorable (review check_aafcd7199ffd_11 e) ↔ supported check_aafcd7199ffd_11 e :=
  review_iff check_aafcd7199ffd_11 e
example : tests check_aafcd7199ffd_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第五条（节选）　各级人民政府在编制中长期和年度国民经济、社会发展计划及财政预算时，应当按照本条例规定安排农业资金投入。
当时履责分支核对
-/
def check_f9c95c2d7e41_5 : Rule := ⟨"各级人民政府在编制中长期和年度国民经济、社会发展计划及财政预算时", .atEvent, "", .duty, "按照本条例规定安排农业资金投入"⟩
theorem rule_f9c95c2d7e41_5 (e : Evidence) :
    favorable (review check_f9c95c2d7e41_5 e) ↔ supported check_f9c95c2d7e41_5 e :=
  review_iff check_f9c95c2d7e41_5 e
example : tests check_f9c95c2d7e41_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十四条（节选）　为了公共利益的需要，依法迁移华侨祖墓的，建设单位应当告知华侨或者其在国内的眷属，并给予合理补偿。
条件履责分支核对
-/
def check_adcfa1acd905_14 : Rule := ⟨"为了公共利益的需要，依法迁移华侨祖墓的", .caseFact, "建设单位", .duty, "告知华侨或者其在国内的眷属，并给予合理补偿"⟩
theorem rule_adcfa1acd905_14 (e : Evidence) :
    favorable (review check_adcfa1acd905_14 e) ↔ supported check_adcfa1acd905_14 e :=
  review_iff check_adcfa1acd905_14 e
example : tests check_adcfa1acd905_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十四条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_27c48bbf3fdd_44 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_27c48bbf3fdd_44 (e : Evidence) :
    favorable (review check_27c48bbf3fdd_44 e) ↔ supported check_27c48bbf3fdd_44 e :=
  review_iff check_27c48bbf3fdd_44 e
example : tests check_27c48bbf3fdd_44 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十一条（节选）　国家安全机关作出准予许可决定的，应当要求被许可人签订《维护国家安全事项责任书》，告知被许可人需接受监督管理的有关事项，明确其义务与责任。
条件履责分支核对
-/
def check_d97fede34703_31 : Rule := ⟨"国家安全机关作出准予许可决定的", .caseFact, "", .duty, "要求被许可人签订《维护国家安全事项责任书》，告知被许可人需接受监督管理的有关事项，明确其义务与责任"⟩
theorem rule_d97fede34703_31 (e : Evidence) :
    favorable (review check_d97fede34703_31 e) ↔ supported check_d97fede34703_31 e :=
  review_iff check_d97fede34703_31 e
example : tests check_d97fede34703_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十八条（节选）　影响原使用功能或者造成损坏的，应当进行修复，恢复原使用功能后返还；
条件履责分支核对
-/
def check_d3a595e3c30e_48 : Rule := ⟨"影响原使用功能或者造成损坏的", .caseFact, "", .duty, "进行修复，恢复原使用功能后返还"⟩
theorem rule_d3a595e3c30e_48 (e : Evidence) :
    favorable (review check_d3a595e3c30e_48 e) ↔ supported check_d3a595e3c30e_48 e :=
  review_iff check_d3a595e3c30e_48 e
example : tests check_d3a595e3c30e_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三十条（节选）　土地管理部门及其土地监察人员，在行政执法中侵犯相对人合法权益的，应当及时纠正；
条件履责分支核对
-/
def check_358088361cfc_30 : Rule := ⟨"土地管理部门及其土地监察人员，在行政执法中侵犯相对人合法权益的", .caseFact, "", .duty, "及时纠正"⟩
theorem rule_358088361cfc_30 (e : Evidence) :
    favorable (review check_358088361cfc_30 e) ↔ supported check_358088361cfc_30 e :=
  review_iff check_358088361cfc_30 e
example : tests check_358088361cfc_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十条（节选）　不依法实施土地征收、违法用地情况严重或者严重侵害被征地农民利益的，上级人民政府及其自然资源主管部门可以对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报。
条件授权分支核对
-/
def check_a6764ba02342_50 : Rule := ⟨"不依法实施土地征收、违法用地情况严重或者严重侵害被征地农民利益的", .caseFact, "上级人民政府及其自然资源主管部门", .permission, "对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报"⟩
theorem rule_a6764ba02342_50 (e : Evidence) :
    favorable (review check_a6764ba02342_50 e) ↔ supported check_a6764ba02342_50 e :=
  review_iff check_a6764ba02342_50 e
example : tests check_a6764ba02342_50 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十五条（节选）　有害垃圾、其他垃圾等类型的生活垃圾，不具备就近处置条件的，应当纳入城市生活垃圾分类收集运输处理系统。
条件履责分支核对
-/
def check_d29a035b8004_45 : Rule := ⟨"有害垃圾、其他垃圾等类型的生活垃圾，不具备就近处置条件的", .caseFact, "", .duty, "纳入城市生活垃圾分类收集运输处理系统"⟩
theorem rule_d29a035b8004_45 (e : Evidence) :
    favorable (review check_d29a035b8004_45 e) ↔ supported check_d29a035b8004_45 e :=
  review_iff check_d29a035b8004_45 e
example : tests check_d29a035b8004_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十七条（节选）　城建监察人员办理的案件与本人及其近亲属有利害关系，或者有其他关系可能影响案件公正处理的，应当自行回避。
条件履责分支核对
-/
def check_f3cf5c86687a_17 : Rule := ⟨"城建监察人员办理的案件与本人及其近亲属有利害关系，或者有其他关系可能影响案件公正处理的", .caseFact, "", .duty, "自行回避"⟩
theorem rule_f3cf5c86687a_17 (e : Evidence) :
    favorable (review check_f3cf5c86687a_17 e) ↔ supported check_f3cf5c86687a_17 e :=
  review_iff check_f3cf5c86687a_17 e
example : tests check_f3cf5c86687a_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第二十九条（节选）　抵押合同变更、终止或者解除的，抵押双方当事人应当提出书面申请，向原登记部门办理变更或者注销抵押登记。
条件履责分支核对
-/
def check_ce545c71258e_29 : Rule := ⟨"抵押合同变更、终止或者解除的", .caseFact, "抵押双方当事人", .duty, "提出书面申请，向原登记部门办理变更或者注销抵押登记"⟩
theorem rule_ce545c71258e_29 (e : Evidence) :
    favorable (review check_ce545c71258e_29 e) ↔ supported check_ce545c71258e_29 e :=
  review_iff check_ce545c71258e_29 e
example : tests check_ce545c71258e_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十四条（节选）　申请人对登记部门驳回登记申请或者逾期拒不颁发房屋产权证书的，或者异议人认为登记部门驳回异议决定损害其合法权益的，可以依法申请行政复议或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_ce545c71258e_34 : Rule := ⟨"申请人对登记部门驳回登记申请或者逾期拒不颁发房屋产权证书的，或者异议人认为登记部门驳回异议决定损害其合法权益的", .caseFact, "", .permission, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_ce545c71258e_34 (e : Evidence) :
    favorable (review check_ce545c71258e_34 e) ↔ supported check_ce545c71258e_34 e :=
  review_iff check_ce545c71258e_34 e
example : tests check_ce545c71258e_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十三条（节选）　承包经营基本农田的单位或者个人连续两年弃耕抛荒的，发包单位应当终止承包合同，收回发包的基本农田。
条件履责分支核对
-/
def check_bd5961d96c6d_23 : Rule := ⟨"承包经营基本农田的单位或者个人连续两年弃耕抛荒的", .caseFact, "发包单位", .duty, "终止承包合同，收回发包的基本农田"⟩
theorem rule_bd5961d96c6d_23 (e : Evidence) :
    favorable (review check_bd5961d96c6d_23 e) ↔ supported check_bd5961d96c6d_23 e :=
  review_iff check_bd5961d96c6d_23 e
example : tests check_bd5961d96c6d_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十四条（节选）　当事人就劳动人事争议、农村土地承包经营纠纷达成调解协议的，可以共同向有管辖权的劳动人事争议仲裁委员会或者农村土地承包仲裁委员会申请仲裁审查，仲裁委员会对程序和内容合法有效的调解协议出具仲裁调解书。
条件授权分支核对
-/
def check_9f21feb486e4_44 : Rule := ⟨"当事人就劳动人事争议、农村土地承包经营纠纷达成调解协议的", .caseFact, "", .permission, "共同向有管辖权的劳动人事争议仲裁委员会或者农村土地承包仲裁委员会申请仲裁审查，仲裁委员会对程序和内容合法有效的调解协议出具仲裁调解书"⟩
theorem rule_9f21feb486e4_44 (e : Evidence) :
    favorable (review check_9f21feb486e4_44 e) ↔ supported check_9f21feb486e4_44 e :=
  review_iff check_9f21feb486e4_44 e
example : tests check_9f21feb486e4_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第六十条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
条件履责分支核对
-/
def check_9f21feb486e4_60 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并如实记载调解终止理由"⟩
theorem rule_9f21feb486e4_60 (e : Evidence) :
    favorable (review check_9f21feb486e4_60 e) ↔ supported check_9f21feb486e4_60 e :=
  review_iff check_9f21feb486e4_60 e
example : tests check_9f21feb486e4_60 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第十一条（节选）　经批准缓缴的，在缓缴期内免缴滞纳金，缓缴期满后，应当如数补缴失业保险费及其利息。
事后履责分支核对
-/
def check_0bf2f3cfdc27_11 : Rule := ⟨"经批准缓缴的，在缓缴期内免缴滞纳金，缓缴期满后", .after, "", .duty, "如数补缴失业保险费及其利息"⟩
theorem rule_0bf2f3cfdc27_11 (e : Evidence) :
    favorable (review check_0bf2f3cfdc27_11 e) ↔ supported check_0bf2f3cfdc27_11 e :=
  review_iff check_0bf2f3cfdc27_11 e
example : tests check_0bf2f3cfdc27_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第十二条（节选）　单位因破产、解散等原因终止的，在清算财产时，应当依法向主管地方税务机关清偿欠缴的失业保险费。
当时履责分支核对
-/
def check_0bf2f3cfdc27_12 : Rule := ⟨"单位因破产、解散等原因终止的，在清算财产时", .atEvent, "", .duty, "依法向主管地方税务机关清偿欠缴的失业保险费"⟩
theorem rule_0bf2f3cfdc27_12 (e : Evidence) :
    favorable (review check_0bf2f3cfdc27_12 e) ↔ supported check_0bf2f3cfdc27_12 e :=
  review_iff check_0bf2f3cfdc27_12 e
example : tests check_0bf2f3cfdc27_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十九条（节选）　因见义勇为伤残的人员，有劳动能力和就业意愿但未就业的，当地县级人民政府人事、人力资源和社会保障、残疾人联合会等部门应当组织对其进行培训，并按照规定给予职业培训补贴，优先帮扶其就业。
条件履责分支核对
-/
def check_0f8ef197873c_19 : Rule := ⟨"因见义勇为伤残的人员，有劳动能力和就业意愿但未就业的", .caseFact, "当地县级人民政府人事、人力资源和社会保障、残疾人联合会等部门", .duty, "组织对其进行培训，并按照规定给予职业培训补贴，优先帮扶其就业"⟩
theorem rule_0f8ef197873c_19 (e : Evidence) :
    favorable (review check_0f8ef197873c_19 e) ↔ supported check_0f8ef197873c_19 e :=
  review_iff check_0f8ef197873c_19 e
example : tests check_0f8ef197873c_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十条（节选）　见义勇为人员从事个体工商户经营的，工商、税务、质量技术监督等部门应当优先为其办理相关证照，依法免收有关行政事业性收费。
条件履责分支核对
-/
def check_0f8ef197873c_20 : Rule := ⟨"见义勇为人员从事个体工商户经营的", .caseFact, "工商、税务、质量技术监督等部门", .duty, "优先为其办理相关证照，依法免收有关行政事业性收费"⟩
theorem rule_0f8ef197873c_20 (e : Evidence) :
    favorable (review check_0f8ef197873c_20 e) ↔ supported check_0f8ef197873c_20 e :=
  review_iff check_0f8ef197873c_20 e
example : tests check_0f8ef197873c_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十一条（节选）　见义勇为牺牲人员的配偶、生前抚(扶)养的其他家属或者因见义勇为伤残丧失劳动能力的人员，没有住房的，当地人民政府应当为其提供减免租金的租赁用房。
条件履责分支核对
-/
def check_0f8ef197873c_21 : Rule := ⟨"见义勇为牺牲人员的配偶、生前抚(扶)养的其他家属或者因见义勇为伤残丧失劳动能力的人员，没有住房的", .caseFact, "当地人民政府", .duty, "为其提供减免租金的租赁用房"⟩
theorem rule_0f8ef197873c_21 (e : Evidence) :
    favorable (review check_0f8ef197873c_21 e) ↔ supported check_0f8ef197873c_21 e :=
  review_iff check_0f8ef197873c_21 e
example : tests check_0f8ef197873c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十条（节选）　工会、妇女组织发现用人单位违反本条例规定的，应当要求用人单位采取措施予以改正；
条件履责分支核对
-/
def check_6c1afcf18f76_20 : Rule := ⟨"工会、妇女组织发现用人单位违反本条例规定的", .caseFact, "", .duty, "要求用人单位采取措施予以改正"⟩
theorem rule_6c1afcf18f76_20 (e : Evidence) :
    favorable (review check_6c1afcf18f76_20 e) ↔ supported check_6c1afcf18f76_20 e :=
  review_iff check_6c1afcf18f76_20 e
example : tests check_6c1afcf18f76_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十三条（节选）　宗教活动场所新建、扩建、异地重建，或者在宗教活动场所内改建、新建建筑物的，应当依法办理规划、建设、消防、环境保护等相关手续。
条件履责分支核对
-/
def check_ac423f2b220e_23 : Rule := ⟨"宗教活动场所新建、扩建、异地重建，或者在宗教活动场所内改建、新建建筑物的", .caseFact, "", .duty, "依法办理规划、建设、消防、环境保护等相关手续"⟩
theorem rule_ac423f2b220e_23 (e : Evidence) :
    favorable (review check_ac423f2b220e_23 e) ↔ supported check_ac423f2b220e_23 e :=
  review_iff check_ac423f2b220e_23 e
example : tests check_ac423f2b220e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第三十条（节选）　当事人不愿协商、调解的，或者经协商、调解不成的，可以依照合同的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。
条件授权分支核对
-/
def check_c72ec35c080a_30 : Rule := ⟨"当事人不愿协商、调解的，或者经协商、调解不成的", .caseFact, "", .permission, "依照合同的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁"⟩
theorem rule_c72ec35c080a_30 (e : Evidence) :
    favorable (review check_c72ec35c080a_30 e) ↔ supported check_c72ec35c080a_30 e :=
  review_iff check_c72ec35c080a_30 e
example : tests check_c72ec35c080a_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十一条（节选）　决议草案经表决未获通过的，主任会议应当提出对决算问题的决议案，提请常务委员会会议审议决定。
条件履责分支核对
-/
def check_0b08bedcdc43_21 : Rule := ⟨"决议草案经表决未获通过的", .caseFact, "主任会议", .duty, "提出对决算问题的决议案，提请常务委员会会议审议决定"⟩
theorem rule_0b08bedcdc43_21 (e : Evidence) :
    favorable (review check_0b08bedcdc43_21 e) ↔ supported check_0b08bedcdc43_21 e :=
  review_iff check_0b08bedcdc43_21 e
example : tests check_0b08bedcdc43_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十七条（节选）　任期届满未进行换届的，上级工会应当要求限期换届。
条件履责分支核对
-/
def check_e6a3cf3b0c02_17 : Rule := ⟨"任期届满未进行换届的", .caseFact, "上级工会", .duty, "要求限期换届"⟩
theorem rule_e6a3cf3b0c02_17 (e : Evidence) :
    favorable (review check_e6a3cf3b0c02_17 e) ↔ supported check_e6a3cf3b0c02_17 e :=
  review_iff check_e6a3cf3b0c02_17 e
example : tests check_e6a3cf3b0c02_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十六条（节选）　用人单位未及时作出处理，对劳动者生命安全、身体健康造成伤害的，工会应当向有关部门检举或者控告，支持和帮助劳动者维护合法权益。
条件履责分支核对
-/
def check_e6a3cf3b0c02_36 : Rule := ⟨"用人单位未及时作出处理，对劳动者生命安全、身体健康造成伤害的", .caseFact, "工会", .duty, "向有关部门检举或者控告，支持和帮助劳动者维护合法权益"⟩
theorem rule_e6a3cf3b0c02_36 (e : Evidence) :
    favorable (review check_e6a3cf3b0c02_36 e) ↔ supported check_e6a3cf3b0c02_36 e :=
  review_iff check_e6a3cf3b0c02_36 e
example : tests check_e6a3cf3b0c02_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十三条（节选）　寄住在本省的华侨子女，需要就读实施义务教育学校的，应当视同居住地居民子女办理就学手续。
条件履责分支核对
-/
def check_1d876f5b6e0a_23 : Rule := ⟨"寄住在本省的华侨子女，需要就读实施义务教育学校的", .caseFact, "", .duty, "视同居住地居民子女办理就学手续"⟩
theorem rule_1d876f5b6e0a_23 (e : Evidence) :
    favorable (review check_1d876f5b6e0a_23 e) ↔ supported check_1d876f5b6e0a_23 e :=
  review_iff check_1d876f5b6e0a_23 e
example : tests check_1d876f5b6e0a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十八条（节选）　以预收款方式提供商品或者服务的经营者，决定停业或者迁移服务场所的，应当提前三十日以电话、短信、微信、电子邮件等方式通知已交预付款的消费者，并在其经营场所、网站、网店首页、公众号等的醒目位置持续公告经营者的有效联系方式、退款时间、退款方式以及其他补救措施等信息。
条件履责分支核对
-/
def check_daa5c4dc28a9_38 : Rule := ⟨"以预收款方式提供商品或者服务的经营者，决定停业或者迁移服务场所的", .caseFact, "", .duty, "提前三十日以电话、短信、微信、电子邮件等方式通知已交预付款的消费者，并在其经营场所、网站、网店首页、公众号等的醒目位置持续公告经营者的有效联系方式、退款时间、退款方式以及其他补救措施等信息"⟩
theorem rule_daa5c4dc28a9_38 (e : Evidence) :
    favorable (review check_daa5c4dc28a9_38 e) ↔ supported check_daa5c4dc28a9_38 e :=
  review_iff check_daa5c4dc28a9_38 e
example : tests check_daa5c4dc28a9_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十三条（节选）　工会劳动法律监督委员会调查后，认为用人单位不存在违反劳动法律法规、侵害职工合法权益行为的，应当向职工说明；
条件履责分支核对
-/
def check_65c6174df4a3_23 : Rule := ⟨"工会劳动法律监督委员会调查后，认为用人单位不存在违反劳动法律法规、侵害职工合法权益行为的", .caseFact, "", .duty, "向职工说明"⟩
theorem rule_65c6174df4a3_23 (e : Evidence) :
    favorable (review check_65c6174df4a3_23 e) ↔ supported check_65c6174df4a3_23 e :=
  review_iff check_65c6174df4a3_23 e
example : tests check_65c6174df4a3_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十二条（节选）　新建广播电视设施需使用电力、通信管线或者缆线、杆路的，广播电视设施管理单位应当与电力、通信设施产权人协商补偿、保护等事项，依法办理相关手续。
条件履责分支核对
-/
def check_568a48b678f6_12 : Rule := ⟨"新建广播电视设施需使用电力、通信管线或者缆线、杆路的", .caseFact, "广播电视设施管理单位", .duty, "与电力、通信设施产权人协商补偿、保护等事项，依法办理相关手续"⟩
theorem rule_568a48b678f6_12 (e : Evidence) :
    favorable (review check_568a48b678f6_12 e) ↔ supported check_568a48b678f6_12 e :=
  review_iff check_568a48b678f6_12 e
example : tests check_568a48b678f6_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十二条（节选）　应征入伍的公民，入伍前与机关、团体、企业事业单位及其他组织签订的劳动合同期限未满，本人要求顺延的，原单位应当按其服役年限顺延。
条件履责分支核对
-/
def check_39a786f2b6fd_22 : Rule := ⟨"应征入伍的公民，入伍前与机关、团体、企业事业单位及其他组织签订的劳动合同期限未满，本人要求顺延的", .caseFact, "原单位", .duty, "按其服役年限顺延"⟩
theorem rule_39a786f2b6fd_22 (e : Evidence) :
    favorable (review check_39a786f2b6fd_22 e) ↔ supported check_39a786f2b6fd_22 e :=
  review_iff check_39a786f2b6fd_22 e
example : tests check_39a786f2b6fd_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十一条（节选）　房屋明显倾斜、变形，或者房屋主体结构发生明显结构裂缝、变形、腐蚀，需要继续使用的，房屋使用安全责任人应当立即委托进行房屋安全鉴定。
条件履责分支核对
-/
def check_acc8978a5a84_31 : Rule := ⟨"房屋明显倾斜、变形，或者房屋主体结构发生明显结构裂缝、变形、腐蚀，需要继续使用的", .caseFact, "房屋使用安全责任人", .duty, "立即委托进行房屋安全鉴定"⟩
theorem rule_acc8978a5a84_31 (e : Evidence) :
    favorable (review check_acc8978a5a84_31 e) ↔ supported check_acc8978a5a84_31 e :=
  review_iff check_acc8978a5a84_31 e
example : tests check_acc8978a5a84_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十条（节选）　技术特别复杂、专业要求特别高或者国家有特殊要求的招标项目，采取随机抽取方式确定的专家难以胜任的，经有关行政监督部门确认后，可以由招标人直接确定。
事后授权分支核对
-/
def check_e6718b0a6d5c_40 : Rule := ⟨"技术特别复杂、专业要求特别高或者国家有特殊要求的招标项目，采取随机抽取方式确定的专家难以胜任的，经有关行政监督部门确认后", .after, "", .permission, "由招标人直接确定"⟩
theorem rule_e6718b0a6d5c_40 (e : Evidence) :
    favorable (review check_e6718b0a6d5c_40 e) ↔ supported check_e6718b0a6d5c_40 e :=
  review_iff check_e6718b0a6d5c_40 e
example : tests check_e6718b0a6d5c_40 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十二条（节选）　驻边防、海岛、高山等艰苦地区的部队，舰（船）艇部队，新组建的部队需要在城镇建设供部队使用的保障性住房的，县级以上地方人民政府应当给予支持和优惠。
条件履责分支核对
-/
def check_e28281b09d7b_12 : Rule := ⟨"驻边防、海岛、高山等艰苦地区的部队，舰（船）艇部队，新组建的部队需要在城镇建设供部队使用的保障性住房的", .caseFact, "县级以上地方人民政府", .duty, "给予支持和优惠"⟩
theorem rule_e28281b09d7b_12 (e : Evidence) :
    favorable (review check_e28281b09d7b_12 e) ↔ supported check_e28281b09d7b_12 e :=
  review_iff check_e28281b09d7b_12 e
example : tests check_e28281b09d7b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十四条（节选）　未成年人的父母离婚时，应当妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见。
当时履责分支核对
-/
def check_db4030f7699c_14 : Rule := ⟨"未成年人的父母离婚时", .atEvent, "", .duty, "妥善处理未成年子女的抚养、教育、探望、财产等事宜，听取有表达意愿能力未成年人的意见"⟩
theorem rule_db4030f7699c_14 (e : Evidence) :
    favorable (review check_db4030f7699c_14 e) ↔ supported check_db4030f7699c_14 e :=
  review_iff check_db4030f7699c_14 e
example : tests check_db4030f7699c_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十条（节选）　村集体进行收益分配前，应当核算全年的收入和支出，清理财产和债权债务，做好承包合同的结算和兑现。
事前履责分支核对
-/
def check_a4e5b9f52cc8_10 : Rule := ⟨"村集体进行收益分配前", .before, "", .duty, "核算全年的收入和支出，清理财产和债权债务，做好承包合同的结算和兑现"⟩
theorem rule_a4e5b9f52cc8_10 (e : Evidence) :
    favorable (review check_a4e5b9f52cc8_10 e) ↔ supported check_a4e5b9f52cc8_10 e :=
  review_iff check_a4e5b9f52cc8_10 e
example : tests check_a4e5b9f52cc8_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十四条（节选）　村集体因发展生产需要借贷资金的，应当先提出方案，并经村民会议或者村民代表会议通过，报县级农业农村行政主管部门和乡（镇）人民政府备案。
条件履责分支核对
-/
def check_a4e5b9f52cc8_14 : Rule := ⟨"村集体因发展生产需要借贷资金的", .caseFact, "", .duty, "先提出方案，并经村民会议或者村民代表会议通过，报县级农业农村行政主管部门和乡（镇）人民政府备案"⟩
theorem rule_a4e5b9f52cc8_14 (e : Evidence) :
    favorable (review check_a4e5b9f52cc8_14 e) ↔ supported check_a4e5b9f52cc8_14 e :=
  review_iff check_a4e5b9f52cc8_14 e
example : tests check_a4e5b9f52cc8_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第九条（节选）　争议解决并明确权属后，当事人所在地人民政府共同的上一级地方人民政府林权争议调处部门应当依法或者依照双方协议，将林地补偿费、林木补偿费、安置补助费和征用争议山场的补偿费，以及变卖木材、果实所得收益等一次性足额支付权利人。
事后履责分支核对
-/
def check_4d05489d519a_9 : Rule := ⟨"争议解决并明确权属后", .after, "当事人所在地人民政府共同的上一级地方人民政府林权争议调处部门", .duty, "依法或者依照双方协议，将林地补偿费、林木补偿费、安置补助费和征用争议山场的补偿费，以及变卖木材、果实所得收益等一次性足额支付权利人"⟩
theorem rule_4d05489d519a_9 (e : Evidence) :
    favorable (review check_4d05489d519a_9 e) ↔ supported check_4d05489d519a_9 e :=
  review_iff check_4d05489d519a_9 e
example : tests check_4d05489d519a_9 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十八条（节选）　民营经济组织内部工作人员实施职务侵占、挪用资金、行贿受贿、非法经营同类营业、为亲友非法牟利以及徇私舞弊低价折股或者低价出售企业资产等行为构成犯罪的，司法机关应当依法查处，加大追赃挽损力度，提高办案质效。
条件履责分支核对
-/
def check_7598e0f34fdd_68 : Rule := ⟨"民营经济组织内部工作人员实施职务侵占、挪用资金、行贿受贿、非法经营同类营业、为亲友非法牟利以及徇私舞弊低价折股或者低价出售企业资产等行为构成犯罪的", .caseFact, "司法机关", .duty, "依法查处，加大追赃挽损力度，提高办案质效"⟩
theorem rule_7598e0f34fdd_68 (e : Evidence) :
    favorable (review check_7598e0f34fdd_68 e) ↔ supported check_7598e0f34fdd_68 e :=
  review_iff check_7598e0f34fdd_68 e
example : tests check_7598e0f34fdd_68 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二十二条（节选）　在水利工程管理范围内确有必要建设工程设施和建筑物、构筑物的，建设单位应当事先征得水利工程管理单位同意，并报水行政主管部门或者其他水利工程主管部门审批；
条件履责分支核对
-/
def check_9d12f80c5e90_22 : Rule := ⟨"在水利工程管理范围内确有必要建设工程设施和建筑物、构筑物的", .caseFact, "建设单位", .duty, "事先征得水利工程管理单位同意，并报水行政主管部门或者其他水利工程主管部门审批"⟩
theorem rule_9d12f80c5e90_22 (e : Evidence) :
    favorable (review check_9d12f80c5e90_22 e) ↔ supported check_9d12f80c5e90_22 e :=
  review_iff check_9d12f80c5e90_22 e
example : tests check_9d12f80c5e90_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十三条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理、旅游开发、水利水电开发、经济开发区建设、地质灾害防治点等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_2b2492101078_13 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理、旅游开发、水利水电开发、经济开发区建设、地质灾害防治点等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_2b2492101078_13 (e : Evidence) :
    favorable (review check_2b2492101078_13 e) ↔ supported check_2b2492101078_13 e :=
  review_iff check_2b2492101078_13 e
example : tests check_2b2492101078_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十八条（节选）　考核不达标的，有关地方人民政府应当采取有效措施削减水污染物排放量，直至出界断面水质达标。
条件履责分支核对
-/
def check_b68f96ee18c7_18 : Rule := ⟨"考核不达标的", .caseFact, "有关地方人民政府", .duty, "采取有效措施削减水污染物排放量，直至出界断面水质达标"⟩
theorem rule_b68f96ee18c7_18 (e : Evidence) :
    favorable (review check_b68f96ee18c7_18 e) ↔ supported check_b68f96ee18c7_18 e :=
  review_iff check_b68f96ee18c7_18 e
example : tests check_b68f96ee18c7_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十四条（节选）　确需调整或者填堵、缩减的，应当进行科学论证，并经县级以上地方人民政府水行政主管部门会同同级人民政府国土资源、城乡规划、海洋渔业等部门审查同意，报本级人民政府批准后实施。
条件履责分支核对
-/
def check_798fa7fb70fa_24 : Rule := ⟨"确需调整或者填堵、缩减的", .caseFact, "", .duty, "进行科学论证，并经县级以上地方人民政府水行政主管部门会同同级人民政府国土资源、城乡规划、海洋渔业等部门审查同意，报本级人民政府批准后实施"⟩
theorem rule_798fa7fb70fa_24 (e : Evidence) :
    favorable (review check_798fa7fb70fa_24 e) ↔ supported check_798fa7fb70fa_24 e :=
  review_iff check_798fa7fb70fa_24 e
example : tests check_798fa7fb70fa_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十九条（节选）　政府因调整或者修改水产增养殖布局规划，给水产养殖者造成经济损失的，应当根据损失程度给予合理补偿。
条件履责分支核对
-/
def check_c9b5488f0aca_19 : Rule := ⟨"政府因调整或者修改水产增养殖布局规划，给水产养殖者造成经济损失的", .caseFact, "", .duty, "根据损失程度给予合理补偿"⟩
theorem rule_c9b5488f0aca_19 (e : Evidence) :
    favorable (review check_c9b5488f0aca_19 e) ↔ supported check_c9b5488f0aca_19 e :=
  review_iff check_c9b5488f0aca_19 e
example : tests check_c9b5488f0aca_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十五条（节选）　对申请在浅海、滩涂水产增养殖规划区内采矿、筑坝、围垦、兴建海港工程的，有关主管部门在审批时，应当事先听取同级渔业行政主管部门意见。
当时履责分支核对
-/
def check_c9b5488f0aca_25 : Rule := ⟨"对申请在浅海、滩涂水产增养殖规划区内采矿、筑坝、围垦、兴建海港工程的，有关主管部门在审批时", .atEvent, "", .duty, "事先听取同级渔业行政主管部门意见"⟩
theorem rule_c9b5488f0aca_25 (e : Evidence) :
    favorable (review check_c9b5488f0aca_25 e) ↔ supported check_c9b5488f0aca_25 e :=
  review_iff check_c9b5488f0aca_25 e
example : tests check_c9b5488f0aca_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十二条（节选）　有适宜测绘成果的，应当利用已有的测绘成果，避免重复测绘。
条件履责分支核对
-/
def check_5ca802163610_32 : Rule := ⟨"有适宜测绘成果的", .caseFact, "", .duty, "利用已有的测绘成果，避免重复测绘"⟩
theorem rule_5ca802163610_32 (e : Evidence) :
    favorable (review check_5ca802163610_32 e) ↔ supported check_5ca802163610_32 e :=
  review_iff check_5ca802163610_32 e
example : tests check_5ca802163610_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十三条（节选）　历史文化街区、历史建筑、传统风貌建筑因客观条件无法满足消防技术标准的，设区的市、县级人民政府住房和城乡建设主管部门应当会同消防救援机构和其他有关部门，通过专家论证等方式制定与保护相匹配的防火安全保障方案。
条件履责分支核对
-/
def check_ef8e53219b83_33 : Rule := ⟨"历史文化街区、历史建筑、传统风貌建筑因客观条件无法满足消防技术标准的", .caseFact, "设区的市、县级人民政府住房和城乡建设主管部门", .duty, "会同消防救援机构和其他有关部门，通过专家论证等方式制定与保护相匹配的防火安全保障方案"⟩
theorem rule_ef8e53219b83_33 (e : Evidence) :
    favorable (review check_ef8e53219b83_33 e) ↔ supported check_ef8e53219b83_33 e :=
  review_iff check_ef8e53219b83_33 e
example : tests check_ef8e53219b83_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三条（节选）　在本省行政区域内从事渔港规划、建设、经营和管理，渔业船舶设计、建造、修理、使用和管理，以及其他相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_e15f6fdb746a_3 : Rule := ⟨"在本省行政区域内从事渔港规划、建设、经营和管理，渔业船舶设计、建造、修理、使用和管理，以及其他相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_e15f6fdb746a_3 (e : Evidence) :
    favorable (review check_e15f6fdb746a_3 e) ↔ supported check_e15f6fdb746a_3 e :=
  review_iff check_e15f6fdb746a_3 e
example : tests check_e15f6fdb746a_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十七条（节选）　港口岸线使用年限届满，取得港口岸线使用许可的单位和个人确需继续使用港口岸线的，应当于届满六十日前向港口行政管理部门提出续期使用的申请。
条件履责分支核对
-/
def check_5ab1fd097ab2_17 : Rule := ⟨"港口岸线使用年限届满，取得港口岸线使用许可的单位和个人确需继续使用港口岸线的", .caseFact, "", .duty, "于届满六十日前向港口行政管理部门提出续期使用的申请"⟩
theorem rule_5ab1fd097ab2_17 (e : Evidence) :
    favorable (review check_5ab1fd097ab2_17 e) ↔ supported check_5ab1fd097ab2_17 e :=
  review_iff check_5ab1fd097ab2_17 e
example : tests check_5ab1fd097ab2_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第七条（节选）　分期建设或者有两个以上建设单位开发建设的区域，其设置的配套设施设备共用的，应当划分为一个物业服务区域。
条件履责分支核对
-/
def check_52156570acf2_7 : Rule := ⟨"分期建设或者有两个以上建设单位开发建设的区域，其设置的配套设施设备共用的", .caseFact, "", .duty, "划分为一个物业服务区域"⟩
theorem rule_52156570acf2_7 (e : Evidence) :
    favorable (review check_52156570acf2_7 e) ↔ supported check_52156570acf2_7 e :=
  review_iff check_52156570acf2_7 e
example : tests check_52156570acf2_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十二条（节选）　有关部门接到报告后，应当按照有关法律、法规规定的时限进小区调查核实查处，将查处情况告知物业服务企业，并同时告知业主委员会或者临时物业管理委员会。
事后履责分支核对
-/
def check_52156570acf2_52 : Rule := ⟨"有关部门接到报告后", .after, "", .duty, "按照有关法律、法规规定的时限进小区调查核实查处，将查处情况告知物业服务企业，并同时告知业主委员会或者临时物业管理委员会"⟩
theorem rule_52156570acf2_52 (e : Evidence) :
    favorable (review check_52156570acf2_52 e) ↔ supported check_52156570acf2_52 e :=
  review_iff check_52156570acf2_52 e
example : tests check_52156570acf2_52 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十条（节选）　省人民政府林业主管部门组织编制或者调整生态公益林建设与保护规划时，应当公开规划草案，采取座谈会、论证会、听证会等形式征求有关部门、基层人民政府、专家和利害关系人的意见。
当时履责分支核对
-/
def check_f4396bc09c9d_10 : Rule := ⟨"省人民政府林业主管部门组织编制或者调整生态公益林建设与保护规划时", .atEvent, "", .duty, "公开规划草案，采取座谈会、论证会、听证会等形式征求有关部门、基层人民政府、专家和利害关系人的意见"⟩
theorem rule_f4396bc09c9d_10 (e : Evidence) :
    favorable (review check_f4396bc09c9d_10 e) ↔ supported check_f4396bc09c9d_10 e :=
  review_iff check_f4396bc09c9d_10 e
example : tests check_f4396bc09c9d_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十二条（节选）　公示期满，利害关系人无异议或者异议不成立的，应当与林地、林木所有者签订区划界定书。
条件履责分支核对
-/
def check_f4396bc09c9d_12 : Rule := ⟨"公示期满，利害关系人无异议或者异议不成立的", .caseFact, "", .duty, "与林地、林木所有者签订区划界定书"⟩
theorem rule_f4396bc09c9d_12 (e : Evidence) :
    favorable (review check_f4396bc09c9d_12 e) ↔ supported check_f4396bc09c9d_12 e :=
  review_iff check_f4396bc09c9d_12 e
example : tests check_f4396bc09c9d_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十三条（节选）　因划定海底电缆保护区范围，需要提前收回海域使用权的，应当依法对原海域使用权人给予相应补偿。
条件履责分支核对
-/
def check_fdf5f53d1ffe_23 : Rule := ⟨"因划定海底电缆保护区范围，需要提前收回海域使用权的", .caseFact, "", .duty, "依法对原海域使用权人给予相应补偿"⟩
theorem rule_fdf5f53d1ffe_23 (e : Evidence) :
    favorable (review check_fdf5f53d1ffe_23 e) ↔ supported check_fdf5f53d1ffe_23 e :=
  review_iff check_fdf5f53d1ffe_23 e
example : tests check_fdf5f53d1ffe_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第二十五条（节选）　在海底、江河电缆保护区内从事港口航道设施维护作业前，对可能破坏海底、江河电缆管道安全的，作业单位应当与海底、江河电缆管道所有者协商，采取有效的防护措施，就相关的技术处理、保护措施和损害赔偿等事项达成协议。
条件履责分支核对
-/
def check_e3195043a382_25 : Rule := ⟨"在海底、江河电缆保护区内从事港口航道设施维护作业前，对可能破坏海底、江河电缆管道安全的", .caseFact, "作业单位", .duty, "与海底、江河电缆管道所有者协商，采取有效的防护措施，就相关的技术处理、保护措施和损害赔偿等事项达成协议"⟩
theorem rule_e3195043a382_25 (e : Evidence) :
    favorable (review check_e3195043a382_25 e) ↔ supported check_e3195043a382_25 e :=
  review_iff check_e3195043a382_25 e
example : tests check_e3195043a382_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第四十五条（节选）　用户自备电源接入电网，或者对已接入电网的自备电源进行装拆、更换接线方式、拆除或者移动闭锁装置的，应当向供电企业办理相关手续。
条件履责分支核对
-/
def check_e3195043a382_45 : Rule := ⟨"用户自备电源接入电网，或者对已接入电网的自备电源进行装拆、更换接线方式、拆除或者移动闭锁装置的", .caseFact, "", .duty, "向供电企业办理相关手续"⟩
theorem rule_e3195043a382_45 (e : Evidence) :
    favorable (review check_e3195043a382_45 e) ↔ supported check_e3195043a382_45 e :=
  review_iff check_e3195043a382_45 e
example : tests check_e3195043a382_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十三条（节选）　省、设区的市人民政府红色文化遗存管理部门收到认定申请后进行审核，对不符合要求的，应当要求申请人补正；
条件履责分支核对
-/
def check_3e274fecfd86_13 : Rule := ⟨"省、设区的市人民政府红色文化遗存管理部门收到认定申请后进行审核，对不符合要求的", .caseFact, "", .duty, "要求申请人补正"⟩
theorem rule_3e274fecfd86_13 (e : Evidence) :
    favorable (review check_3e274fecfd86_13 e) ↔ supported check_3e274fecfd86_13 e :=
  review_iff check_3e274fecfd86_13 e
example : tests check_3e274fecfd86_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十四条（节选）　确有原因不能亲自照料的，可以按照老年人的意愿，委托他人或者养老机构等照料。
条件授权分支核对
-/
def check_852b3b54a213_14 : Rule := ⟨"确有原因不能亲自照料的", .caseFact, "", .permission, "按照老年人的意愿，委托他人或者养老机构等照料"⟩
theorem rule_852b3b54a213_14 (e : Evidence) :
    favorable (review check_852b3b54a213_14 e) ↔ supported check_852b3b54a213_14 e :=
  review_iff check_852b3b54a213_14 e
example : tests check_852b3b54a213_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十八条（节选）　行政执法人员在进行执法活动时，应当主动出示执法证件，向当事人和相关人员表明身份。
当时履责分支核对
-/
def check_10af3cef6da8_48 : Rule := ⟨"行政执法人员在进行执法活动时", .atEvent, "", .duty, "主动出示执法证件，向当事人和相关人员表明身份"⟩
theorem rule_10af3cef6da8_48 (e : Evidence) :
    favorable (review check_10af3cef6da8_48 e) ↔ supported check_10af3cef6da8_48 e :=
  review_iff check_10af3cef6da8_48 e
example : tests check_10af3cef6da8_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第四十二条（节选）　机动车维修经营者对机动车进行整车修理、总成修理、二级维护的，应当与托修方签订合同，并按照规定进行竣工质量检验，建立机动车维修档案。
条件履责分支核对
-/
def check_5a4237eca946_42 : Rule := ⟨"机动车维修经营者对机动车进行整车修理、总成修理、二级维护的", .caseFact, "", .duty, "与托修方签订合同，并按照规定进行竣工质量检验，建立机动车维修档案"⟩
theorem rule_5a4237eca946_42 (e : Evidence) :
    favorable (review check_5a4237eca946_42 e) ↔ supported check_5a4237eca946_42 e :=
  review_iff check_5a4237eca946_42 e
example : tests check_5a4237eca946_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十七条（节选）　实行备案制的建设项目，在备案后项目初步设计前，应当开展地震安全性评价并按照规定进行抗震设防。
事前履责分支核对
-/
def check_184ed64d7549_27 : Rule := ⟨"实行备案制的建设项目，在备案后项目初步设计前", .before, "", .duty, "开展地震安全性评价并按照规定进行抗震设防"⟩
theorem rule_184ed64d7549_27 (e : Evidence) :
    favorable (review check_184ed64d7549_27 e) ↔ supported check_184ed64d7549_27 e :=
  review_iff check_184ed64d7549_27 e
example : tests check_184ed64d7549_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十三条（节选）　县级以上地方人民政府财政部门在预算编制过程中，应当加强与本级人大财经委、常委会有关工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、支出重点等听取意见，及时报告预算编制工作进展情况。
期间履责分支核对
-/
def check_d4eef2272051_13 : Rule := ⟨"县级以上地方人民政府财政部门在预算编制过程中", .during, "", .duty, "加强与本级人大财经委、常委会有关工作机构的沟通，就预算编制的指导思想、基本原则、收支政策、支出重点等听取意见，及时报告预算编制工作进展情况"⟩
theorem rule_d4eef2272051_13 (e : Evidence) :
    favorable (review check_d4eef2272051_13 e) ↔ supported check_d4eef2272051_13 e :=
  review_iff check_d4eef2272051_13 e
example : tests check_d4eef2272051_13 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十七条（节选）　建设项目完成后，建设单位或者个人应当向风景名胜区管理机构报送建设项目有关文件和资料，并依法向所在地人民政府城乡规划、住房和城乡建设主管部门申请办理规划条件核实，组织竣工验收。
事后履责分支核对
-/
def check_73e408255b19_27 : Rule := ⟨"建设项目完成后", .after, "建设单位或者个人", .duty, "向风景名胜区管理机构报送建设项目有关文件和资料，并依法向所在地人民政府城乡规划、住房和城乡建设主管部门申请办理规划条件核实，组织竣工验收"⟩
theorem rule_73e408255b19_27 (e : Evidence) :
    favorable (review check_73e408255b19_27 e) ↔ supported check_73e408255b19_27 e :=
  review_iff check_73e408255b19_27 e
example : tests check_73e408255b19_27 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
