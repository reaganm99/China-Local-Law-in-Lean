import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第四条（节选）　县级以上人民政府价格主管部门负责本行政区域内的价格工作，其他相关部门在各自的职责范围内，负责有关的价格工作。
机构身份与职责记录
-/
def check_1a4f310e09fc_4 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "本行政区域内的价格工作，其他相关部门在各自的职责范围内，负责有关的价格工作", .responsible⟩
theorem rule_1a4f310e09fc_4 (e : Evidence) :
    review check_1a4f310e09fc_4 e = finding check_1a4f310e09fc_4.role true ↔ e.sameCase = true ∧
    e.identity check_1a4f310e09fc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a4f310e09fc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a4f310e09fc_4.office check_1a4f310e09fc_4.remit = .yes :=
  seen_iff check_1a4f310e09fc_4 e
example : tests check_1a4f310e09fc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第四十一条（节选）　价格主管部门可以根据单位和个人的申请，对相关商品和服务价格进行公正性认定。
机构身份与可选事项记录
-/
def check_1a4f310e09fc_41 : Rule :=
  ⟨"价格主管部门", "根据单位和个人的申请，对相关商品和服务价格进行公正性认定", .permission⟩
theorem rule_1a4f310e09fc_41 (e : Evidence) :
    review check_1a4f310e09fc_41 e = finding check_1a4f310e09fc_41.role true ↔ e.sameCase = true ∧
    e.identity check_1a4f310e09fc_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a4f310e09fc_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a4f310e09fc_41.office check_1a4f310e09fc_41.remit = .yes :=
  seen_iff check_1a4f310e09fc_41 e
example : tests check_1a4f310e09fc_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十七条（节选）　〔集团企业职代会〕集团企业的总公司和各分公司、分厂、车间以及其他分支机构可以按照一定比例选举产生职工代表，召开集团企业职工代表大会，实行企业民主管理。
机构身份与可选事项记录
-/
def check_e69b71c6de7d_17 : Rule :=
  ⟨"〔集团企业职代会〕集团企业的总公司和各分公司、分厂、车间以及其他分支机构", "按照一定比例选举产生职工代表，召开集团企业职工代表大会，实行企业民主管理", .permission⟩
theorem rule_e69b71c6de7d_17 (e : Evidence) :
    review check_e69b71c6de7d_17 e = finding check_e69b71c6de7d_17.role true ↔ e.sameCase = true ∧
    e.identity check_e69b71c6de7d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e69b71c6de7d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e69b71c6de7d_17.office check_e69b71c6de7d_17.remit = .yes :=
  seen_iff check_e69b71c6de7d_17 e
example : tests check_e69b71c6de7d_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十五条（节选）　县级以上地方各级人民代表大会常务委员会应当有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识。
机构身份与应办事项记录
-/
def check_b2b4f1052571_35 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会", "有计划地组织代表参加履职学习，协助代表全面熟悉人民代表大会制度、掌握履行代表职务所需的法律知识和其他专业知识", .duty⟩
theorem rule_b2b4f1052571_35 (e : Evidence) :
    review check_b2b4f1052571_35 e = finding check_b2b4f1052571_35.role true ↔ e.sameCase = true ∧
    e.identity check_b2b4f1052571_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b2b4f1052571_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b2b4f1052571_35.office check_b2b4f1052571_35.remit = .yes :=
  seen_iff check_b2b4f1052571_35 e
example : tests check_b2b4f1052571_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十四条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
机构身份与权利行使记录
-/
def check_b2b4f1052571_44 : Rule :=
  ⟨"选民或者选举单位", "依法罢免自己选出的代表", .entitlement⟩
theorem rule_b2b4f1052571_44 (e : Evidence) :
    review check_b2b4f1052571_44 e = finding check_b2b4f1052571_44.role true ↔ e.sameCase = true ∧
    e.identity check_b2b4f1052571_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b2b4f1052571_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b2b4f1052571_44.office check_b2b4f1052571_44.remit = .yes :=
  seen_iff check_b2b4f1052571_44 e
example : tests check_b2b4f1052571_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第五条（节选）　县级以上人民政府语言文字工作部门负责国家通用语言文字推广使用的管理和监督工作，其办事机构设在同级人民政府教育行政管理部门。
机构身份与职责记录
-/
def check_c41f018e438d_5 : Rule :=
  ⟨"县级以上人民政府语言文字工作部门", "国家通用语言文字推广使用的管理和监督工作，其办事机构设在同级人民政府教育行政管理部门", .responsible⟩
theorem rule_c41f018e438d_5 (e : Evidence) :
    review check_c41f018e438d_5 e = finding check_c41f018e438d_5.role true ↔ e.sameCase = true ∧
    e.identity check_c41f018e438d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c41f018e438d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c41f018e438d_5.office check_c41f018e438d_5.remit = .yes :=
  seen_iff check_c41f018e438d_5 e
example : tests check_c41f018e438d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十八条（节选）　未通过清洁生产审核的企业必须限产或者停产整顿。
机构身份与应办事项记录
-/
def check_3d8e0b707c23_28 : Rule :=
  ⟨"未通过清洁生产审核的企业", "限产或者停产整顿", .duty⟩
theorem rule_3d8e0b707c23_28 (e : Evidence) :
    review check_3d8e0b707c23_28 e = finding check_3d8e0b707c23_28.role true ↔ e.sameCase = true ∧
    e.identity check_3d8e0b707c23_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d8e0b707c23_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d8e0b707c23_28.office check_3d8e0b707c23_28.remit = .yes :=
  seen_iff check_3d8e0b707c23_28 e
example : tests check_3d8e0b707c23_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十条（节选）　省属国有水工程管理单位负责其工程管理范围和保护范围内的水行政执法工作，查处、纠正违法行为，调解水事纠纷，维护水事秩序。
机构身份与职责记录
-/
def check_7b5cea3799a4_10 : Rule :=
  ⟨"省属国有水工程管理单位", "其工程管理范围和保护范围内的水行政执法工作，查处、纠正违法行为，调解水事纠纷，维护水事秩序", .responsible⟩
theorem rule_7b5cea3799a4_10 (e : Evidence) :
    review check_7b5cea3799a4_10 e = finding check_7b5cea3799a4_10.role true ↔ e.sameCase = true ∧
    e.identity check_7b5cea3799a4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7b5cea3799a4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7b5cea3799a4_10.office check_7b5cea3799a4_10.remit = .yes :=
  seen_iff check_7b5cea3799a4_10 e
example : tests check_7b5cea3799a4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第三十条（节选）　神木市、石峁遗址所在地的镇人民政府应当采取措施，引导鼓励石峁遗址保护区划内的居民从事石峁遗址展示利用相关的服务业。
机构身份与应办事项记录
-/
def check_e26d9d33de57_30 : Rule :=
  ⟨"神木市、石峁遗址所在地的镇人民政府", "采取措施，引导鼓励石峁遗址保护区划内的居民从事石峁遗址展示利用相关的服务业", .duty⟩
theorem rule_e26d9d33de57_30 (e : Evidence) :
    review check_e26d9d33de57_30 e = finding check_e26d9d33de57_30.role true ↔ e.sameCase = true ∧
    e.identity check_e26d9d33de57_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e26d9d33de57_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e26d9d33de57_30.office check_e26d9d33de57_30.remit = .yes :=
  seen_iff check_e26d9d33de57_30 e
example : tests check_e26d9d33de57_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六条（节选）　县级以上人民政府卫生和计划生育行政部门主管本行政区域内艾滋病防治及其监督管理工作。
机构身份与职责记录
-/
def check_cd25b39cb4e5_6 : Rule :=
  ⟨"县级以上人民政府卫生和计划生育行政部门", "本行政区域内艾滋病防治及其监督管理工作", .responsible⟩
theorem rule_cd25b39cb4e5_6 (e : Evidence) :
    review check_cd25b39cb4e5_6 e = finding check_cd25b39cb4e5_6.role true ↔ e.sameCase = true ∧
    e.identity check_cd25b39cb4e5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd25b39cb4e5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd25b39cb4e5_6.office check_cd25b39cb4e5_6.remit = .yes :=
  seen_iff check_cd25b39cb4e5_6 e
example : tests check_cd25b39cb4e5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
