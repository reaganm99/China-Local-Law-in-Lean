import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第三十九条（节选）　省人民政府支持有条件的高等学校、职业学校开展委托培养，优化设置乡村振兴相关专业，加强物流管理、康养文旅、养老服务等相关学科专业建设，推动高等学校、职业学校、科研机构、企业与乡村合作共建，发展面向乡村振兴的职业教育，培养创新型、复合型、应用型人才。
明示公共机构与工作事项核对
-/
def check_2774f6746c99_39 : Rule :=
  ⟨"省人民政府", "支持有条件的高等学校、职业学校开展委托培养，优化设置乡村振兴相关专业，加强物流管理、康养文旅、养老服务等相关学科专业建设，推动高等学校、职业学校、科研机构、企业与乡村合作共建，发展面向乡村振兴的职业教育，培养创新型、复合型、应用型人才", .responsible⟩
theorem rule_2774f6746c99_39 (e : Evidence) :
    review check_2774f6746c99_39 e = finding check_2774f6746c99_39.role true ↔ e.sameCase = true ∧
    e.identity check_2774f6746c99_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2774f6746c99_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2774f6746c99_39.office check_2774f6746c99_39.remit = .yes :=
  seen_iff check_2774f6746c99_39 e
example : tests check_2774f6746c99_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十条（节选）　公安机关办理特种行业许可的程序，按照《公安机关行政许可工作规定》执行。
明示公共机构与工作事项核对
-/
def check_864f6caba34a_10 : Rule :=
  ⟨"公安机关", "办理特种行业许可的程序，按照《公安机关行政许可工作规定》执行", .responsible⟩
theorem rule_864f6caba34a_10 (e : Evidence) :
    review check_864f6caba34a_10 e = finding check_864f6caba34a_10.role true ↔ e.sameCase = true ∧
    e.identity check_864f6caba34a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_864f6caba34a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_864f6caba34a_10.office check_864f6caba34a_10.remit = .yes :=
  seen_iff check_864f6caba34a_10 e
example : tests check_864f6caba34a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第六条（节选）　省、设区的市的人民代表大会常务委员会和地区人大工作委员会指导本行政区域内县、乡两级人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_187968d4aeae_6 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会和地区人大工作委员会", "指导本行政区域内县、乡两级人民代表大会代表的选举工作", .responsible⟩
theorem rule_187968d4aeae_6 (e : Evidence) :
    review check_187968d4aeae_6 e = finding check_187968d4aeae_6.role true ↔ e.sameCase = true ∧
    e.identity check_187968d4aeae_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_187968d4aeae_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_187968d4aeae_6.office check_187968d4aeae_6.remit = .yes :=
  seen_iff check_187968d4aeae_6 e
example : tests check_187968d4aeae_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十条（节选）　县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，并制发代表证。
明示公共机构与工作事项核对
-/
def check_187968d4aeae_50 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，并制发代表证", .responsible⟩
theorem rule_187968d4aeae_50 (e : Evidence) :
    review check_187968d4aeae_50 e = finding check_187968d4aeae_50.role true ↔ e.sameCase = true ∧
    e.identity check_187968d4aeae_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_187968d4aeae_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_187968d4aeae_50.office check_187968d4aeae_50.remit = .yes :=
  seen_iff check_187968d4aeae_50 e
example : tests check_187968d4aeae_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十七条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示公共机构与工作事项核对
-/
def check_84ad85b43a94_27 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求", .responsible⟩
theorem rule_84ad85b43a94_27 (e : Evidence) :
    review check_84ad85b43a94_27 e = finding check_84ad85b43a94_27.role true ↔ e.sameCase = true ∧
    e.identity check_84ad85b43a94_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84ad85b43a94_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84ad85b43a94_27.office check_84ad85b43a94_27.remit = .yes :=
  seen_iff check_84ad85b43a94_27 e
example : tests check_84ad85b43a94_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十条（节选）　常务委员会行使监督职权的情况，向社会公开。
明示公共机构与工作事项核对
-/
def check_4c1bc09cc0a7_10 : Rule :=
  ⟨"常务委员会", "行使监督职权的情况，向社会公开", .responsible⟩
theorem rule_4c1bc09cc0a7_10 (e : Evidence) :
    review check_4c1bc09cc0a7_10 e = finding check_4c1bc09cc0a7_10.role true ↔ e.sameCase = true ∧
    e.identity check_4c1bc09cc0a7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4c1bc09cc0a7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4c1bc09cc0a7_10.office check_4c1bc09cc0a7_10.remit = .yes :=
  seen_iff check_4c1bc09cc0a7_10 e
example : tests check_4c1bc09cc0a7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十四条（节选）　居民委员会决定事项时，采取少数服从多数的原则，重大事项应提请居民会议讨论决定。
明示公共机构与工作事项核对
-/
def check_caba268d0afc_14 : Rule :=
  ⟨"居民委员会", "决定事项时，采取少数服从多数的原则，重大事项应提请居民会议讨论决定", .responsible⟩
theorem rule_caba268d0afc_14 (e : Evidence) :
    review check_caba268d0afc_14 e = finding check_caba268d0afc_14.role true ↔ e.sameCase = true ∧
    e.identity check_caba268d0afc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_caba268d0afc_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_caba268d0afc_14.office check_caba268d0afc_14.remit = .yes :=
  seen_iff check_caba268d0afc_14 e
example : tests check_caba268d0afc_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十二条（节选）　审计机关对国家建设项目总预算或者概算的执行情况、年度预算的执行情况和年度决算、项目竣工决算以及与国家建设项目直接有关的建设、设计、施工、监理、采购单位的财务收支，依法进行审计监督。
明示公共机构与工作事项核对
-/
def check_b8b5bce993c6_22 : Rule :=
  ⟨"审计机关", "对国家建设项目总预算或者概算的执行情况、年度预算的执行情况和年度决算、项目竣工决算以及与国家建设项目直接有关的建设、设计、施工、监理、采购单位的财务收支，依法进行审计监督", .responsible⟩
theorem rule_b8b5bce993c6_22 (e : Evidence) :
    review check_b8b5bce993c6_22 e = finding check_b8b5bce993c6_22.role true ↔ e.sameCase = true ∧
    e.identity check_b8b5bce993c6_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8b5bce993c6_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8b5bce993c6_22.office check_b8b5bce993c6_22.remit = .yes :=
  seen_iff check_b8b5bce993c6_22 e
example : tests check_b8b5bce993c6_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第五条（节选）　县级以上人民政府机关事务主管部门按照职责主管本级机关事务工作，指导下级有关机关事务工作。
明示公共机构与工作事项核对
-/
def check_cfbe950072cf_5 : Rule :=
  ⟨"县级以上人民政府机关事务主管部门", "按照职责主管本级机关事务工作，指导下级有关机关事务工作", .responsible⟩
theorem rule_cfbe950072cf_5 (e : Evidence) :
    review check_cfbe950072cf_5 e = finding check_cfbe950072cf_5.role true ↔ e.sameCase = true ∧
    e.identity check_cfbe950072cf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cfbe950072cf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cfbe950072cf_5.office check_cfbe950072cf_5.remit = .yes :=
  seen_iff check_cfbe950072cf_5 e
example : tests check_cfbe950072cf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第八条（节选）　县级残疾人联合会会同同级卫生行政部门共同确定残疾评定定点医院，根据国务院规定的残疾标准，做好残疾评定工作。
明示公共机构与工作事项核对
-/
def check_0c10d98d54c1_8 : Rule :=
  ⟨"县级残疾人联合会会同同级卫生行政部门", "共同确定残疾评定定点医院，根据国务院规定的残疾标准，做好残疾评定工作", .responsible⟩
theorem rule_0c10d98d54c1_8 (e : Evidence) :
    review check_0c10d98d54c1_8 e = finding check_0c10d98d54c1_8.role true ↔ e.sameCase = true ∧
    e.identity check_0c10d98d54c1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c10d98d54c1_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c10d98d54c1_8.office check_0c10d98d54c1_8.remit = .yes :=
  seen_iff check_0c10d98d54c1_8 e
example : tests check_0c10d98d54c1_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十条（节选）　县级以上人民政府对招用就业困难残疾人、签订一年以上期限劳动合同并缴纳社会保险费的各类企业（单位），按照规定在相应期限内给予基本养老保险、基本医疗保险和失业保险补贴。
明示公共机构与工作事项核对
-/
def check_0c10d98d54c1_30 : Rule :=
  ⟨"县级以上人民政府", "对招用就业困难残疾人、签订一年以上期限劳动合同并缴纳社会保险费的各类企业（单位），按照规定在相应期限内给予基本养老保险、基本医疗保险和失业保险补贴", .responsible⟩
theorem rule_0c10d98d54c1_30 (e : Evidence) :
    review check_0c10d98d54c1_30 e = finding check_0c10d98d54c1_30.role true ↔ e.sameCase = true ∧
    e.identity check_0c10d98d54c1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c10d98d54c1_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c10d98d54c1_30.office check_0c10d98d54c1_30.remit = .yes :=
  seen_iff check_0c10d98d54c1_30 e
example : tests check_0c10d98d54c1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十五条（节选）　县级以上人民政府工商行政管理部门依法对企业名称、商品名称以及广告的用语用字进行管理和监督。
明示公共机构与工作事项核对
-/
def check_eb04d6a5d824_25 : Rule :=
  ⟨"县级以上人民政府工商行政管理部门", "依法对企业名称、商品名称以及广告的用语用字进行管理和监督", .responsible⟩
theorem rule_eb04d6a5d824_25 (e : Evidence) :
    review check_eb04d6a5d824_25 e = finding check_eb04d6a5d824_25.role true ↔ e.sameCase = true ∧
    e.identity check_eb04d6a5d824_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb04d6a5d824_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb04d6a5d824_25.office check_eb04d6a5d824_25.remit = .yes :=
  seen_iff check_eb04d6a5d824_25 e
example : tests check_eb04d6a5d824_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十七条（节选）　各级人民政府及其电力行政主管部门负责本行政区域内电力设施突发事件的应急工作。
明示公共机构与工作事项核对
-/
def check_6609f2a8cf6b_37 : Rule :=
  ⟨"各级人民政府及其电力行政主管部门", "负责本行政区域内电力设施突发事件的应急工作", .responsible⟩
theorem rule_6609f2a8cf6b_37 (e : Evidence) :
    review check_6609f2a8cf6b_37 e = finding check_6609f2a8cf6b_37.role true ↔ e.sameCase = true ∧
    e.identity check_6609f2a8cf6b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6609f2a8cf6b_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6609f2a8cf6b_37.office check_6609f2a8cf6b_37.remit = .yes :=
  seen_iff check_6609f2a8cf6b_37 e
example : tests check_6609f2a8cf6b_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第四条（节选）　县级以上国土资源、公安、畜牧、林业、水等行政主管部门按照各自的职责，互相配合，共同做好油气勘探开发的环境保护监督管理工作。
明示公共机构与工作事项核对
-/
def check_e1b3c5ba3ab0_4 : Rule :=
  ⟨"县级以上国土资源、公安、畜牧、林业、水等行政主管部门", "按照各自的职责，互相配合，共同做好油气勘探开发的环境保护监督管理工作", .responsible⟩
theorem rule_e1b3c5ba3ab0_4 (e : Evidence) :
    review check_e1b3c5ba3ab0_4 e = finding check_e1b3c5ba3ab0_4.role true ↔ e.sameCase = true ∧
    e.identity check_e1b3c5ba3ab0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1b3c5ba3ab0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1b3c5ba3ab0_4.office check_e1b3c5ba3ab0_4.remit = .yes :=
  seen_iff check_e1b3c5ba3ab0_4 e
example : tests check_e1b3c5ba3ab0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第五十一条（节选）　县级以上社会治安综合治理委员会负责对社会治安综合治理目标责任制的落实情况进行监督和检查，并根据检查结果提出奖惩建议。
明示公共机构与工作事项核对
-/
def check_ee201675896d_51 : Rule :=
  ⟨"县级以上社会治安综合治理委员会", "负责对社会治安综合治理目标责任制的落实情况进行监督和检查，并根据检查结果提出奖惩建议", .responsible⟩
theorem rule_ee201675896d_51 (e : Evidence) :
    review check_ee201675896d_51 e = finding check_ee201675896d_51.role true ↔ e.sameCase = true ∧
    e.identity check_ee201675896d_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee201675896d_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee201675896d_51.office check_ee201675896d_51.remit = .yes :=
  seen_iff check_ee201675896d_51 e
example : tests check_ee201675896d_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第七条（节选）　各级社会治安综合治理部门负责社会矛盾纠纷多元化解组织协调、督导检查和评估工作，组织建立联动处理机制，将矛盾纠纷化解工作纳入综合治理目标和考核体系。
明示公共机构与工作事项核对
-/
def check_982cf178c284_7 : Rule :=
  ⟨"各级社会治安综合治理部门", "负责社会矛盾纠纷多元化解组织协调、督导检查和评估工作，组织建立联动处理机制，将矛盾纠纷化解工作纳入综合治理目标和考核体系", .responsible⟩
theorem rule_982cf178c284_7 (e : Evidence) :
    review check_982cf178c284_7 e = finding check_982cf178c284_7.role true ↔ e.sameCase = true ∧
    e.identity check_982cf178c284_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_982cf178c284_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_982cf178c284_7.office check_982cf178c284_7.remit = .yes :=
  seen_iff check_982cf178c284_7 e
example : tests check_982cf178c284_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十条（节选）　邮政管理机构会同公安机关交通管理等部门建立协作机制，加强对带有邮政专用标志车辆的监督管理工作，依法查处冒用邮政专用标志等违法行为。
明示公共机构与工作事项核对
-/
def check_1189bf0ba1b8_30 : Rule :=
  ⟨"邮政管理机构", "会同公安机关交通管理等部门建立协作机制，加强对带有邮政专用标志车辆的监督管理工作，依法查处冒用邮政专用标志等违法行为", .responsible⟩
theorem rule_1189bf0ba1b8_30 (e : Evidence) :
    review check_1189bf0ba1b8_30 e = finding check_1189bf0ba1b8_30.role true ↔ e.sameCase = true ∧
    e.identity check_1189bf0ba1b8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1189bf0ba1b8_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1189bf0ba1b8_30.office check_1189bf0ba1b8_30.remit = .yes :=
  seen_iff check_1189bf0ba1b8_30 e
example : tests check_1189bf0ba1b8_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
