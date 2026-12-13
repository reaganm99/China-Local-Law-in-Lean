import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第九条（节选）　现有各类学校应当参照新建学校的标准，将体育场所建设列入学校发展规划。
机构身份与应办事项记录
-/
def check_c19d20ccd193_9 : Rule :=
  ⟨"现有各类学校", "参照新建学校的标准，将体育场所建设列入学校发展规划", .duty⟩
theorem rule_c19d20ccd193_9 (e : Evidence) :
    review check_c19d20ccd193_9 e = finding check_c19d20ccd193_9.role true ↔ e.sameCase = true ∧
    e.identity check_c19d20ccd193_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c19d20ccd193_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c19d20ccd193_9.office check_c19d20ccd193_9.remit = .yes :=
  seen_iff check_c19d20ccd193_9 e
example : tests check_c19d20ccd193_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十六条（节选）　城市、县人民政府应当根据当地经济社会发展水平，按照保护规划，逐步改善历史文化建筑所处区域的基础设施、公共服务设施和居住环境。
机构身份与应办事项记录
-/
def check_6a7768162515_26 : Rule :=
  ⟨"城市、县人民政府", "根据当地经济社会发展水平，按照保护规划，逐步改善历史文化建筑所处区域的基础设施、公共服务设施和居住环境", .duty⟩
theorem rule_6a7768162515_26 (e : Evidence) :
    review check_6a7768162515_26 e = finding check_6a7768162515_26.role true ↔ e.sameCase = true ∧
    e.identity check_6a7768162515_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6a7768162515_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6a7768162515_26.office check_6a7768162515_26.remit = .yes :=
  seen_iff check_6a7768162515_26 e
example : tests check_6a7768162515_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第四条（节选）　省人民政府乡镇企业行政管理部门负责组织实施本条例。
机构身份与职责记录
-/
def check_be3312706a53_4 : Rule :=
  ⟨"省人民政府乡镇企业行政管理部门", "组织实施本条例", .responsible⟩
theorem rule_be3312706a53_4 (e : Evidence) :
    review check_be3312706a53_4 e = finding check_be3312706a53_4.role true ↔ e.sameCase = true ∧
    e.identity check_be3312706a53_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be3312706a53_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be3312706a53_4.office check_be3312706a53_4.remit = .yes :=
  seen_iff check_be3312706a53_4 e
example : tests check_be3312706a53_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第九条（节选）　各级地方国家机关应当依法保护乡镇企业的合法权益。
机构身份与应办事项记录
-/
def check_be3312706a53_9 : Rule :=
  ⟨"各级地方国家机关", "依法保护乡镇企业的合法权益", .duty⟩
theorem rule_be3312706a53_9 (e : Evidence) :
    review check_be3312706a53_9 e = finding check_be3312706a53_9.role true ↔ e.sameCase = true ∧
    e.identity check_be3312706a53_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be3312706a53_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be3312706a53_9.office check_be3312706a53_9.remit = .yes :=
  seen_iff check_be3312706a53_9 e
example : tests check_be3312706a53_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十三条（节选）　县级以上人民政府乡镇企业行政管理部门负责指导乡镇企业的资产重组、市场融资、招商引资、科技创新、结构调整、产权制度改革、教育培训、企业减负等工作。
机构身份与职责记录
-/
def check_be3312706a53_23 : Rule :=
  ⟨"县级以上人民政府乡镇企业行政管理部门", "指导乡镇企业的资产重组、市场融资、招商引资、科技创新、结构调整、产权制度改革、教育培训、企业减负等工作", .responsible⟩
theorem rule_be3312706a53_23 (e : Evidence) :
    review check_be3312706a53_23 e = finding check_be3312706a53_23.role true ↔ e.sameCase = true ∧
    e.identity check_be3312706a53_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be3312706a53_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be3312706a53_23.office check_be3312706a53_23.remit = .yes :=
  seen_iff check_be3312706a53_23 e
example : tests check_be3312706a53_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十二条（节选）　省人民政府应当依照保护区域的规定，设置保护标志、界桩或者说明。
机构身份与应办事项记录
-/
def check_65200513a5f1_12 : Rule :=
  ⟨"省人民政府", "依照保护区域的规定，设置保护标志、界桩或者说明", .duty⟩
theorem rule_65200513a5f1_12 (e : Evidence) :
    review check_65200513a5f1_12 e = finding check_65200513a5f1_12.role true ↔ e.sameCase = true ∧
    e.identity check_65200513a5f1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65200513a5f1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65200513a5f1_12.office check_65200513a5f1_12.remit = .yes :=
  seen_iff check_65200513a5f1_12 e
example : tests check_65200513a5f1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第五条（节选）　省劳动保障行政部门主管全省失业保险工作。
机构身份与职责记录
-/
def check_fe251720b6fc_5 : Rule :=
  ⟨"省劳动保障行政部门", "全省失业保险工作", .responsible⟩
theorem rule_fe251720b6fc_5 (e : Evidence) :
    review check_fe251720b6fc_5 e = finding check_fe251720b6fc_5.role true ↔ e.sameCase = true ∧
    e.identity check_fe251720b6fc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe251720b6fc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe251720b6fc_5.office check_fe251720b6fc_5.remit = .yes :=
  seen_iff check_fe251720b6fc_5 e
example : tests check_fe251720b6fc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十条（节选）　市（行署）、县（市）财政部门应当按季度将地方税务机关征缴的失业保险基金总额的10%%上缴省财政部门在国有银行开设的失业保险基金财政专户，作为全省失业保险调剂金，用于全省调剂使用。
机构身份与应办事项记录
-/
def check_fe251720b6fc_20 : Rule :=
  ⟨"市（行署）、县（市）财政部门", "按季度将地方税务机关征缴的失业保险基金总额的10%%上缴省财政部门在国有银行开设的失业保险基金财政专户，作为全省失业保险调剂金，用于全省调剂使用", .duty⟩
theorem rule_fe251720b6fc_20 (e : Evidence) :
    review check_fe251720b6fc_20 e = finding check_fe251720b6fc_20.role true ↔ e.sameCase = true ∧
    e.identity check_fe251720b6fc_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe251720b6fc_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe251720b6fc_20.office check_fe251720b6fc_20.remit = .yes :=
  seen_iff check_fe251720b6fc_20 e
example : tests check_fe251720b6fc_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十四条（节选）　劳动保障行政部门、地方税务机关和社会保险经办机构应当公开失业保险办事制度，认真履行规定的职责，接受社会监督。
机构身份与应办事项记录
-/
def check_fe251720b6fc_34 : Rule :=
  ⟨"劳动保障行政部门、地方税务机关和社会保险经办机构", "公开失业保险办事制度，认真履行规定的职责，接受社会监督", .duty⟩
theorem rule_fe251720b6fc_34 (e : Evidence) :
    review check_fe251720b6fc_34 e = finding check_fe251720b6fc_34.role true ↔ e.sameCase = true ∧
    e.identity check_fe251720b6fc_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe251720b6fc_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe251720b6fc_34.office check_fe251720b6fc_34.remit = .yes :=
  seen_iff check_fe251720b6fc_34 e
example : tests check_fe251720b6fc_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十二条（节选）　省奶业协会负责提供全省统一的生牛奶购销合同样式文本。
机构身份与职责记录
-/
def check_0256bb63654b_22 : Rule :=
  ⟨"省奶业协会", "提供全省统一的生牛奶购销合同样式文本", .responsible⟩
theorem rule_0256bb63654b_22 (e : Evidence) :
    review check_0256bb63654b_22 e = finding check_0256bb63654b_22.role true ↔ e.sameCase = true ∧
    e.identity check_0256bb63654b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0256bb63654b_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0256bb63654b_22.office check_0256bb63654b_22.remit = .yes :=
  seen_iff check_0256bb63654b_22 e
example : tests check_0256bb63654b_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十五条（节选）　省奶业协会可以根据本省不同地区的生牛奶销售和收购的实际，按照维护购销双方共同利益的原则，不定期发布不同地区的生牛奶购销参考价格。
机构身份与可选事项记录
-/
def check_0256bb63654b_35 : Rule :=
  ⟨"省奶业协会", "根据本省不同地区的生牛奶销售和收购的实际，按照维护购销双方共同利益的原则，不定期发布不同地区的生牛奶购销参考价格", .permission⟩
theorem rule_0256bb63654b_35 (e : Evidence) :
    review check_0256bb63654b_35 e = finding check_0256bb63654b_35.role true ↔ e.sameCase = true ∧
    e.identity check_0256bb63654b_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0256bb63654b_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0256bb63654b_35.office check_0256bb63654b_35.remit = .yes :=
  seen_iff check_0256bb63654b_35 e
example : tests check_0256bb63654b_35 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十一条（节选）　奶业协会应当发挥协调作用，为会员提供生产、购销、信息、技术、培训等服务，维护企业、奶户、场和其他会员的合法权益，加强行业自律。
机构身份与应办事项记录
-/
def check_0256bb63654b_41 : Rule :=
  ⟨"奶业协会", "发挥协调作用，为会员提供生产、购销、信息、技术、培训等服务，维护企业、奶户、场和其他会员的合法权益，加强行业自律", .duty⟩
theorem rule_0256bb63654b_41 (e : Evidence) :
    review check_0256bb63654b_41 e = finding check_0256bb63654b_41.role true ↔ e.sameCase = true ∧
    e.identity check_0256bb63654b_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0256bb63654b_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0256bb63654b_41.office check_0256bb63654b_41.remit = .yes :=
  seen_iff check_0256bb63654b_41 e
example : tests check_0256bb63654b_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第三条（节选）　台湾同胞投资者及其兴办的企业应当遵守国家法律、法规和本省的有关法规。
机构身份与应办事项记录
-/
def check_8c060a090c18_3 : Rule :=
  ⟨"台湾同胞投资者及其兴办的企业", "遵守国家法律、法规和本省的有关法规", .duty⟩
theorem rule_8c060a090c18_3 (e : Evidence) :
    review check_8c060a090c18_3 e = finding check_8c060a090c18_3.role true ↔ e.sameCase = true ∧
    e.identity check_8c060a090c18_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c060a090c18_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c060a090c18_3.office check_8c060a090c18_3.remit = .yes :=
  seen_iff check_8c060a090c18_3 e
example : tests check_8c060a090c18_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十三条（节选）　台湾同胞投资企业可以享受国家和本省规定的对外商投资企业税收、土地使用等方面的各项优惠待遇。
机构身份与可选事项记录
-/
def check_8c060a090c18_13 : Rule :=
  ⟨"台湾同胞投资企业", "享受国家和本省规定的对外商投资企业税收、土地使用等方面的各项优惠待遇", .permission⟩
theorem rule_8c060a090c18_13 (e : Evidence) :
    review check_8c060a090c18_13 e = finding check_8c060a090c18_13.role true ↔ e.sameCase = true ∧
    e.identity check_8c060a090c18_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c060a090c18_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c060a090c18_13.office check_8c060a090c18_13.remit = .yes :=
  seen_iff check_8c060a090c18_13 e
example : tests check_8c060a090c18_13 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十条（节选）　台湾同胞投资者和台湾同胞投资企业有权对违反有关法律、法规、规章的行为进行抵制、检举和控告。
机构身份与权利行使记录
-/
def check_8c060a090c18_20 : Rule :=
  ⟨"台湾同胞投资者和台湾同胞投资企业", "对违反有关法律、法规、规章的行为进行抵制、检举和控告", .entitlement⟩
theorem rule_8c060a090c18_20 (e : Evidence) :
    review check_8c060a090c18_20 e = finding check_8c060a090c18_20.role true ↔ e.sameCase = true ∧
    e.identity check_8c060a090c18_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c060a090c18_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c060a090c18_20.office check_8c060a090c18_20.remit = .yes :=
  seen_iff check_8c060a090c18_20 e
example : tests check_8c060a090c18_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第五条（节选）　工会、共产主义青年团、残疾人联合会应当在各自的工作范围内做好维护妇女权益的工作。
机构身份与应办事项记录
-/
def check_2e9ac0e0265f_5 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会", "在各自的工作范围内做好维护妇女权益的工作", .duty⟩
theorem rule_2e9ac0e0265f_5 (e : Evidence) :
    review check_2e9ac0e0265f_5 e = finding check_2e9ac0e0265f_5.role true ↔ e.sameCase = true ∧
    e.identity check_2e9ac0e0265f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e9ac0e0265f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e9ac0e0265f_5.office check_2e9ac0e0265f_5.remit = .yes :=
  seen_iff check_2e9ac0e0265f_5 e
example : tests check_2e9ac0e0265f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三条（节选）　各级人民政府及其有关部门、学校和其他教育机构应当依法保障和维护教师的权利。
机构身份与应办事项记录
-/
def check_34ed1c097421_3 : Rule :=
  ⟨"各级人民政府及其有关部门、学校和其他教育机构", "依法保障和维护教师的权利", .duty⟩
theorem rule_34ed1c097421_3 (e : Evidence) :
    review check_34ed1c097421_3 e = finding check_34ed1c097421_3.role true ↔ e.sameCase = true ∧
    e.identity check_34ed1c097421_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34ed1c097421_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34ed1c097421_3.office check_34ed1c097421_3.remit = .yes :=
  seen_iff check_34ed1c097421_3 e
example : tests check_34ed1c097421_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第四条（节选）　县级以上教育行政部门主管教师工作。
机构身份与职责记录
-/
def check_34ed1c097421_4 : Rule :=
  ⟨"县级以上教育行政部门", "教师工作", .responsible⟩
theorem rule_34ed1c097421_4 (e : Evidence) :
    review check_34ed1c097421_4 e = finding check_34ed1c097421_4.role true ↔ e.sameCase = true ∧
    e.identity check_34ed1c097421_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34ed1c097421_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34ed1c097421_4.office check_34ed1c097421_4.remit = .yes :=
  seen_iff check_34ed1c097421_4 e
example : tests check_34ed1c097421_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十三条（节选）　学校和其他教育机构不得聘任未取得教师资格的人员任教。
机构身份与禁止事项记录
-/
def check_34ed1c097421_13 : Rule :=
  ⟨"学校和其他教育机构", "聘任未取得教师资格的人员任教", .prohibition⟩
theorem rule_34ed1c097421_13 (e : Evidence) :
    review check_34ed1c097421_13 e = finding check_34ed1c097421_13.role true ↔ e.sameCase = true ∧
    e.identity check_34ed1c097421_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34ed1c097421_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34ed1c097421_13.office check_34ed1c097421_13.remit = .yes :=
  seen_iff check_34ed1c097421_13 e
example : tests check_34ed1c097421_13 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十三条（节选）　县级以上人民政府应当把教师工资全额列入财政预算，按月足额发放。
机构身份与应办事项记录
-/
def check_34ed1c097421_23 : Rule :=
  ⟨"县级以上人民政府", "把教师工资全额列入财政预算，按月足额发放", .duty⟩
theorem rule_34ed1c097421_23 (e : Evidence) :
    review check_34ed1c097421_23 e = finding check_34ed1c097421_23.role true ↔ e.sameCase = true ∧
    e.identity check_34ed1c097421_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34ed1c097421_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34ed1c097421_23.office check_34ed1c097421_23.remit = .yes :=
  seen_iff check_34ed1c097421_23 e
example : tests check_34ed1c097421_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十七条（节选）　各级各类学校和其他教育机构应当至少每三年组织教师进行一次身体检查，所需经费由各级人民政府或者办学部门予以保障。
机构身份与应办事项记录
-/
def check_34ed1c097421_27 : Rule :=
  ⟨"各级各类学校和其他教育机构", "至少每三年组织教师进行一次身体检查，所需经费由各级人民政府或者办学部门予以保障", .duty⟩
theorem rule_34ed1c097421_27 (e : Evidence) :
    review check_34ed1c097421_27 e = finding check_34ed1c097421_27.role true ↔ e.sameCase = true ∧
    e.identity check_34ed1c097421_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34ed1c097421_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34ed1c097421_27.office check_34ed1c097421_27.remit = .yes :=
  seen_iff check_34ed1c097421_27 e
example : tests check_34ed1c097421_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十五条（节选）　审计机关有权对与财政收支有关的特定事项进行专项审计调查，并向本级人民政府和上一级审计机关报告审计调查结果。
机构身份与权利行使记录
-/
def check_b8b5bce993c6_25 : Rule :=
  ⟨"审计机关", "对与财政收支有关的特定事项进行专项审计调查，并向本级人民政府和上一级审计机关报告审计调查结果", .entitlement⟩
theorem rule_b8b5bce993c6_25 (e : Evidence) :
    review check_b8b5bce993c6_25 e = finding check_b8b5bce993c6_25.role true ↔ e.sameCase = true ∧
    e.identity check_b8b5bce993c6_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8b5bce993c6_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8b5bce993c6_25.office check_b8b5bce993c6_25.remit = .yes :=
  seen_iff check_b8b5bce993c6_25 e
example : tests check_b8b5bce993c6_25 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十二条（节选）　有关部门、单位应当将处理结果书面报告审计机关。
机构身份与应办事项记录
-/
def check_b8b5bce993c6_52 : Rule :=
  ⟨"有关部门、单位", "将处理结果书面报告审计机关", .duty⟩
theorem rule_b8b5bce993c6_52 (e : Evidence) :
    review check_b8b5bce993c6_52 e = finding check_b8b5bce993c6_52.role true ↔ e.sameCase = true ∧
    e.identity check_b8b5bce993c6_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8b5bce993c6_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8b5bce993c6_52.office check_b8b5bce993c6_52.remit = .yes :=
  seen_iff check_b8b5bce993c6_52 e
example : tests check_b8b5bce993c6_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十五条（节选）　各级工商行政管理部门负责对技术合同的监督、检查。
机构身份与职责记录
-/
def check_67b1e7f64844_15 : Rule :=
  ⟨"各级工商行政管理部门", "对技术合同的监督、检查", .responsible⟩
theorem rule_67b1e7f64844_15 (e : Evidence) :
    review check_67b1e7f64844_15 e = finding check_67b1e7f64844_15.role true ↔ e.sameCase = true ∧
    e.identity check_67b1e7f64844_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67b1e7f64844_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67b1e7f64844_15.office check_67b1e7f64844_15.remit = .yes :=
  seen_iff check_67b1e7f64844_15 e
example : tests check_67b1e7f64844_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第九条（节选）　县级以上卫生和计划生育行政部门应当定期对婚前保健工作进行监督检查。
机构身份与应办事项记录
-/
def check_2faecfb8e650_9 : Rule :=
  ⟨"县级以上卫生和计划生育行政部门", "定期对婚前保健工作进行监督检查", .duty⟩
theorem rule_2faecfb8e650_9 (e : Evidence) :
    review check_2faecfb8e650_9 e = finding check_2faecfb8e650_9.role true ↔ e.sameCase = true ∧
    e.identity check_2faecfb8e650_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2faecfb8e650_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2faecfb8e650_9.office check_2faecfb8e650_9.remit = .yes :=
  seen_iff check_2faecfb8e650_9 e
example : tests check_2faecfb8e650_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责管理本行政区域内的民族教育工作，并组织实施本条例。
机构身份与职责记录
-/
def check_a82d1d841bfd_5 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "管理本行政区域内的民族教育工作，并组织实施本条例", .responsible⟩
theorem rule_a82d1d841bfd_5 (e : Evidence) :
    review check_a82d1d841bfd_5 e = finding check_a82d1d841bfd_5.role true ↔ e.sameCase = true ∧
    e.identity check_a82d1d841bfd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a82d1d841bfd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a82d1d841bfd_5.office check_a82d1d841bfd_5.remit = .yes :=
  seen_iff check_a82d1d841bfd_5 e
example : tests check_a82d1d841bfd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十四条（节选）　有关行政部门和消费者协会可以聘请消费者权益保护志愿者，宣传保护消费者合法权益的法律、法规，对经营者提供的商品和服务进行监督，举报侵害消费者合法权益的行为。
机构身份与可选事项记录
-/
def check_5f56872ff003_54 : Rule :=
  ⟨"有关行政部门和消费者协会", "聘请消费者权益保护志愿者，宣传保护消费者合法权益的法律、法规，对经营者提供的商品和服务进行监督，举报侵害消费者合法权益的行为", .permission⟩
theorem rule_5f56872ff003_54 (e : Evidence) :
    review check_5f56872ff003_54 e = finding check_5f56872ff003_54.role true ↔ e.sameCase = true ∧
    e.identity check_5f56872ff003_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f56872ff003_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f56872ff003_54.office check_5f56872ff003_54.remit = .yes :=
  seen_iff check_5f56872ff003_54 e
example : tests check_5f56872ff003_54 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第四条（节选）　省价格主管部门负责全省涉案物价格鉴证的监督管理工作，负责组织实施本条例。
机构身份与职责记录
-/
def check_70c73e77f330_4 : Rule :=
  ⟨"省价格主管部门", "全省涉案物价格鉴证的监督管理工作，负责组织实施本条例", .responsible⟩
theorem rule_70c73e77f330_4 (e : Evidence) :
    review check_70c73e77f330_4 e = finding check_70c73e77f330_4.role true ↔ e.sameCase = true ∧
    e.identity check_70c73e77f330_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70c73e77f330_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70c73e77f330_4.office check_70c73e77f330_4.remit = .yes :=
  seen_iff check_70c73e77f330_4 e
example : tests check_70c73e77f330_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四条（节选）　县级以上卫生和计划生育行政部门负责本行政区域内的献血监督管理工作，并组织实施本条例。
机构身份与职责记录
-/
def check_0bad8bc0616e_4 : Rule :=
  ⟨"县级以上卫生和计划生育行政部门", "本行政区域内的献血监督管理工作，并组织实施本条例", .responsible⟩
theorem rule_0bad8bc0616e_4 (e : Evidence) :
    review check_0bad8bc0616e_4 e = finding check_0bad8bc0616e_4.role true ↔ e.sameCase = true ∧
    e.identity check_0bad8bc0616e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bad8bc0616e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bad8bc0616e_4.office check_0bad8bc0616e_4.remit = .yes :=
  seen_iff check_0bad8bc0616e_4 e
example : tests check_0bad8bc0616e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第六条（节选）　省卫生和计划生育行政部门负责本省采供血机构的设置规划，按照国家有关规定审批采供血机构，并发放《采供血执业许可证》。
机构身份与职责记录
-/
def check_0bad8bc0616e_6 : Rule :=
  ⟨"省卫生和计划生育行政部门", "本省采供血机构的设置规划，按照国家有关规定审批采供血机构，并发放《采供血执业许可证》", .responsible⟩
theorem rule_0bad8bc0616e_6 (e : Evidence) :
    review check_0bad8bc0616e_6 e = finding check_0bad8bc0616e_6.role true ↔ e.sameCase = true ∧
    e.identity check_0bad8bc0616e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bad8bc0616e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bad8bc0616e_6.office check_0bad8bc0616e_6.remit = .yes :=
  seen_iff check_0bad8bc0616e_6 e
example : tests check_0bad8bc0616e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十二条（节选）　各级财政、物价、教育、劳动和社会保障、文化等行政部门应当按照各自职责，协同做好献血工作。
机构身份与应办事项记录
-/
def check_0bad8bc0616e_12 : Rule :=
  ⟨"各级财政、物价、教育、劳动和社会保障、文化等行政部门", "按照各自职责，协同做好献血工作", .duty⟩
theorem rule_0bad8bc0616e_12 (e : Evidence) :
    review check_0bad8bc0616e_12 e = finding check_0bad8bc0616e_12.role true ↔ e.sameCase = true ∧
    e.identity check_0bad8bc0616e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bad8bc0616e_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bad8bc0616e_12.office check_0bad8bc0616e_12.remit = .yes :=
  seen_iff check_0bad8bc0616e_12 e
example : tests check_0bad8bc0616e_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第五条（节选）　县级以上电力行政主管部门负责本行政区域内电力设施建设与保护的监督管理，确定专门机构负责具体执法工作，并从相关单位选拔人员，协助进行电力设施建设与保护行政执法的相关工作。
机构身份与职责记录
-/
def check_6609f2a8cf6b_5 : Rule :=
  ⟨"县级以上电力行政主管部门", "本行政区域内电力设施建设与保护的监督管理，确定专门机构负责具体执法工作，并从相关单位选拔人员，协助进行电力设施建设与保护行政执法的相关工作", .responsible⟩
theorem rule_6609f2a8cf6b_5 (e : Evidence) :
    review check_6609f2a8cf6b_5 e = finding check_6609f2a8cf6b_5.role true ↔ e.sameCase = true ∧
    e.identity check_6609f2a8cf6b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6609f2a8cf6b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6609f2a8cf6b_5.office check_6609f2a8cf6b_5.remit = .yes :=
  seen_iff check_6609f2a8cf6b_5 e
example : tests check_6609f2a8cf6b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十四条（节选）　省人民政府地质矿产主管部门负责全省矿产储量报告和矿床工业指标的审批工作。
机构身份与职责记录
-/
def check_0ec45ceee83f_34 : Rule :=
  ⟨"省人民政府地质矿产主管部门", "全省矿产储量报告和矿床工业指标的审批工作", .responsible⟩
theorem rule_0ec45ceee83f_34 (e : Evidence) :
    review check_0ec45ceee83f_34 e = finding check_0ec45ceee83f_34.role true ↔ e.sameCase = true ∧
    e.identity check_0ec45ceee83f_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0ec45ceee83f_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0ec45ceee83f_34.office check_0ec45ceee83f_34.remit = .yes :=
  seen_iff check_0ec45ceee83f_34 e
example : tests check_0ec45ceee83f_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十二条（节选）　企业事业单位和乡镇人民政府、街道办事处应当为科协开展工作提供必要的条件，并保持人员队伍的相对稳定。
机构身份与应办事项记录
-/
def check_c65493e8105c_12 : Rule :=
  ⟨"企业事业单位和乡镇人民政府、街道办事处", "为科协开展工作提供必要的条件，并保持人员队伍的相对稳定", .duty⟩
theorem rule_c65493e8105c_12 (e : Evidence) :
    review check_c65493e8105c_12 e = finding check_c65493e8105c_12.role true ↔ e.sameCase = true ∧
    e.identity check_c65493e8105c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c65493e8105c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c65493e8105c_12.office check_c65493e8105c_12.remit = .yes :=
  seen_iff check_c65493e8105c_12 e
example : tests check_c65493e8105c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第五条（节选）　省人民政府农业农村行政主管部门负责全省绿色食品监督管理工作，并组织实施本条例。
机构身份与职责记录
-/
def check_b37d833d52df_5 : Rule :=
  ⟨"省人民政府农业农村行政主管部门", "全省绿色食品监督管理工作，并组织实施本条例", .responsible⟩
theorem rule_b37d833d52df_5 (e : Evidence) :
    review check_b37d833d52df_5 e = finding check_b37d833d52df_5.role true ↔ e.sameCase = true ∧
    e.identity check_b37d833d52df_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b37d833d52df_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b37d833d52df_5.office check_b37d833d52df_5.remit = .yes :=
  seen_iff check_b37d833d52df_5 e
example : tests check_b37d833d52df_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第六条（节选）　教育行政部门负责本行政区域内职业教育工作的统筹规划、综合协调、宏观管理，对有关职业教育法律、法规的执行情况进行督促检查。
机构身份与职责记录
-/
def check_98b9df1fa250_6 : Rule :=
  ⟨"教育行政部门", "本行政区域内职业教育工作的统筹规划、综合协调、宏观管理，对有关职业教育法律、法规的执行情况进行督促检查", .responsible⟩
theorem rule_98b9df1fa250_6 (e : Evidence) :
    review check_98b9df1fa250_6 e = finding check_98b9df1fa250_6.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_6.office check_98b9df1fa250_6.remit = .yes :=
  seen_iff check_98b9df1fa250_6 e
example : tests check_98b9df1fa250_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第九条（节选）　各级人民政府和有关行政部门应当鼓励企业、事业单位、社会团体等组织及公民个人举办职业学校和职业培训机构，并给予指导和扶持。
机构身份与应办事项记录
-/
def check_98b9df1fa250_9 : Rule :=
  ⟨"各级人民政府和有关行政部门", "鼓励企业、事业单位、社会团体等组织及公民个人举办职业学校和职业培训机构，并给予指导和扶持", .duty⟩
theorem rule_98b9df1fa250_9 (e : Evidence) :
    review check_98b9df1fa250_9 e = finding check_98b9df1fa250_9.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_9.office check_98b9df1fa250_9.remit = .yes :=
  seen_iff check_98b9df1fa250_9 e
example : tests check_98b9df1fa250_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十四条（节选）　高等职业学校可以采取多种方式招生，逐步扩大招收中等职业学校毕业生的比例。
机构身份与可选事项记录
-/
def check_98b9df1fa250_14 : Rule :=
  ⟨"高等职业学校", "采取多种方式招生，逐步扩大招收中等职业学校毕业生的比例", .permission⟩
theorem rule_98b9df1fa250_14 (e : Evidence) :
    review check_98b9df1fa250_14 e = finding check_98b9df1fa250_14.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_14.office check_98b9df1fa250_14.remit = .yes :=
  seen_iff check_98b9df1fa250_14 e
example : tests check_98b9df1fa250_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十三条（节选）　各级人民政府和行业组织可以通过协商选择一批专业对口的企业、事业单位，作为城市职业教育实习基地。
机构身份与可选事项记录
-/
def check_98b9df1fa250_23 : Rule :=
  ⟨"各级人民政府和行业组织", "通过协商选择一批专业对口的企业、事业单位，作为城市职业教育实习基地", .permission⟩
theorem rule_98b9df1fa250_23 (e : Evidence) :
    review check_98b9df1fa250_23 e = finding check_98b9df1fa250_23.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_23.office check_98b9df1fa250_23.remit = .yes :=
  seen_iff check_98b9df1fa250_23 e
example : tests check_98b9df1fa250_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十五条（节选）　教育、人事等有关行政部门应当多渠道解决职业教育师资，特别是技能型教师的来源问题，建立专业教师培训基地，实行教师全员轮训和教师资格证书制度。
机构身份与应办事项记录
-/
def check_98b9df1fa250_25 : Rule :=
  ⟨"教育、人事等有关行政部门", "多渠道解决职业教育师资，特别是技能型教师的来源问题，建立专业教师培训基地，实行教师全员轮训和教师资格证书制度", .duty⟩
theorem rule_98b9df1fa250_25 (e : Evidence) :
    review check_98b9df1fa250_25 e = finding check_98b9df1fa250_25.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_25.office check_98b9df1fa250_25.remit = .yes :=
  seen_iff check_98b9df1fa250_25 e
example : tests check_98b9df1fa250_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第三十八条（节选）　各级人民政府可以采取政府贴息贷款等措施，扶持职业学校及其校办企业和实习基地的建设。
机构身份与可选事项记录
-/
def check_98b9df1fa250_38 : Rule :=
  ⟨"各级人民政府", "采取政府贴息贷款等措施，扶持职业学校及其校办企业和实习基地的建设", .permission⟩
theorem rule_98b9df1fa250_38 (e : Evidence) :
    review check_98b9df1fa250_38 e = finding check_98b9df1fa250_38.role true ↔ e.sameCase = true ∧
    e.identity check_98b9df1fa250_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b9df1fa250_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b9df1fa250_38.office check_98b9df1fa250_38.remit = .yes :=
  seen_iff check_98b9df1fa250_38 e
example : tests check_98b9df1fa250_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十条（节选）　合作区内的企业、事业单位应当按照规定向有关部门报送会计报表、统计资料，接受财政、统计、税务和审计部门的监督。
机构身份与应办事项记录
-/
def check_dbb87c3a9025_20 : Rule :=
  ⟨"合作区内的企业、事业单位", "按照规定向有关部门报送会计报表、统计资料，接受财政、统计、税务和审计部门的监督", .duty⟩
theorem rule_dbb87c3a9025_20 (e : Evidence) :
    review check_dbb87c3a9025_20 e = finding check_dbb87c3a9025_20.role true ↔ e.sameCase = true ∧
    e.identity check_dbb87c3a9025_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbb87c3a9025_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbb87c3a9025_20.office check_dbb87c3a9025_20.remit = .yes :=
  seen_iff check_dbb87c3a9025_20 e
example : tests check_dbb87c3a9025_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十二条（节选）　合作区内的企业可以根据生产经营需要，自行确定机构设置、编制定员，通过职业介绍机构招聘、录用所需人员，依法订立劳动合同，办理社会保险等相应手续，报市劳动行政部门备案。
机构身份与可选事项记录
-/
def check_dbb87c3a9025_22 : Rule :=
  ⟨"合作区内的企业", "根据生产经营需要，自行确定机构设置、编制定员，通过职业介绍机构招聘、录用所需人员，依法订立劳动合同，办理社会保险等相应手续，报市劳动行政部门备案", .permission⟩
theorem rule_dbb87c3a9025_22 (e : Evidence) :
    review check_dbb87c3a9025_22 e = finding check_dbb87c3a9025_22.role true ↔ e.sameCase = true ∧
    e.identity check_dbb87c3a9025_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbb87c3a9025_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbb87c3a9025_22.office check_dbb87c3a9025_22.remit = .yes :=
  seen_iff check_dbb87c3a9025_22 e
example : tests check_dbb87c3a9025_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十三条（节选）　合作区内的企业可以依法确定企业的年度工资计划、职工的工资标准、工资形式和奖惩制度，按照有关规定缴纳社会保险金，提取福利费。
机构身份与可选事项记录
-/
def check_dbb87c3a9025_23 : Rule :=
  ⟨"合作区内的企业", "依法确定企业的年度工资计划、职工的工资标准、工资形式和奖惩制度，按照有关规定缴纳社会保险金，提取福利费", .permission⟩
theorem rule_dbb87c3a9025_23 (e : Evidence) :
    review check_dbb87c3a9025_23 e = finding check_dbb87c3a9025_23.role true ↔ e.sameCase = true ∧
    e.identity check_dbb87c3a9025_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbb87c3a9025_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbb87c3a9025_23.office check_dbb87c3a9025_23.remit = .yes :=
  seen_iff check_dbb87c3a9025_23 e
example : tests check_dbb87c3a9025_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第五条（节选）　县级以上卫生行政部门主管本行政区域内的遗体和眼角膜捐献工作。
机构身份与职责记录
-/
def check_2890d68474e8_5 : Rule :=
  ⟨"县级以上卫生行政部门", "本行政区域内的遗体和眼角膜捐献工作", .responsible⟩
theorem rule_2890d68474e8_5 (e : Evidence) :
    review check_2890d68474e8_5 e = finding check_2890d68474e8_5.role true ↔ e.sameCase = true ∧
    e.identity check_2890d68474e8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2890d68474e8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2890d68474e8_5.office check_2890d68474e8_5.remit = .yes :=
  seen_iff check_2890d68474e8_5 e
example : tests check_2890d68474e8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十一条（节选）　收费站等有关单位应当对运送捐献遗体和眼角膜的车辆给予优先通行。
机构身份与应办事项记录
-/
def check_2890d68474e8_21 : Rule :=
  ⟨"收费站等有关单位", "对运送捐献遗体和眼角膜的车辆给予优先通行", .duty⟩
theorem rule_2890d68474e8_21 (e : Evidence) :
    review check_2890d68474e8_21 e = finding check_2890d68474e8_21.role true ↔ e.sameCase = true ∧
    e.identity check_2890d68474e8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2890d68474e8_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2890d68474e8_21.office check_2890d68474e8_21.remit = .yes :=
  seen_iff check_2890d68474e8_21 e
example : tests check_2890d68474e8_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处和村民委员会、居民委员会应当指定人员，在地震工作管理部门的指导下做好防震减灾工作。
机构身份与应办事项记录
-/
def check_8120980145dc_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和村民委员会、居民委员会", "指定人员，在地震工作管理部门的指导下做好防震减灾工作", .duty⟩
theorem rule_8120980145dc_4 (e : Evidence) :
    review check_8120980145dc_4 e = finding check_8120980145dc_4.role true ↔ e.sameCase = true ∧
    e.identity check_8120980145dc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8120980145dc_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8120980145dc_4.office check_8120980145dc_4.remit = .yes :=
  seen_iff check_8120980145dc_4 e
example : tests check_8120980145dc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
