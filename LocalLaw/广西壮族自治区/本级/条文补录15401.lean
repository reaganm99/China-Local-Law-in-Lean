import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十三条（节选）　生产者、销售者不得生产、销售下列产品：（一）国家明令淘汰和禁止生产销售的；（二）失效、变质或者超过安全使用期的；（三）掺杂、掺假，以假充真、以次充好、以旧充新，或者以不合格产品冒充合格产品的；（四）隐匿、伪造产地、生产日期或者失效日期，隐匿、伪造或者冒用他人的企业名称、地址、条形码，伪造或者冒用认证标志、名优标志等质量标志以及生产许可证标志和编号的；（五）伪造、涂改质量合格证、质量检验报告、质量保证书等质量证明的；（六）实行生产许可证管理而未取得生产许可证的。
连续编号分项核对·列举禁令的行为命中
-/
def check_b689571f0aea_23 : Rule :=
  ⟨"生产者、销售者不得生产、销售下列产品：", .prohibited, ["国家明令淘汰和禁止生产销售的", "失效、变质或者超过安全使用期的", "掺杂、掺假，以假充真、以次充好、以旧充新，或者以不合格产品冒充合格产品的", "隐匿、伪造产地、生产日期或者失效日期，隐匿、伪造或者冒用他人的企业名称、地址、条形码，伪造或者冒用认证标志、名优标志等质量标志以及生产许可证标志和编号的", "伪造、涂改质量合格证、质量检验报告、质量保证书等质量证明的", "实行生产许可证管理而未取得生产许可证的"]⟩
theorem rule_b689571f0aea_23 (e : Evidence) :
    confirmed check_b689571f0aea_23 e = true ↔ e.sameCase = true ∧ e.common check_b689571f0aea_23.head = .yes ∧
      (∃ s ∈ check_b689571f0aea_23.items, matched check_b689571f0aea_23 e s = true) ∧
      (requiresAll check_b689571f0aea_23.mode = true → ∀ s ∈ check_b689571f0aea_23.items, accounted check_b689571f0aea_23 e s = true) :=
  confirmed_iff check_b689571f0aea_23 e
set_option maxRecDepth 4096 in
example : tests check_b689571f0aea_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十一条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入自治区人民代表大会会议议程的各项议案、报告提出修改意见的；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_0dc394c97bb9_11 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入自治区人民代表大会会议议程的各项议案、报告提出修改意见的", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_0dc394c97bb9_11 (e : Evidence) :
    confirmed check_0dc394c97bb9_11 e = true ↔ e.sameCase = true ∧ e.common check_0dc394c97bb9_11.head = .yes ∧
      (∃ s ∈ check_0dc394c97bb9_11.items, matched check_0dc394c97bb9_11 e s = true) ∧
      (requiresAll check_0dc394c97bb9_11.mode = true → ∀ s ∈ check_0dc394c97bb9_11.items, accounted check_0dc394c97bb9_11 e s = true) :=
  confirmed_iff check_0dc394c97bb9_11 e
set_option maxRecDepth 4096 in
example : tests check_0dc394c97bb9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第六条（节选）　下列事项，不作为代表议案提出：（一）属于全国人民代表大会及其常务委员会、国务院职权范围内的事项；（二）自治区人民政府行政管理职权范围内的事项；（三）应当由自治区以下各级人民代表大会及其常务委员会和各级人民政府处理的地方性事务；（四）人民法院和人民检察院审判权、检察权范围内的事项；（五）政党、社会团体、企事业组织和个人的事务；（六）其他不属于自治区人民代表大会及其常务委员会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e269e9779c04_6 : Rule :=
  ⟨"下列事项，不作为代表议案提出：", .candidate, ["属于全国人民代表大会及其常务委员会、国务院职权范围内的事项", "自治区人民政府行政管理职权范围内的事项", "应当由自治区以下各级人民代表大会及其常务委员会和各级人民政府处理的地方性事务", "人民法院和人民检察院审判权、检察权范围内的事项", "政党、社会团体、企事业组织和个人的事务", "其他不属于自治区人民代表大会及其常务委员会职权范围内的事项"]⟩
theorem rule_e269e9779c04_6 (e : Evidence) :
    confirmed check_e269e9779c04_6 e = true ↔ e.sameCase = true ∧ e.common check_e269e9779c04_6.head = .yes ∧
      (∃ s ∈ check_e269e9779c04_6.items, matched check_e269e9779c04_6 e s = true) ∧
      (requiresAll check_e269e9779c04_6.mode = true → ∀ s ∈ check_e269e9779c04_6.items, accounted check_e269e9779c04_6 e s = true) :=
  confirmed_iff check_e269e9779c04_6 e
set_option maxRecDepth 4096 in
example : tests check_e269e9779c04_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第三十九条（节选）　国有、集体企业以及国有、集体控股企业除应当向职工公开第三十八条规定的事项外，还应当向职工公开下列事项，接受职工的民主监督：（一）企业中长期发展规划，投资和生产经营重大决策方案，企业改革、改制方案，兼并、破产方案，除商业秘密外的重大技术改造方案等重大事项；（二）企业年度生产经营目标及完成情况，财务预决算情况，企业担保、资产转让情况，大额资金使用，工程建设项目的招投标，大宗物资采购供应，产品销售和盈亏情况，承包租赁合同履行情况，企业内部经济责任制落实情况，重要规章制度的制定情况等企业生产经营管理方面的重要问题；（三）劳动保障法律法规的执行情况，职工裁员、分流、安置方案，劳动合同的签订和履行情况，职工提薪晋级、奖罚与福利情况，职工招聘，职工购房、售房的政策和企业公积金的使用方案，职工培训计划情况等涉及职工切身利益的重要问题；（四）民主评议企业管理人员情况，企业的中高级管理人员、重要岗位人员的选聘和任用情况，企业业务招待费使用情况，企业管理人员工资(年薪)、奖金、兼职、补贴、住房、用车、通讯工具使用情况，以及出国出境费用支出情况等企业管理人员廉洁自律方面的问题；（五）法律、法规规定需要公开的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_b25e711425e5_39 : Rule :=
  ⟨"国有、集体企业以及国有、集体控股企业除应当向职工公开第三十八条规定的事项外，还应当向职工公开下列事项，接受职工的民主监督：", .duty, ["企业中长期发展规划，投资和生产经营重大决策方案，企业改革、改制方案，兼并、破产方案，除商业秘密外的重大技术改造方案等重大事项", "企业年度生产经营目标及完成情况，财务预决算情况，企业担保、资产转让情况，大额资金使用，工程建设项目的招投标，大宗物资采购供应，产品销售和盈亏情况，承包租赁合同履行情况，企业内部经济责任制落实情况，重要规章制度的制定情况等企业生产经营管理方面的重要问题", "劳动保障法律法规的执行情况，职工裁员、分流、安置方案，劳动合同的签订和履行情况，职工提薪晋级、奖罚与福利情况，职工招聘，职工购房、售房的政策和企业公积金的使用方案，职工培训计划情况等涉及职工切身利益的重要问题", "民主评议企业管理人员情况，企业的中高级管理人员、重要岗位人员的选聘和任用情况，企业业务招待费使用情况，企业管理人员工资(年薪)、奖金、兼职、补贴、住房、用车、通讯工具使用情况，以及出国出境费用支出情况等企业管理人员廉洁自律方面的问题", "法律、法规规定需要公开的其他事项"]⟩
theorem rule_b25e711425e5_39 (e : Evidence) :
    confirmed check_b25e711425e5_39 e = true ↔ e.sameCase = true ∧ e.common check_b25e711425e5_39.head = .yes ∧
      (∃ s ∈ check_b25e711425e5_39.items, matched check_b25e711425e5_39 e s = true) ∧
      (requiresAll check_b25e711425e5_39.mode = true → ∀ s ∈ check_b25e711425e5_39.items, accounted check_b25e711425e5_39 e s = true) :=
  confirmed_iff check_b25e711425e5_39 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十九条（节选）　职工董事和职工监事应当履行下列义务：（一）遵守法律、法规，遵守公司章程及各项规章制度，熟悉公司生产经营状况，保守公司秘密，认真履行职责；（二）定期听取职工意见、建议，为董事会、监事会提供决策依据；（三）维护职工的利益，在董事会和监事会讨论涉及职工切身利益的重大问题和事项时，提出明确的意见和建议；（四）参加职工（代表）大会的有关活动，执行职工（代表）大会的有关决议，在董事会会议、监事会会议上按照职工（代表）大会的相关决定精神发表意见；（五）定期向职工（代表）大会述职，接受职工代表的询问，接受职工（代表）大会和职工的监督；（六）法律、法规和公司章程规定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_b25e711425e5_49 : Rule :=
  ⟨"职工董事和职工监事应当履行下列义务：", .duty, ["遵守法律、法规，遵守公司章程及各项规章制度，熟悉公司生产经营状况，保守公司秘密，认真履行职责", "定期听取职工意见、建议，为董事会、监事会提供决策依据", "维护职工的利益，在董事会和监事会讨论涉及职工切身利益的重大问题和事项时，提出明确的意见和建议", "参加职工（代表）大会的有关活动，执行职工（代表）大会的有关决议，在董事会会议、监事会会议上按照职工（代表）大会的相关决定精神发表意见", "定期向职工（代表）大会述职，接受职工代表的询问，接受职工（代表）大会和职工的监督", "法律、法规和公司章程规定的其他义务"]⟩
theorem rule_b25e711425e5_49 (e : Evidence) :
    confirmed check_b25e711425e5_49 e = true ↔ e.sameCase = true ∧ e.common check_b25e711425e5_49.head = .yes ∧
      (∃ s ∈ check_b25e711425e5_49.items, matched check_b25e711425e5_49 e s = true) ∧
      (requiresAll check_b25e711425e5_49.mode = true → ∀ s ∈ check_b25e711425e5_49.items, accounted check_b25e711425e5_49 e s = true) :=
  confirmed_iff check_b25e711425e5_49 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_49 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十八条（节选）　税务、人力资源和社会保障等部门在确保信息安全的前提下，应当采取下列缴纳税费便利措施：（一）推动纳税事项全自治区通办；（二）推行使用财税辅助申报系统，为市场主体提供财务报表与税务申报表数据自动转换服务；（三）对市场主体进行纳税提醒和风险提示；（四）推行社会保险、医疗保险、住房公积金网上申报缴纳；（五）利用区块链技术推行增值税电子专用发票及其他电子票据。
连续编号分项核对·逐项要求的履行记录
-/
def check_07de1756cc35_48 : Rule :=
  ⟨"税务、人力资源和社会保障等部门在确保信息安全的前提下，应当采取下列缴纳税费便利措施：", .duty, ["推动纳税事项全自治区通办", "推行使用财税辅助申报系统，为市场主体提供财务报表与税务申报表数据自动转换服务", "对市场主体进行纳税提醒和风险提示", "推行社会保险、医疗保险、住房公积金网上申报缴纳", "利用区块链技术推行增值税电子专用发票及其他电子票据"]⟩
theorem rule_07de1756cc35_48 (e : Evidence) :
    confirmed check_07de1756cc35_48 e = true ↔ e.sameCase = true ∧ e.common check_07de1756cc35_48.head = .yes ∧
      (∃ s ∈ check_07de1756cc35_48.items, matched check_07de1756cc35_48 e s = true) ∧
      (requiresAll check_07de1756cc35_48.mode = true → ∀ s ∈ check_07de1756cc35_48.items, accounted check_07de1756cc35_48 e s = true) :=
  confirmed_iff check_07de1756cc35_48 e
set_option maxRecDepth 4096 in
example : tests check_07de1756cc35_48 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十四条（节选）　禁止现场搅拌混凝土或者砂浆区域外的建设工程，应当遵守下列规定：（一）国家和自治区重点建设工程、房地产开发建设工程、经济开发区（工业园区）内的建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之九十；（二）水泥使用总量在三百吨以上或者房屋建设面积在一千五百平方米以上的其他建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之八十；（三）水泥使用总量在一百五十吨以上三百吨以下或者房屋建设面积在五百平方米以上一千五百平方米以下的其他建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之六十。
连续编号分项核对·列举事项的分项归属
-/
def check_bb61ac1fccbc_14 : Rule :=
  ⟨"禁止现场搅拌混凝土或者砂浆区域外的建设工程，应当遵守下列规定：", .candidate, ["国家和自治区重点建设工程、房地产开发建设工程、经济开发区（工业园区）内的建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之九十", "水泥使用总量在三百吨以上或者房屋建设面积在一千五百平方米以上的其他建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之八十", "水泥使用总量在一百五十吨以上三百吨以下或者房屋建设面积在五百平方米以上一千五百平方米以下的其他建设工程，使用散装水泥（含预拌混凝土、预拌砂浆折算水泥量）应当至少达到其水泥使用总量的百分之六十"]⟩
theorem rule_bb61ac1fccbc_14 (e : Evidence) :
    confirmed check_bb61ac1fccbc_14 e = true ↔ e.sameCase = true ∧ e.common check_bb61ac1fccbc_14.head = .yes ∧
      (∃ s ∈ check_bb61ac1fccbc_14.items, matched check_bb61ac1fccbc_14 e s = true) ∧
      (requiresAll check_bb61ac1fccbc_14.mode = true → ∀ s ∈ check_bb61ac1fccbc_14.items, accounted check_bb61ac1fccbc_14 e s = true) :=
  confirmed_iff check_bb61ac1fccbc_14 e
set_option maxRecDepth 4096 in
example : tests check_bb61ac1fccbc_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十三条（节选）　警务辅助人员依法享有下列权利：（一）获得履行职责应当具有的工作条件和安全保护；（二）获得工作报酬，享受福利和保险待遇；（三）带薪年休假、产假、婚丧假等休息休假；（四）参加业务知识和技能培训；（五）非因法定事由、非经法定程序，不被解聘；（六）对所在单位工作提出意见和建议；（七）依法提出申诉和控告；（八）依法解除劳动合同；（九）法律、法规规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_0725ff15442c_13 : Rule :=
  ⟨"警务辅助人员依法享有下列权利：", .candidate, ["获得履行职责应当具有的工作条件和安全保护", "获得工作报酬，享受福利和保险待遇", "带薪年休假、产假、婚丧假等休息休假", "参加业务知识和技能培训", "非因法定事由、非经法定程序，不被解聘", "对所在单位工作提出意见和建议", "依法提出申诉和控告", "依法解除劳动合同", "法律、法规规定和劳动合同约定的其他权利"]⟩
theorem rule_0725ff15442c_13 (e : Evidence) :
    confirmed check_0725ff15442c_13 e = true ↔ e.sameCase = true ∧ e.common check_0725ff15442c_13.head = .yes ∧
      (∃ s ∈ check_0725ff15442c_13.items, matched check_0725ff15442c_13 e s = true) ∧
      (requiresAll check_0725ff15442c_13.mode = true → ∀ s ∈ check_0725ff15442c_13.items, accounted check_0725ff15442c_13 e s = true) :=
  confirmed_iff check_0725ff15442c_13 e
set_option maxRecDepth 4096 in
example : tests check_0725ff15442c_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十四条（节选）　警务辅助人员应当履行下列义务：（一）忠于宪法，遵守法律、法规；（二）依法履行职责；（三）服从公安机关管理和人民警察指挥；（四）严格规范公正文明履行职责，自觉接受监督；（五）遵守公安机关制度和工作纪律；（六）保守国家秘密和警务工作秘密；（七）法律、法规规定和劳动合同约定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_0725ff15442c_14 : Rule :=
  ⟨"警务辅助人员应当履行下列义务：", .duty, ["忠于宪法，遵守法律、法规", "依法履行职责", "服从公安机关管理和人民警察指挥", "严格规范公正文明履行职责，自觉接受监督", "遵守公安机关制度和工作纪律", "保守国家秘密和警务工作秘密", "法律、法规规定和劳动合同约定的其他义务"]⟩
theorem rule_0725ff15442c_14 (e : Evidence) :
    confirmed check_0725ff15442c_14 e = true ↔ e.sameCase = true ∧ e.common check_0725ff15442c_14.head = .yes ∧
      (∃ s ∈ check_0725ff15442c_14.items, matched check_0725ff15442c_14 e s = true) ∧
      (requiresAll check_0725ff15442c_14.mode = true → ∀ s ∈ check_0725ff15442c_14.items, accounted check_0725ff15442c_14 e s = true) :=
  confirmed_iff check_0725ff15442c_14 e
set_option maxRecDepth 4096 in
example : tests check_0725ff15442c_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十四条（节选）　警务辅助人员在履行职责过程中，遇有下列情形之一的，应当自行回避，当事人或者其法定代理人也有权提出回避申请：（一）是案（事）件的当事人或者当事人近亲属的；（二）本人或者其近亲属与案（事）件有利害关系的；（三）与案（事）件当事人有其他关系，可能影响公正处理的。
连续编号分项核对·择一事由的触发
-/
def check_0725ff15442c_34 : Rule :=
  ⟨"警务辅助人员在履行职责过程中，遇有下列情形之一的，应当自行回避，当事人或者其法定代理人也有权提出回避申请：", .reason, ["是案（事）件的当事人或者当事人近亲属的", "本人或者其近亲属与案（事）件有利害关系的", "与案（事）件当事人有其他关系，可能影响公正处理的"]⟩
theorem rule_0725ff15442c_34 (e : Evidence) :
    confirmed check_0725ff15442c_34 e = true ↔ e.sameCase = true ∧ e.common check_0725ff15442c_34.head = .yes ∧
      (∃ s ∈ check_0725ff15442c_34.items, matched check_0725ff15442c_34 e s = true) ∧
      (requiresAll check_0725ff15442c_34.mode = true → ∀ s ∈ check_0725ff15442c_34.items, accounted check_0725ff15442c_34 e s = true) :=
  confirmed_iff check_0725ff15442c_34 e
set_option maxRecDepth 4096 in
example : tests check_0725ff15442c_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十四条（节选）　违反本条例第二十三条第二款规定，在等级公路以外的乡村道路驾驶拖拉机、2.2千瓦以上的耕整机从事货运，有下列情形之一的，由县级以上农机监理机构处100元以上300元以下罚款：（一）载物、载人超过行驶证上核定的载质量、载人数的；（二）挂车、自卸车厢内载人的；（三）载物尺寸不符合装载规定或者人、货混载的。
连续编号分项核对·择一事由的触发
-/
def check_db16ac8789e5_34 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，在等级公路以外的乡村道路驾驶拖拉机、2.2千瓦以上的耕整机从事货运，有下列情形之一的，由县级以上农机监理机构处100元以上300元以下罚款：", .reason, ["载物、载人超过行驶证上核定的载质量、载人数的", "挂车、自卸车厢内载人的", "载物尺寸不符合装载规定或者人、货混载的"]⟩
theorem rule_db16ac8789e5_34 (e : Evidence) :
    confirmed check_db16ac8789e5_34 e = true ↔ e.sameCase = true ∧ e.common check_db16ac8789e5_34.head = .yes ∧
      (∃ s ∈ check_db16ac8789e5_34.items, matched check_db16ac8789e5_34 e s = true) ∧
      (requiresAll check_db16ac8789e5_34.mode = true → ∀ s ∈ check_db16ac8789e5_34.items, accounted check_db16ac8789e5_34 e s = true) :=
  confirmed_iff check_db16ac8789e5_34 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第八条（节选）　人民政府农业行政主管部门在农业环境保护方面的主要职责是：（一）贯彻执行国家有关农业环境保护的法律、法规和方针、政策；（二）拟定农业环境保护长远规划和年度计划；（三）开展农业环境质量调查与监测，负责农业用地、用水、农畜产品质量和农用化学物质的监测，对农业环境质量作出预测和评价，向本级人民政府提供农业环境质量的报告；（四）组织开展农业生态建设，合理利用和保护农业自然资源，开发无公害农产品，发展农业环境保护产业；（五）开展农业生物物种资源调查，保护珍稀濒危生物资源及其近缘的生物资源；（六）对影响农业环境的建设项目进行环境评价，对直接影响农业环境的建设项目和单位进行监督检查；（七）参与农业环境污染事故和污染纠纷的调查处理；（八）宣传普及农业环境保护知识，组织开展农业环境保护科学研究、推广农业环境保护的先进技术和经验。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_38c2bb4ab0e1_8 : Rule :=
  ⟨"人民政府农业行政主管部门在农业环境保护方面的主要职责是：", .role, ["贯彻执行国家有关农业环境保护的法律、法规和方针、政策", "拟定农业环境保护长远规划和年度计划", "开展农业环境质量调查与监测，负责农业用地、用水、农畜产品质量和农用化学物质的监测，对农业环境质量作出预测和评价，向本级人民政府提供农业环境质量的报告", "组织开展农业生态建设，合理利用和保护农业自然资源，开发无公害农产品，发展农业环境保护产业", "开展农业生物物种资源调查，保护珍稀濒危生物资源及其近缘的生物资源", "对影响农业环境的建设项目进行环境评价，对直接影响农业环境的建设项目和单位进行监督检查", "参与农业环境污染事故和污染纠纷的调查处理", "宣传普及农业环境保护知识，组织开展农业环境保护科学研究、推广农业环境保护的先进技术和经验"]⟩
theorem rule_38c2bb4ab0e1_8 (e : Evidence) :
    confirmed check_38c2bb4ab0e1_8 e = true ↔ e.sameCase = true ∧ e.common check_38c2bb4ab0e1_8.head = .yes ∧
      (∃ s ∈ check_38c2bb4ab0e1_8.items, matched check_38c2bb4ab0e1_8 e s = true) ∧
      (requiresAll check_38c2bb4ab0e1_8.mode = true → ∀ s ∈ check_38c2bb4ab0e1_8.items, accounted check_38c2bb4ab0e1_8 e s = true) :=
  confirmed_iff check_38c2bb4ab0e1_8 e
set_option maxRecDepth 4096 in
example : tests check_38c2bb4ab0e1_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十四条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府农业行政主管部门予以处罚：（一）拒绝农业行政主管部门现场检查或者在被检查时弄虚作假的，给予警告或者处以罚款；（二）在农田、基本农田保护区倾倒、弃置和堆存固体废弃物，或者未依法办理用地手续在农田、基本农田保护区以外的农业用地倾倒、弃置、堆存废弃物的，责令限期排除，逾期不排除，由农业行政主管部门组织排除，费用由倾倒、弃置、堆存废弃物的责任者承担，可以并处罚款；（三）将不符合国家有关标准的城市垃圾、污泥用于农业生产的，给予警告或者处以罚款；（四）使用不易分解、有污染的塑料薄膜后不回收残膜的，责令限期回收，逾期不回收的，由乡、村、场负责组织回收，其费用由农用塑料薄膜使用者承担；（五）违反《农药安全使用标准》使用农药的，给予警告或者处以罚款。
连续编号分项核对·择一事由的触发
-/
def check_38c2bb4ab0e1_24 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府农业行政主管部门予以处罚：", .reason, ["拒绝农业行政主管部门现场检查或者在被检查时弄虚作假的，给予警告或者处以罚款", "在农田、基本农田保护区倾倒、弃置和堆存固体废弃物，或者未依法办理用地手续在农田、基本农田保护区以外的农业用地倾倒、弃置、堆存废弃物的，责令限期排除，逾期不排除，由农业行政主管部门组织排除，费用由倾倒、弃置、堆存废弃物的责任者承担，可以并处罚款", "将不符合国家有关标准的城市垃圾、污泥用于农业生产的，给予警告或者处以罚款", "使用不易分解、有污染的塑料薄膜后不回收残膜的，责令限期回收，逾期不回收的，由乡、村、场负责组织回收，其费用由农用塑料薄膜使用者承担", "违反《农药安全使用标准》使用农药的，给予警告或者处以罚款"]⟩
theorem rule_38c2bb4ab0e1_24 (e : Evidence) :
    confirmed check_38c2bb4ab0e1_24 e = true ↔ e.sameCase = true ∧ e.common check_38c2bb4ab0e1_24.head = .yes ∧
      (∃ s ∈ check_38c2bb4ab0e1_24.items, matched check_38c2bb4ab0e1_24 e s = true) ∧
      (requiresAll check_38c2bb4ab0e1_24.mode = true → ∀ s ∈ check_38c2bb4ab0e1_24.items, accounted check_38c2bb4ab0e1_24 e s = true) :=
  confirmed_iff check_38c2bb4ab0e1_24 e
set_option maxRecDepth 4096 in
example : tests check_38c2bb4ab0e1_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第八条（节选）　各级农村能源主管部门应当组织推广下列农村能源技术：（一）沼气及其综合利用技术；（二）城镇生活污水沼气净化技术；（三）太阳能、地热能、潮汐能、风能利用技术；（四）生物质气化、固化、炭化及薪炭林利用技术；（五）乡镇企业节能技术；（六）先进适用的省柴节煤炉灶和农产品加工等生产、生活节能技术；（七）微水能发电技术；（八）其他先进、实用的农村能源新技术。
连续编号分项核对·列举事项的分项归属
-/
def check_81c1f7a66fad_8 : Rule :=
  ⟨"各级农村能源主管部门应当组织推广下列农村能源技术：", .candidate, ["沼气及其综合利用技术", "城镇生活污水沼气净化技术", "太阳能、地热能、潮汐能、风能利用技术", "生物质气化、固化、炭化及薪炭林利用技术", "乡镇企业节能技术", "先进适用的省柴节煤炉灶和农产品加工等生产、生活节能技术", "微水能发电技术", "其他先进、实用的农村能源新技术"]⟩
theorem rule_81c1f7a66fad_8 (e : Evidence) :
    confirmed check_81c1f7a66fad_8 e = true ↔ e.sameCase = true ∧ e.common check_81c1f7a66fad_8.head = .yes ∧
      (∃ s ∈ check_81c1f7a66fad_8.items, matched check_81c1f7a66fad_8 e s = true) ∧
      (requiresAll check_81c1f7a66fad_8.mode = true → ∀ s ∈ check_81c1f7a66fad_8.items, accounted check_81c1f7a66fad_8 e s = true) :=
  confirmed_iff check_81c1f7a66fad_8 e
set_option maxRecDepth 4096 in
example : tests check_81c1f7a66fad_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十六条（节选）　专业性劳动人事争议调解组织履行下列职责：（一）协助用人单位建立劳动人事争议预防预警机制；（二）调解劳动人事争议；（三）督促调解协议的履行；（四）宣传劳动人事法律、法规和政策；（五）聘任、管理调解员，制作本组织调解员名册；（六）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_ee0877faad2f_26 : Rule :=
  ⟨"专业性劳动人事争议调解组织履行下列职责：", .role, ["协助用人单位建立劳动人事争议预防预警机制", "调解劳动人事争议", "督促调解协议的履行", "宣传劳动人事法律、法规和政策", "聘任、管理调解员，制作本组织调解员名册", "法律、法规规定的其他职责"]⟩
theorem rule_ee0877faad2f_26 (e : Evidence) :
    confirmed check_ee0877faad2f_26 e = true ↔ e.sameCase = true ∧ e.common check_ee0877faad2f_26.head = .yes ∧
      (∃ s ∈ check_ee0877faad2f_26.items, matched check_ee0877faad2f_26 e s = true) ∧
      (requiresAll check_ee0877faad2f_26.mode = true → ∀ s ∈ check_ee0877faad2f_26.items, accounted check_ee0877faad2f_26 e s = true) :=
  confirmed_iff check_ee0877faad2f_26 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十三条（节选）　下列期间，不计入劳动人事争议仲裁案件审理期限：（一）委托其他仲裁委员会或者其他单位调查取证的期间；（二）处理当事人提出的管辖异议以及仲裁委员会之间管辖权争议的期间；（三）当事人申请庭外和解的期间；（四）中止审理和公告送达的期间；（五）其他依法不计入审理期限的期间。
连续编号分项核对·列举事项的分项归属
-/
def check_ee0877faad2f_53 : Rule :=
  ⟨"下列期间，不计入劳动人事争议仲裁案件审理期限：", .candidate, ["委托其他仲裁委员会或者其他单位调查取证的期间", "处理当事人提出的管辖异议以及仲裁委员会之间管辖权争议的期间", "当事人申请庭外和解的期间", "中止审理和公告送达的期间", "其他依法不计入审理期限的期间"]⟩
theorem rule_ee0877faad2f_53 (e : Evidence) :
    confirmed check_ee0877faad2f_53 e = true ↔ e.sameCase = true ∧ e.common check_ee0877faad2f_53.head = .yes ∧
      (∃ s ∈ check_ee0877faad2f_53.items, matched check_ee0877faad2f_53 e s = true) ∧
      (requiresAll check_ee0877faad2f_53.mode = true → ∀ s ∈ check_ee0877faad2f_53.items, accounted check_ee0877faad2f_53 e s = true) :=
  confirmed_iff check_ee0877faad2f_53 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第九条（节选）　经营者不得采用下列手段，对商品质量作引人误解的虚假表示：（一）伪造或者冒用认证标志、名优标志等质量标志；（二）继续使用已被取消的认证标志或者名优标志；（三）使用的认证标志或者名优标志与其实际获得的认证标志或者名优标志不相符；（四）伪造或者冒用质量检验合格证、许可证或者监制单位名称；（五）伪造或者冒用他人企业名称、地址和商品的法定编号、条形码、识别码、防伪标识；（六）伪造商品生产日期、安全使用日期、失效日期和产地；（七）伪造商品的性能、用途、规格、等级、制作成份及其名称和含量。
连续编号分项核对·列举禁令的行为命中
-/
def check_1249672d3bd7_9 : Rule :=
  ⟨"经营者不得采用下列手段，对商品质量作引人误解的虚假表示：", .prohibited, ["伪造或者冒用认证标志、名优标志等质量标志", "继续使用已被取消的认证标志或者名优标志", "使用的认证标志或者名优标志与其实际获得的认证标志或者名优标志不相符", "伪造或者冒用质量检验合格证、许可证或者监制单位名称", "伪造或者冒用他人企业名称、地址和商品的法定编号、条形码、识别码、防伪标识", "伪造商品生产日期、安全使用日期、失效日期和产地", "伪造商品的性能、用途、规格、等级、制作成份及其名称和含量"]⟩
theorem rule_1249672d3bd7_9 (e : Evidence) :
    confirmed check_1249672d3bd7_9 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_9.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_9.items, matched check_1249672d3bd7_9 e s = true) ∧
      (requiresAll check_1249672d3bd7_9.mode = true → ∀ s ∈ check_1249672d3bd7_9.items, accounted check_1249672d3bd7_9 e s = true) :=
  confirmed_iff check_1249672d3bd7_9 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十四条（节选）　公安机关接到人民法院的人身安全保护令后，可以采取下列措施协助执行人身安全保护令：（一）协助督促被申请人遵守人身安全保护令；（二）接到被申请人违反人身安全保护令警情后及时出警，制止违法行为；（三）保护和救助受害人，并搜集、固定证据；（四）发现被申请人违反人身安全保护令的，将情况通报人民法院；（五）法律法规规定的其他协助执行措施。
连续编号分项核对·列举事项的分项归属
-/
def check_4857007dc93b_34 : Rule :=
  ⟨"公安机关接到人民法院的人身安全保护令后，可以采取下列措施协助执行人身安全保护令：", .candidate, ["协助督促被申请人遵守人身安全保护令", "接到被申请人违反人身安全保护令警情后及时出警，制止违法行为", "保护和救助受害人，并搜集、固定证据", "发现被申请人违反人身安全保护令的，将情况通报人民法院", "法律法规规定的其他协助执行措施"]⟩
theorem rule_4857007dc93b_34 (e : Evidence) :
    confirmed check_4857007dc93b_34 e = true ↔ e.sameCase = true ∧ e.common check_4857007dc93b_34.head = .yes ∧
      (∃ s ∈ check_4857007dc93b_34.items, matched check_4857007dc93b_34 e s = true) ∧
      (requiresAll check_4857007dc93b_34.mode = true → ∀ s ∈ check_4857007dc93b_34.items, accounted check_4857007dc93b_34 e s = true) :=
  confirmed_iff check_4857007dc93b_34 e
set_option maxRecDepth 4096 in
example : tests check_4857007dc93b_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十五条（节选）　居民委员会、村民委员会、妇女联合会、学校以及其他有协助义务的组织可以采取下列措施，协助人民法院执行人身安全保护令：（一）定期回访、跟踪记录，期满向人民法院反馈；（二）发现被申请人违反人身安全保护令的，对其进行批评教育，并向人民法院反馈情况，帮助受害人及时与人民法院、公安机关联系；（三）对被申请人进行法治教育，必要时对被申请人、受害人进行心理辅导；（四）法律法规规定的其他协助执行措施。
连续编号分项核对·列举事项的分项归属
-/
def check_4857007dc93b_35 : Rule :=
  ⟨"居民委员会、村民委员会、妇女联合会、学校以及其他有协助义务的组织可以采取下列措施，协助人民法院执行人身安全保护令：", .candidate, ["定期回访、跟踪记录，期满向人民法院反馈", "发现被申请人违反人身安全保护令的，对其进行批评教育，并向人民法院反馈情况，帮助受害人及时与人民法院、公安机关联系", "对被申请人进行法治教育，必要时对被申请人、受害人进行心理辅导", "法律法规规定的其他协助执行措施"]⟩
theorem rule_4857007dc93b_35 (e : Evidence) :
    confirmed check_4857007dc93b_35 e = true ↔ e.sameCase = true ∧ e.common check_4857007dc93b_35.head = .yes ∧
      (∃ s ∈ check_4857007dc93b_35.items, matched check_4857007dc93b_35 e s = true) ∧
      (requiresAll check_4857007dc93b_35.mode = true → ∀ s ∈ check_4857007dc93b_35.items, accounted check_4857007dc93b_35 e s = true) :=
  confirmed_iff check_4857007dc93b_35 e
set_option maxRecDepth 4096 in
example : tests check_4857007dc93b_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十一条（节选）　法人或者其他组织申请从事司法鉴定业务，有下列情形之一的，不予登记设立司法鉴定机构：(一)法定代表人或者负责人受过刑事处罚或者开除公职处分的；(二)法律、法规规定不予登记的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_31a6894971ec_11 : Rule :=
  ⟨"法人或者其他组织申请从事司法鉴定业务，有下列情形之一的，不予登记设立司法鉴定机构：", .reason, ["法定代表人或者负责人受过刑事处罚或者开除公职处分的", "法律、法规规定不予登记的其他情形"]⟩
theorem rule_31a6894971ec_11 (e : Evidence) :
    confirmed check_31a6894971ec_11 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_11.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_11.items, matched check_31a6894971ec_11 e s = true) ∧
      (requiresAll check_31a6894971ec_11.mode = true → ∀ s ∈ check_31a6894971ec_11.items, accounted check_31a6894971ec_11 e s = true) :=
  confirmed_iff check_31a6894971ec_11 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十五条（节选）　违反本条例规定，司法鉴定人有下列行为之一的，由自治区人民政府司法行政部门吊销其《司法鉴定人执业证》：(一)受到停止执业处罚期间继续从事司法鉴定业务的；(二)受到停止执业处罚期满后二年内，又发生应当给予停止执业处罚情形的；(三)因故意犯罪或者职务过失犯罪受到刑事处罚的；(四)有本条例第四十四条所列行为之一，情节严重的。
连续编号分项核对·择一事由的触发
-/
def check_31a6894971ec_45 : Rule :=
  ⟨"违反本条例规定，司法鉴定人有下列行为之一的，由自治区人民政府司法行政部门吊销其《司法鉴定人执业证》：", .reason, ["受到停止执业处罚期间继续从事司法鉴定业务的", "受到停止执业处罚期满后二年内，又发生应当给予停止执业处罚情形的", "因故意犯罪或者职务过失犯罪受到刑事处罚的", "有本条例第四十四条所列行为之一，情节严重的"]⟩
theorem rule_31a6894971ec_45 (e : Evidence) :
    confirmed check_31a6894971ec_45 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_45.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_45.items, matched check_31a6894971ec_45 e s = true) ∧
      (requiresAll check_31a6894971ec_45.mode = true → ∀ s ∈ check_31a6894971ec_45.items, accounted check_31a6894971ec_45 e s = true) :=
  confirmed_iff check_31a6894971ec_45 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第六条（节选）　专门委员会、工作机构或者办事机构按照职责分工，针对下列途径反映的法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题，提出年度执法检查项目建议：（一）常委会在行使职权过程中发现的突出问题；（二）人大代表提出的建议、批评、意见集中反映的问题；（三）常委会组成人员提出的比较集中的问题；（四）专门委员会、工作机构在调查研究中发现的突出问题；（五）人民群众来信来访集中反映的问题；（六）其他社会普遍关注的问题。
连续编号分项核对·列举事项的分项归属
-/
def check_8472b5f24357_6 : Rule :=
  ⟨"专门委员会、工作机构或者办事机构按照职责分工，针对下列途径反映的法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题，提出年度执法检查项目建议：", .candidate, ["常委会在行使职权过程中发现的突出问题", "人大代表提出的建议、批评、意见集中反映的问题", "常委会组成人员提出的比较集中的问题", "专门委员会、工作机构在调查研究中发现的突出问题", "人民群众来信来访集中反映的问题", "其他社会普遍关注的问题"]⟩
theorem rule_8472b5f24357_6 (e : Evidence) :
    confirmed check_8472b5f24357_6 e = true ↔ e.sameCase = true ∧ e.common check_8472b5f24357_6.head = .yes ∧
      (∃ s ∈ check_8472b5f24357_6.items, matched check_8472b5f24357_6 e s = true) ∧
      (requiresAll check_8472b5f24357_6.mode = true → ∀ s ∈ check_8472b5f24357_6.items, accounted check_8472b5f24357_6 e s = true) :=
  confirmed_iff check_8472b5f24357_6 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十八条（节选）　制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_e2d3e0481cbb_38 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_e2d3e0481cbb_38 (e : Evidence) :
    confirmed check_e2d3e0481cbb_38 e = true ↔ e.sameCase = true ∧ e.common check_e2d3e0481cbb_38.head = .yes ∧
      (∃ s ∈ check_e2d3e0481cbb_38.items, matched check_e2d3e0481cbb_38 e s = true) ∧
      (requiresAll check_e2d3e0481cbb_38.mode = true → ∀ s ∈ check_e2d3e0481cbb_38.items, accounted check_e2d3e0481cbb_38 e s = true) :=
  confirmed_iff check_e2d3e0481cbb_38 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第五条（节选）　本行政区域内的下列重大事项，应当提请本级人民代表大会常务委员会讨论、决定：（一）保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会及其常务委员会决议、决定在本行政区域遵守和执行的重大措施；（二）事关本行政区域经济社会发展全局，涉及群众切身利益的重大改革举措；（三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，促进民族团结进步方面的重要举措；（四）推进依法治理，加强社会主义民主法治建设的重大措施；（五）国民经济和社会发展五年规划纲要调整方案，国民经济和社会发展计划调整方案；（六）本级预算的调整方案、本级决算；（七）国土空间规划、生态环境保护规划等重要规划的编制、修改和实施情况；（八）就业促进、乡村振兴、保障性住房、社会保障、食品安全、养老服务等重大民生工程；（九）重大基础设施建设项目；（十）人民政府履行出资人职责，加强国有资产监督管理的重大措施；（十一）重大自然灾害、事故灾难、生态环境事件、公共卫生事件、社会安全事件等的应对处置情况；（十二）教育、科学技术、文化、医疗卫生、体育、生态环境保护、自然资源、旅游发展、民政、宗教和侨务等各方面工作的重大事项；（十三）人民代表大会换届选举工作中的重大事项；（十四）本级人民代表大会授权审议并作出决定的事项；（十五）法律规定由人民代表大会常务委员会讨论、决定，或者人民代表大会常务委员会认为需要讨论、决定，以及人民政府、监察委员会、人民法院、人民检察院认为需要提请本级人民代表大会常务委员会讨论、决定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d16c39584e59_5 : Rule :=
  ⟨"本行政区域内的下列重大事项，应当提请本级人民代表大会常务委员会讨论、决定：", .candidate, ["保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会及其常务委员会决议、决定在本行政区域遵守和执行的重大措施", "事关本行政区域经济社会发展全局，涉及群众切身利益的重大改革举措", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，促进民族团结进步方面的重要举措", "推进依法治理，加强社会主义民主法治建设的重大措施", "国民经济和社会发展五年规划纲要调整方案，国民经济和社会发展计划调整方案", "本级预算的调整方案、本级决算", "国土空间规划、生态环境保护规划等重要规划的编制、修改和实施情况", "就业促进、乡村振兴、保障性住房、社会保障、食品安全、养老服务等重大民生工程", "重大基础设施建设项目", "人民政府履行出资人职责，加强国有资产监督管理的重大措施", "重大自然灾害、事故灾难、生态环境事件、公共卫生事件、社会安全事件等的应对处置情况", "教育、科学技术、文化、医疗卫生、体育、生态环境保护、自然资源、旅游发展、民政、宗教和侨务等各方面工作的重大事项", "人民代表大会换届选举工作中的重大事项", "本级人民代表大会授权审议并作出决定的事项", "法律规定由人民代表大会常务委员会讨论、决定，或者人民代表大会常务委员会认为需要讨论、决定，以及人民政府、监察委员会、人民法院、人民检察院认为需要提请本级人民代表大会常务委员会讨论、决定的其他重大事项"]⟩
theorem rule_d16c39584e59_5 (e : Evidence) :
    confirmed check_d16c39584e59_5 e = true ↔ e.sameCase = true ∧ e.common check_d16c39584e59_5.head = .yes ∧
      (∃ s ∈ check_d16c39584e59_5.items, matched check_d16c39584e59_5 e s = true) ∧
      (requiresAll check_d16c39584e59_5.mode = true → ∀ s ∈ check_d16c39584e59_5.items, accounted check_d16c39584e59_5 e s = true) :=
  confirmed_iff check_d16c39584e59_5 e
set_option maxRecDepth 4096 in
example : tests check_d16c39584e59_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第八条（节选）　合同格式条款不得含有免除或者减轻合同提供方下列责任的内容：（一）造成对方人身伤害依法应当承担的责任；（二）因故意或者重大过失造成对方财产损失的责任；（三）对提供的商品或者服务依法应当承担的质量保证责任或者连带责任；（四）对对方个人信息和商业秘密的信息安全责任；（五）依法应当承担的违约责任和其他责任。
连续编号分项核对·列举事项的分项归属
-/
def check_27510068e21b_8 : Rule :=
  ⟨"合同格式条款不得含有免除或者减轻合同提供方下列责任的内容：", .candidate, ["造成对方人身伤害依法应当承担的责任", "因故意或者重大过失造成对方财产损失的责任", "对提供的商品或者服务依法应当承担的质量保证责任或者连带责任", "对对方个人信息和商业秘密的信息安全责任", "依法应当承担的违约责任和其他责任"]⟩
theorem rule_27510068e21b_8 (e : Evidence) :
    confirmed check_27510068e21b_8 e = true ↔ e.sameCase = true ∧ e.common check_27510068e21b_8.head = .yes ∧
      (∃ s ∈ check_27510068e21b_8.items, matched check_27510068e21b_8 e s = true) ∧
      (requiresAll check_27510068e21b_8.mode = true → ∀ s ∈ check_27510068e21b_8.items, accounted check_27510068e21b_8 e s = true) :=
  confirmed_iff check_27510068e21b_8 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十条（节选）　合同格式条款不得含有加重对方下列责任的内容：（一）使对方承担的违约金超过法定数额或者损害赔偿明显超过合理数额；（二）使对方承担本应当由合同提供方承担的风险责任；（三）违法加重对方的其他责任。
连续编号分项核对·列举禁令的行为命中
-/
def check_27510068e21b_10 : Rule :=
  ⟨"合同格式条款不得含有加重对方下列责任的内容：", .prohibited, ["使对方承担的违约金超过法定数额或者损害赔偿明显超过合理数额", "使对方承担本应当由合同提供方承担的风险责任", "违法加重对方的其他责任"]⟩
theorem rule_27510068e21b_10 (e : Evidence) :
    confirmed check_27510068e21b_10 e = true ↔ e.sameCase = true ∧ e.common check_27510068e21b_10.head = .yes ∧
      (∃ s ∈ check_27510068e21b_10.items, matched check_27510068e21b_10 e s = true) ∧
      (requiresAll check_27510068e21b_10.mode = true → ∀ s ∈ check_27510068e21b_10.items, accounted check_27510068e21b_10 e s = true) :=
  confirmed_iff check_27510068e21b_10 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十一条（节选）　合同格式条款不得含有排除或者限制对方下列权利的内容：（一）依法变更、撤销或者解除合同的权利；（二）依法中止或者终止履行合同的权利；（三）请求继续履行、采取补救措施、支付违约金或者损害赔偿的权利；（四）解释合同格式条款的权利；（五）就合同争议提起诉讼、仲裁或者寻求其他救济途径的权利；（六）依法应当享有的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_27510068e21b_11 : Rule :=
  ⟨"合同格式条款不得含有排除或者限制对方下列权利的内容：", .candidate, ["依法变更、撤销或者解除合同的权利", "依法中止或者终止履行合同的权利", "请求继续履行、采取补救措施、支付违约金或者损害赔偿的权利", "解释合同格式条款的权利", "就合同争议提起诉讼、仲裁或者寻求其他救济途径的权利", "依法应当享有的其他权利"]⟩
theorem rule_27510068e21b_11 (e : Evidence) :
    confirmed check_27510068e21b_11 e = true ↔ e.sameCase = true ∧ e.common check_27510068e21b_11.head = .yes ∧
      (∃ s ∈ check_27510068e21b_11.items, matched check_27510068e21b_11 e s = true) ∧
      (requiresAll check_27510068e21b_11.mode = true → ∀ s ∈ check_27510068e21b_11.items, accounted check_27510068e21b_11 e s = true) :=
  confirmed_iff check_27510068e21b_11 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十四条（节选）　下列书证，可以作为土地山林水利权属纠纷确权处理的证据材料：（一）土地改革时期依法取得的土地房产所有权证或者登记发证的档案清册或者林木、林地等权属登记的档案清册；（二）农业合作化时期或者实行劳力、土地、耕畜、农具四固定时期，确定土地、林地权属归农民集体所有或者归农民个人使用的决议、决定和其他文件材料；（三）国有农、林场设立或者国有水利工程建设时经依法批准的确定经营管理范围的总体设计书、规划书、说明书及其附图；（四）1966年前划定的国家建设用地，按照自治区人民政府规定不再办理征用手续，用地单位取得土地使用权的文件、资料；（五）依法属于农民集体所有的土地，人民政府已经明确属于农村集体经济组织或者村民委员会一级经营管理的文件；（六）县级以上人民政府依法核发的土地、山林权属证书，县级以上人民政府水行政主管部门依法核发的取水许可证；（七）当事人达成的协议；（八）依法没收、征收、征购、征用土地和依法批准使用、划拨土地（含林地）的文件、规划书及其附图，依法出让、转让土地使用权的出让、转让合同；（九）各级人民政府在职权范围内作出的处理决定、调解协议；（十）发生法律效力的行政复议决定书、判决书、调解书、裁定书；（十一）法律、法规规定的其他可以作为证据的书面材料。
连续编号分项核对·列举事项的分项归属
-/
def check_edea94233596_34 : Rule :=
  ⟨"下列书证，可以作为土地山林水利权属纠纷确权处理的证据材料：", .candidate, ["土地改革时期依法取得的土地房产所有权证或者登记发证的档案清册或者林木、林地等权属登记的档案清册", "农业合作化时期或者实行劳力、土地、耕畜、农具四固定时期，确定土地、林地权属归农民集体所有或者归农民个人使用的决议、决定和其他文件材料", "国有农、林场设立或者国有水利工程建设时经依法批准的确定经营管理范围的总体设计书、规划书、说明书及其附图", "1966年前划定的国家建设用地，按照自治区人民政府规定不再办理征用手续，用地单位取得土地使用权的文件、资料", "依法属于农民集体所有的土地，人民政府已经明确属于农村集体经济组织或者村民委员会一级经营管理的文件", "县级以上人民政府依法核发的土地、山林权属证书，县级以上人民政府水行政主管部门依法核发的取水许可证", "当事人达成的协议", "依法没收、征收、征购、征用土地和依法批准使用、划拨土地（含林地）的文件、规划书及其附图，依法出让、转让土地使用权的出让、转让合同", "各级人民政府在职权范围内作出的处理决定、调解协议", "发生法律效力的行政复议决定书、判决书、调解书、裁定书", "法律、法规规定的其他可以作为证据的书面材料"]⟩
theorem rule_edea94233596_34 (e : Evidence) :
    confirmed check_edea94233596_34 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_34.head = .yes ∧
      (∃ s ∈ check_edea94233596_34.items, matched check_edea94233596_34 e s = true) ∧
      (requiresAll check_edea94233596_34.mode = true → ∀ s ∈ check_edea94233596_34.items, accounted check_edea94233596_34 e s = true) :=
  confirmed_iff check_edea94233596_34 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十条（节选）　自然资源行政主管部门行使下列土地监察职权：（一）检查单位和个人在本行政区域内贯彻执行土地法律、法规的情况；（二）对违反土地法律、法规的单位和个人进行立案调查，有关单位和个人应当如实提供情况和资料；（三）对正在发生的土地违法行为有权依法制止，被制止的单位和个人必须立即停止违法行为；（四）依法对违反土地法律、法规的单位和个人作出行政处罚决定；（五）对侵犯土地所有权或者使用权的单位和个人依法作出处理决定；（六）按照干部管理权限的规定，建议有关部门对违反土地法律、法规的国家工作人员或者主要责任人员给予处分，有关部门应当将处理情况告知自然资源行政主管部门。
连续编号分项核对·列举事项的分项归属
-/
def check_0955e979829f_10 : Rule :=
  ⟨"自然资源行政主管部门行使下列土地监察职权：", .candidate, ["检查单位和个人在本行政区域内贯彻执行土地法律、法规的情况", "对违反土地法律、法规的单位和个人进行立案调查，有关单位和个人应当如实提供情况和资料", "对正在发生的土地违法行为有权依法制止，被制止的单位和个人必须立即停止违法行为", "依法对违反土地法律、法规的单位和个人作出行政处罚决定", "对侵犯土地所有权或者使用权的单位和个人依法作出处理决定", "按照干部管理权限的规定，建议有关部门对违反土地法律、法规的国家工作人员或者主要责任人员给予处分，有关部门应当将处理情况告知自然资源行政主管部门"]⟩
theorem rule_0955e979829f_10 (e : Evidence) :
    confirmed check_0955e979829f_10 e = true ↔ e.sameCase = true ∧ e.common check_0955e979829f_10.head = .yes ∧
      (∃ s ∈ check_0955e979829f_10.items, matched check_0955e979829f_10 e s = true) ∧
      (requiresAll check_0955e979829f_10.mode = true → ∀ s ∈ check_0955e979829f_10.items, accounted check_0955e979829f_10 e s = true) :=
  confirmed_iff check_0955e979829f_10 e
set_option maxRecDepth 4096 in
example : tests check_0955e979829f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十三条（节选）　土地监督检查工作采取以下方式进行：（一）定期、不定期地对监察对象执行和遵守土地法律、法规情况进行全面检查；（二）对特定的监察对象的特定活动进行专项检查；（三）对监察对象活动的全过程进行事先检查、事中检查和事后检查。
连续编号分项核对·列举事项的分项归属
-/
def check_0955e979829f_13 : Rule :=
  ⟨"土地监督检查工作采取以下方式进行：", .candidate, ["定期、不定期地对监察对象执行和遵守土地法律、法规情况进行全面检查", "对特定的监察对象的特定活动进行专项检查", "对监察对象活动的全过程进行事先检查、事中检查和事后检查"]⟩
theorem rule_0955e979829f_13 (e : Evidence) :
    confirmed check_0955e979829f_13 e = true ↔ e.sameCase = true ∧ e.common check_0955e979829f_13.head = .yes ∧
      (∃ s ∈ check_0955e979829f_13.items, matched check_0955e979829f_13 e s = true) ∧
      (requiresAll check_0955e979829f_13.mode = true → ∀ s ∈ check_0955e979829f_13.items, accounted check_0955e979829f_13 e s = true) :=
  confirmed_iff check_0955e979829f_13 e
set_option maxRecDepth 4096 in
example : tests check_0955e979829f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十一条（节选）　县级以上人民政府应当向本级人民代表大会或者其常务委员会报告下列事项：（一）国土空间规划和土地利用年度计划执行情况；（二）耕地保护情况；（三）土地出让收入的收缴和使用情况；（四）被征地农民社会保障费用的筹集、使用和管理情况；（五）本级人民代表大会或者其常务委员会要求报告的土地管理方面的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0cca74435909_61 : Rule :=
  ⟨"县级以上人民政府应当向本级人民代表大会或者其常务委员会报告下列事项：", .candidate, ["国土空间规划和土地利用年度计划执行情况", "耕地保护情况", "土地出让收入的收缴和使用情况", "被征地农民社会保障费用的筹集、使用和管理情况", "本级人民代表大会或者其常务委员会要求报告的土地管理方面的其他事项"]⟩
theorem rule_0cca74435909_61 (e : Evidence) :
    confirmed check_0cca74435909_61 e = true ↔ e.sameCase = true ∧ e.common check_0cca74435909_61.head = .yes ∧
      (∃ s ∈ check_0cca74435909_61.items, matched check_0cca74435909_61 e s = true) ∧
      (requiresAll check_0cca74435909_61.mode = true → ∀ s ∈ check_0cca74435909_61.items, accounted check_0cca74435909_61 e s = true) :=
  confirmed_iff check_0cca74435909_61 e
set_option maxRecDepth 4096 in
example : tests check_0cca74435909_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十四条（节选）　在自治区行政区域内发生重大金融风险事件，影响区域金融稳定或者社会秩序的，相关部门按照以下分工依法做好金融风险防范与处置工作：（一）地方金融监督管理部门按照职责分工开展非法金融机构和非法地方金融组织、非法金融业务活动的风险识别和预警，做好案件性质认定、移送、金融风险防范与处置工作，中央金融管理部门派出机构按照各自职责分工，配合共同打击违法违规金融活动；（二）公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施；（三）市场监督管理部门对涉嫌违法违规开展金融业务的一般登记注册企业加强名称、经营范围和股东的登记管理，依法开展失信行为的联合惩戒；（四）网信、通信管理等部门对涉嫌违法违规开展金融业务的企业，依法采取暂停相关业务、关闭网站等处置措施；（五）人民法院、人民检察院和其他相关行业主管部门按照各自职责做好金融风险防范与处置工作。
连续编号分项核对·列举事项的分项归属
-/
def check_5d3eb1b531dd_34 : Rule :=
  ⟨"在自治区行政区域内发生重大金融风险事件，影响区域金融稳定或者社会秩序的，相关部门按照以下分工依法做好金融风险防范与处置工作：", .candidate, ["地方金融监督管理部门按照职责分工开展非法金融机构和非法地方金融组织、非法金融业务活动的风险识别和预警，做好案件性质认定、移送、金融风险防范与处置工作，中央金融管理部门派出机构按照各自职责分工，配合共同打击违法违规金融活动", "公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施", "市场监督管理部门对涉嫌违法违规开展金融业务的一般登记注册企业加强名称、经营范围和股东的登记管理，依法开展失信行为的联合惩戒", "网信、通信管理等部门对涉嫌违法违规开展金融业务的企业，依法采取暂停相关业务、关闭网站等处置措施", "人民法院、人民检察院和其他相关行业主管部门按照各自职责做好金融风险防范与处置工作"]⟩
theorem rule_5d3eb1b531dd_34 (e : Evidence) :
    confirmed check_5d3eb1b531dd_34 e = true ↔ e.sameCase = true ∧ e.common check_5d3eb1b531dd_34.head = .yes ∧
      (∃ s ∈ check_5d3eb1b531dd_34.items, matched check_5d3eb1b531dd_34 e s = true) ∧
      (requiresAll check_5d3eb1b531dd_34.mode = true → ∀ s ∈ check_5d3eb1b531dd_34.items, accounted check_5d3eb1b531dd_34 e s = true) :=
  confirmed_iff check_5d3eb1b531dd_34 e
set_option maxRecDepth 4096 in
example : tests check_5d3eb1b531dd_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十五条（节选）　城市管理综合执法部门查处下列违法行为，可以采取以下相应措施：（一）发现未取得建设工程规划许可证或者未按照建设工程规划许可证的规定正在进行建设的，责令停止建设后，当事人仍不停止建设的，经建设工程所在地县级以上人民政府责成，采取查封施工现场、强制拆除继续建设部分等措施；（二）对不在指定区域占用公共场所摆摊设点、沿街叫卖，影响交通或者他人生产生活，经责令改正仍拒不改正的，扣押经营的物品和与违法行为有关的工具；（三）对临街店铺跨门槛、窗经营、作业以及摆放广告牌、灯箱或者展示商品、堆放物品的，经责令改正仍拒不改正的，扣押跨范围经营的物品和与违法行为有关的工具；（四）对在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，经责令改正仍拒不改正的，责令车辆不得上路行驶，或者依照有关法律、法规规定扣押运输车辆。
连续编号分项核对·列举事项的分项归属
-/
def check_168518b7c9d2_25 : Rule :=
  ⟨"城市管理综合执法部门查处下列违法行为，可以采取以下相应措施：", .candidate, ["发现未取得建设工程规划许可证或者未按照建设工程规划许可证的规定正在进行建设的，责令停止建设后，当事人仍不停止建设的，经建设工程所在地县级以上人民政府责成，采取查封施工现场、强制拆除继续建设部分等措施", "对不在指定区域占用公共场所摆摊设点、沿街叫卖，影响交通或者他人生产生活，经责令改正仍拒不改正的，扣押经营的物品和与违法行为有关的工具", "对临街店铺跨门槛、窗经营、作业以及摆放广告牌、灯箱或者展示商品、堆放物品的，经责令改正仍拒不改正的，扣押跨范围经营的物品和与违法行为有关的工具", "对在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，经责令改正仍拒不改正的，责令车辆不得上路行驶，或者依照有关法律、法规规定扣押运输车辆"]⟩
theorem rule_168518b7c9d2_25 (e : Evidence) :
    confirmed check_168518b7c9d2_25 e = true ↔ e.sameCase = true ∧ e.common check_168518b7c9d2_25.head = .yes ∧
      (∃ s ∈ check_168518b7c9d2_25.items, matched check_168518b7c9d2_25 e s = true) ∧
      (requiresAll check_168518b7c9d2_25.mode = true → ∀ s ∈ check_168518b7c9d2_25.items, accounted check_168518b7c9d2_25 e s = true) :=
  confirmed_iff check_168518b7c9d2_25 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十条（节选）　对有下列情形之一的违法行为给予行政处罚，城市管理综合执法部门负责人应当集体讨论决定：（一）问题复杂、影响较大；（二）涉及面广、专业性强；（三）处理意见存在较大分歧；（四）其他依法需要进行集体讨论的情形。
连续编号分项核对·择一事由的触发
-/
def check_168518b7c9d2_30 : Rule :=
  ⟨"对有下列情形之一的违法行为给予行政处罚，城市管理综合执法部门负责人应当集体讨论决定：", .reason, ["问题复杂、影响较大", "涉及面广、专业性强", "处理意见存在较大分歧", "其他依法需要进行集体讨论的情形"]⟩
theorem rule_168518b7c9d2_30 (e : Evidence) :
    confirmed check_168518b7c9d2_30 e = true ↔ e.sameCase = true ∧ e.common check_168518b7c9d2_30.head = .yes ∧
      (∃ s ∈ check_168518b7c9d2_30.items, matched check_168518b7c9d2_30 e s = true) ∧
      (requiresAll check_168518b7c9d2_30.mode = true → ∀ s ∈ check_168518b7c9d2_30.items, accounted check_168518b7c9d2_30 e s = true) :=
  confirmed_iff check_168518b7c9d2_30 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十条（节选）　县级以上人民政府应当对具有下列情形的下级人民政府、负有安全生产监督管理职责的部门和生产经营单位主要负责人进行约谈：（一）未履行或者未正确履行安全生产监督管理职责的；（二）未及时排查、报告、治理重大事故隐患的；（三）发生较大以上等级生产安全事故的；（四）安全生产责任制考核不合格的；（五）其他需要约谈的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_5a84430c13b4_50 : Rule :=
  ⟨"县级以上人民政府应当对具有下列情形的下级人民政府、负有安全生产监督管理职责的部门和生产经营单位主要负责人进行约谈：", .candidate, ["未履行或者未正确履行安全生产监督管理职责的", "未及时排查、报告、治理重大事故隐患的", "发生较大以上等级生产安全事故的", "安全生产责任制考核不合格的", "其他需要约谈的情形"]⟩
theorem rule_5a84430c13b4_50 (e : Evidence) :
    confirmed check_5a84430c13b4_50 e = true ↔ e.sameCase = true ∧ e.common check_5a84430c13b4_50.head = .yes ∧
      (∃ s ∈ check_5a84430c13b4_50.items, matched check_5a84430c13b4_50 e s = true) ∧
      (requiresAll check_5a84430c13b4_50.mode = true → ∀ s ∈ check_5a84430c13b4_50.items, accounted check_5a84430c13b4_50 e s = true) :=
  confirmed_iff check_5a84430c13b4_50 e
set_option maxRecDepth 4096 in
example : tests check_5a84430c13b4_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第四条（节选）　代表应当履行下列义务：（一）模范地遵守宪法和法律法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；（三）积极参加统一组织的视察、专题调研、执法检查等履职活动；（四）加强履职学习和调查研究，不断提高执行代表职务的能力；（五）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；（六）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；（七）法律规定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_ffa403c61c12_4 : Rule :=
  ⟨"代表应当履行下列义务：", .duty, ["模范地遵守宪法和法律法规，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施", "按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作", "积极参加统一组织的视察、专题调研、执法检查等履职活动", "加强履职学习和调查研究，不断提高执行代表职务的能力", "与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务", "自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责", "法律规定的其他义务"]⟩
theorem rule_ffa403c61c12_4 (e : Evidence) :
    confirmed check_ffa403c61c12_4 e = true ↔ e.sameCase = true ∧ e.common check_ffa403c61c12_4.head = .yes ∧
      (∃ s ∈ check_ffa403c61c12_4.items, matched check_ffa403c61c12_4 e s = true) ∧
      (requiresAll check_ffa403c61c12_4.mode = true → ∀ s ∈ check_ffa403c61c12_4.items, accounted check_ffa403c61c12_4 e s = true) :=
  confirmed_iff check_ffa403c61c12_4 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十条（节选）　公路改建后原有线路的旧桥和旧公路，符合下列条件之一，并经自治区公路管理机构核准废弃的，不再进行养护和管理：（一）路线较短且无车辆通行的路段；（二）已中断交通且作为弃土场、养护站料场或者已种植农作物的路段；（三）危桥及危涵路段；（四）已不能通行的旧桥；（五）公路改建后已不通行的急弯、陡坡、临崖、临水等危险路段。
连续编号分项核对·择一事由的触发
-/
def check_88f858509487_10 : Rule :=
  ⟨"公路改建后原有线路的旧桥和旧公路，符合下列条件之一，并经自治区公路管理机构核准废弃的，不再进行养护和管理：", .reason, ["路线较短且无车辆通行的路段", "已中断交通且作为弃土场、养护站料场或者已种植农作物的路段", "危桥及危涵路段", "已不能通行的旧桥", "公路改建后已不通行的急弯、陡坡、临崖、临水等危险路段"]⟩
theorem rule_88f858509487_10 (e : Evidence) :
    confirmed check_88f858509487_10 e = true ↔ e.sameCase = true ∧ e.common check_88f858509487_10.head = .yes ∧
      (∃ s ∈ check_88f858509487_10.items, matched check_88f858509487_10 e s = true) ∧
      (requiresAll check_88f858509487_10.mode = true → ∀ s ∈ check_88f858509487_10.items, accounted check_88f858509487_10 e s = true) :=
  confirmed_iff check_88f858509487_10 e
set_option maxRecDepth 4096 in
example : tests check_88f858509487_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十二条（节选）　禁止在公路建筑控制区边界外缘起的下列范围以内，规划和新建镇、开发区、住宅区以及医院、学校、厂矿、集贸市场等建筑群或者集散地：（一）国道、省道不少于50米；（二）县道、乡道不少于20米。
连续编号分项核对·列举禁令的行为命中
-/
def check_88f858509487_12 : Rule :=
  ⟨"禁止在公路建筑控制区边界外缘起的下列范围以内，规划和新建镇、开发区、住宅区以及医院、学校、厂矿、集贸市场等建筑群或者集散地：", .prohibited, ["国道、省道不少于50米", "县道、乡道不少于20米"]⟩
theorem rule_88f858509487_12 (e : Evidence) :
    confirmed check_88f858509487_12 e = true ↔ e.sameCase = true ∧ e.common check_88f858509487_12.head = .yes ∧
      (∃ s ∈ check_88f858509487_12.items, matched check_88f858509487_12 e s = true) ∧
      (requiresAll check_88f858509487_12.mode = true → ∀ s ∈ check_88f858509487_12.items, accounted check_88f858509487_12 e s = true) :=
  confirmed_iff check_88f858509487_12 e
set_option maxRecDepth 4096 in
example : tests check_88f858509487_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十一条（节选）　下列人员按照第十条规定的等级标准，持相应的普通话水平等级证书上岗：（一）学校及其他教育机构的教师；（二）广播电台、电视台的播音员、节目主持人，影视话剧演员；（三）公共服务行业的播音员、解说员、导游员、话务员等特定岗位人员。
连续编号分项核对·列举事项的分项归属
-/
def check_598f5d1b749b_11 : Rule :=
  ⟨"下列人员按照第十条规定的等级标准，持相应的普通话水平等级证书上岗：", .candidate, ["学校及其他教育机构的教师", "广播电台、电视台的播音员、节目主持人，影视话剧演员", "公共服务行业的播音员、解说员、导游员、话务员等特定岗位人员"]⟩
theorem rule_598f5d1b749b_11 (e : Evidence) :
    confirmed check_598f5d1b749b_11 e = true ↔ e.sameCase = true ∧ e.common check_598f5d1b749b_11.head = .yes ∧
      (∃ s ∈ check_598f5d1b749b_11.items, matched check_598f5d1b749b_11 e s = true) ∧
      (requiresAll check_598f5d1b749b_11.mode = true → ∀ s ∈ check_598f5d1b749b_11.items, accounted check_598f5d1b749b_11 e s = true) :=
  confirmed_iff check_598f5d1b749b_11 e
set_option maxRecDepth 4096 in
example : tests check_598f5d1b749b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第九条（节选）　有下列情形之一，不适宜进行招标的项目,可以不招标:（一）涉及国家安全、国家秘密、抢险救灾的；（二）属于利用扶贫资金实行以工代赈需要使用农民工的；（三）需要采用不可替代的专利或者专有技术的；（四）采购人依法能够自行建设、生产或者提供的；（五）已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的；（六）需要向原中标人采购工程、货物或者服务,否则将影响施工或者功能配套要求的；（七）国家规定的其他特殊情形。
连续编号分项核对·择一事由的触发
-/
def check_a840c81e489b_9 : Rule :=
  ⟨"有下列情形之一，不适宜进行招标的项目,可以不招标:", .reason, ["涉及国家安全、国家秘密、抢险救灾的", "属于利用扶贫资金实行以工代赈需要使用农民工的", "需要采用不可替代的专利或者专有技术的", "采购人依法能够自行建设、生产或者提供的", "已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的", "需要向原中标人采购工程、货物或者服务,否则将影响施工或者功能配套要求的", "国家规定的其他特殊情形"]⟩
theorem rule_a840c81e489b_9 (e : Evidence) :
    confirmed check_a840c81e489b_9 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_9.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_9.items, matched check_a840c81e489b_9 e s = true) ∧
      (requiresAll check_a840c81e489b_9.mode = true → ∀ s ∈ check_a840c81e489b_9.items, accounted check_a840c81e489b_9 e s = true) :=
  confirmed_iff check_a840c81e489b_9 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十五条（节选）　有下列情形之一的,不得担任评标委员会成员:(一)投标人或者投标人主要负责人的近亲属;(二)招标项目主管部门或者招标投标行政监督部门的工作人员；(三)与投标人有经济利益关系,可能影响对投标公正评审的人员;(四)在招标投标活动中从事违法行为而受过行政处罚未满三年或者刑事处罚的人员;(五)与投标人有其他利害关系的人。
连续编号分项核对·列举禁令的行为命中
-/
def check_a840c81e489b_25 : Rule :=
  ⟨"有下列情形之一的,不得担任评标委员会成员:", .prohibited, ["投标人或者投标人主要负责人的近亲属", "招标项目主管部门或者招标投标行政监督部门的工作人员", "与投标人有经济利益关系,可能影响对投标公正评审的人员", "在招标投标活动中从事违法行为而受过行政处罚未满三年或者刑事处罚的人员", "与投标人有其他利害关系的人"]⟩
theorem rule_a840c81e489b_25 (e : Evidence) :
    confirmed check_a840c81e489b_25 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_25.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_25.items, matched check_a840c81e489b_25 e s = true) ∧
      (requiresAll check_a840c81e489b_25.mode = true → ∀ s ∈ check_a840c81e489b_25.items, accounted check_a840c81e489b_25 e s = true) :=
  confirmed_iff check_a840c81e489b_25 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十五条（节选）　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：（一）故意不完成教育教学任务给教育教学工作造成损失的；（二）体罚学生，经教育不改的；（三）品行不良、侮辱学生，影响恶劣的。
连续编号分项核对·择一事由的触发
-/
def check_dc5ccb12a94a_35 : Rule :=
  ⟨"教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：", .reason, ["故意不完成教育教学任务给教育教学工作造成损失的", "体罚学生，经教育不改的", "品行不良、侮辱学生，影响恶劣的"]⟩
theorem rule_dc5ccb12a94a_35 (e : Evidence) :
    confirmed check_dc5ccb12a94a_35 e = true ↔ e.sameCase = true ∧ e.common check_dc5ccb12a94a_35.head = .yes ∧
      (∃ s ∈ check_dc5ccb12a94a_35.items, matched check_dc5ccb12a94a_35 e s = true) ∧
      (requiresAll check_dc5ccb12a94a_35.mode = true → ∀ s ∈ check_dc5ccb12a94a_35.items, accounted check_dc5ccb12a94a_35 e s = true) :=
  confirmed_iff check_dc5ccb12a94a_35 e
set_option maxRecDepth 4096 in
example : tests check_dc5ccb12a94a_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十六条（节选）　村民会议可以制定和修改村民自治章程、村规民约，并由村民委员会依照下列程序进行：（一）组织拟定村民自治章程、村规民约草案；（二）将村民自治章程、村规民约草案张榜公布征求意见；（三）村民自治章程、村规民约草案经村党组织研究讨论后提交村民会议讨论并表决；（四）公布村民会议通过的村民自治章程、村规民约；（五）报乡、民族乡、镇的人民政府或者街道办事处备案。
连续编号分项核对·列举事项的分项归属
-/
def check_3eb5c590b56d_26 : Rule :=
  ⟨"村民会议可以制定和修改村民自治章程、村规民约，并由村民委员会依照下列程序进行：", .candidate, ["组织拟定村民自治章程、村规民约草案", "将村民自治章程、村规民约草案张榜公布征求意见", "村民自治章程、村规民约草案经村党组织研究讨论后提交村民会议讨论并表决", "公布村民会议通过的村民自治章程、村规民约", "报乡、民族乡、镇的人民政府或者街道办事处备案"]⟩
theorem rule_3eb5c590b56d_26 (e : Evidence) :
    confirmed check_3eb5c590b56d_26 e = true ↔ e.sameCase = true ∧ e.common check_3eb5c590b56d_26.head = .yes ∧
      (∃ s ∈ check_3eb5c590b56d_26.items, matched check_3eb5c590b56d_26 e s = true) ∧
      (requiresAll check_3eb5c590b56d_26.mode = true → ∀ s ∈ check_3eb5c590b56d_26.items, accounted check_3eb5c590b56d_26 e s = true) :=
  confirmed_iff check_3eb5c590b56d_26 e
set_option maxRecDepth 4096 in
example : tests check_3eb5c590b56d_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十二条（节选）　林地使用权或者森林、林木所有权流转应当遵守下列规定：（一）有依法取得的权属证书；（二）不得将林地改为非林地；（三）遵循平等协商、自愿、有偿的原则；（四）依法签订书面合同；（五）依法办理权属证书变更登记。
连续编号分项核对·列举事项的分项归属
-/
def check_62b6d113b4d1_12 : Rule :=
  ⟨"林地使用权或者森林、林木所有权流转应当遵守下列规定：", .candidate, ["有依法取得的权属证书", "不得将林地改为非林地", "遵循平等协商、自愿、有偿的原则", "依法签订书面合同", "依法办理权属证书变更登记"]⟩
theorem rule_62b6d113b4d1_12 (e : Evidence) :
    confirmed check_62b6d113b4d1_12 e = true ↔ e.sameCase = true ∧ e.common check_62b6d113b4d1_12.head = .yes ∧
      (∃ s ∈ check_62b6d113b4d1_12.items, matched check_62b6d113b4d1_12 e s = true) ∧
      (requiresAll check_62b6d113b4d1_12.mode = true → ∀ s ∈ check_62b6d113b4d1_12.items, accounted check_62b6d113b4d1_12 e s = true) :=
  confirmed_iff check_62b6d113b4d1_12 e
set_option maxRecDepth 4096 in
example : tests check_62b6d113b4d1_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第五条（节选）　县级以上人民政府应当依据水土流失调查结果，将下列水土流失潜在危险较大的区域划定为水土流失重点预防区，并向社会公告：（一）饮用水水源保护区，水源涵养区，江河源头区；（二）自然保护区、风景名胜区、地质公园、森林公园的规划范围，文物保护单位的保护范围；（三）连片面积较大、植被覆盖良好的岩溶区和二十五度以上陡坡地；（四）水土流失潜在危险较大，对区域防洪安全、水资源安全、生态安全或者人类生产生活有重大影响的生态较为脆弱或者敏感的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_02fabbaf05f7_5 : Rule :=
  ⟨"县级以上人民政府应当依据水土流失调查结果，将下列水土流失潜在危险较大的区域划定为水土流失重点预防区，并向社会公告：", .candidate, ["饮用水水源保护区，水源涵养区，江河源头区", "自然保护区、风景名胜区、地质公园、森林公园的规划范围，文物保护单位的保护范围", "连片面积较大、植被覆盖良好的岩溶区和二十五度以上陡坡地", "水土流失潜在危险较大，对区域防洪安全、水资源安全、生态安全或者人类生产生活有重大影响的生态较为脆弱或者敏感的其他区域"]⟩
theorem rule_02fabbaf05f7_5 (e : Evidence) :
    confirmed check_02fabbaf05f7_5 e = true ↔ e.sameCase = true ∧ e.common check_02fabbaf05f7_5.head = .yes ∧
      (∃ s ∈ check_02fabbaf05f7_5.items, matched check_02fabbaf05f7_5 e s = true) ∧
      (requiresAll check_02fabbaf05f7_5.mode = true → ∀ s ∈ check_02fabbaf05f7_5.items, accounted check_02fabbaf05f7_5 e s = true) :=
  confirmed_iff check_02fabbaf05f7_5 e
set_option maxRecDepth 4096 in
example : tests check_02fabbaf05f7_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第六条（节选）　县级以上人民政府应当依据水土流失调查结果，将下列水土流失严重的区域划定为水土流失重点治理区，并向社会公告：（一）石漠化岩溶区；（二）坡耕地和荒山、荒丘、荒滩、荒沟等分布区；（三）花岗岩崩岗区；（四）崩塌、滑坡危险区；（五）泥石流易发区；（六）水土流失严重，造成生态环境恶化、水旱灾害严重的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_02fabbaf05f7_6 : Rule :=
  ⟨"县级以上人民政府应当依据水土流失调查结果，将下列水土流失严重的区域划定为水土流失重点治理区，并向社会公告：", .candidate, ["石漠化岩溶区", "坡耕地和荒山、荒丘、荒滩、荒沟等分布区", "花岗岩崩岗区", "崩塌、滑坡危险区", "泥石流易发区", "水土流失严重，造成生态环境恶化、水旱灾害严重的其他区域"]⟩
theorem rule_02fabbaf05f7_6 (e : Evidence) :
    confirmed check_02fabbaf05f7_6 e = true ↔ e.sameCase = true ∧ e.common check_02fabbaf05f7_6.head = .yes ∧
      (∃ s ∈ check_02fabbaf05f7_6.items, matched check_02fabbaf05f7_6 e s = true) ∧
      (requiresAll check_02fabbaf05f7_6.mode = true → ∀ s ∈ check_02fabbaf05f7_6.items, accounted check_02fabbaf05f7_6 e s = true) :=
  confirmed_iff check_02fabbaf05f7_6 e
set_option maxRecDepth 4096 in
example : tests check_02fabbaf05f7_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十三条（节选）　有下列情形之一的，不得发放捕捞许可证:（一）使用破坏渔业资源、被明令禁止使用的渔具或者捕捞方法进行捕捞；（二）未按国家规定取得渔业船舶登记证书、渔业船舶检验证书；（三）不符合国务院渔业行政主管部门规定的其他条件。
连续编号分项核对·列举禁令的行为命中
-/
def check_c58b2087891c_23 : Rule :=
  ⟨"有下列情形之一的，不得发放捕捞许可证:", .prohibited, ["使用破坏渔业资源、被明令禁止使用的渔具或者捕捞方法进行捕捞", "未按国家规定取得渔业船舶登记证书、渔业船舶检验证书", "不符合国务院渔业行政主管部门规定的其他条件"]⟩
theorem rule_c58b2087891c_23 (e : Evidence) :
    confirmed check_c58b2087891c_23 e = true ↔ e.sameCase = true ∧ e.common check_c58b2087891c_23.head = .yes ∧
      (∃ s ∈ check_c58b2087891c_23.items, matched check_c58b2087891c_23 e s = true) ∧
      (requiresAll check_c58b2087891c_23.mode = true → ∀ s ∈ check_c58b2087891c_23.items, accounted check_c58b2087891c_23 e s = true) :=
  confirmed_iff check_c58b2087891c_23 e
set_option maxRecDepth 4096 in
example : tests check_c58b2087891c_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、有关专业机构应当按照国家有关规定、上级人民政府的要求和下列规定报告突发事件信息：（一）发生特别重大、重大、较大自然灾害、事故灾难、公共卫生事件，或者即将发生和已经发生的社会安全事件，应当立即报告上一级人民政府及其有关主管部门，必要时可以越级上报；（二）可能引发特别重大、重大突发事件的预测、预警信息，应当立即报告上一级人民政府及其有关主管部门；（三）一般突发事件，但事件本身比较重要或者发生在重点地区、特殊时间的，应当立即报告上一级人民政府及其有关主管部门；（四）法定节假日、重要会议和重大活动等特殊时期，实行每日报告制度。
连续编号分项核对·列举事项的分项归属
-/
def check_1f21668d2bba_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、有关专业机构应当按照国家有关规定、上级人民政府的要求和下列规定报告突发事件信息：", .candidate, ["发生特别重大、重大、较大自然灾害、事故灾难、公共卫生事件，或者即将发生和已经发生的社会安全事件，应当立即报告上一级人民政府及其有关主管部门，必要时可以越级上报", "可能引发特别重大、重大突发事件的预测、预警信息，应当立即报告上一级人民政府及其有关主管部门", "一般突发事件，但事件本身比较重要或者发生在重点地区、特殊时间的，应当立即报告上一级人民政府及其有关主管部门", "法定节假日、重要会议和重大活动等特殊时期，实行每日报告制度"]⟩
theorem rule_1f21668d2bba_32 (e : Evidence) :
    confirmed check_1f21668d2bba_32 e = true ↔ e.sameCase = true ∧ e.common check_1f21668d2bba_32.head = .yes ∧
      (∃ s ∈ check_1f21668d2bba_32.items, matched check_1f21668d2bba_32 e s = true) ∧
      (requiresAll check_1f21668d2bba_32.mode = true → ∀ s ∈ check_1f21668d2bba_32.items, accounted check_1f21668d2bba_32 e s = true) :=
  confirmed_iff check_1f21668d2bba_32 e
set_option maxRecDepth 4096 in
example : tests check_1f21668d2bba_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十八条（节选）　县级以上人民政府通过财政补贴、价格调控、税收优惠、政府优先采购等方式，鼓励和支持以下节能活动:（一）加快推行合同能源管理，引导专业化节能服务公司采用合同能源管理方式为用能单位实施节能改造，扶持壮大节能服务产业；（二）推广、使用节能照明器具等节能产品和新能源交通工具；（三）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备；（四）采用新技术、新工艺、新设备、新材料进行节能技术改造；（五）采用热电联产、分布式能源、利用余热余压、洁净煤燃烧技术以及先进的用能监测和控制技术；（六）开发利用沼气、太阳能、生物质能、水能、风能、地热能等可再生能源；（七）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用新型墙体材料、可再生能源等节能建筑材料、节能设备、节能技术和产品；（八）对生产、生活中产生的废弃物进行综合利用；（九）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（十）国家和自治区鼓励和支持的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_42a2ead5104d_28 : Rule :=
  ⟨"县级以上人民政府通过财政补贴、价格调控、税收优惠、政府优先采购等方式，鼓励和支持以下节能活动:", .candidate, ["加快推行合同能源管理，引导专业化节能服务公司采用合同能源管理方式为用能单位实施节能改造，扶持壮大节能服务产业", "推广、使用节能照明器具等节能产品和新能源交通工具", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备", "采用新技术、新工艺、新设备、新材料进行节能技术改造", "采用热电联产、分布式能源、利用余热余压、洁净煤燃烧技术以及先进的用能监测和控制技术", "开发利用沼气、太阳能、生物质能、水能、风能、地热能等可再生能源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用新型墙体材料、可再生能源等节能建筑材料、节能设备、节能技术和产品", "对生产、生活中产生的废弃物进行综合利用", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家和自治区鼓励和支持的其他节能活动"]⟩
theorem rule_42a2ead5104d_28 (e : Evidence) :
    confirmed check_42a2ead5104d_28 e = true ↔ e.sameCase = true ∧ e.common check_42a2ead5104d_28.head = .yes ∧
      (∃ s ∈ check_42a2ead5104d_28.items, matched check_42a2ead5104d_28 e s = true) ∧
      (requiresAll check_42a2ead5104d_28.mode = true → ∀ s ∈ check_42a2ead5104d_28.items, accounted check_42a2ead5104d_28 e s = true) :=
  confirmed_iff check_42a2ead5104d_28 e
set_option maxRecDepth 4096 in
example : tests check_42a2ead5104d_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十一条（节选）　在重点保护区域内，禁止下列行为：（一）烧山开垦、烧炭；（二）在干流以及主要支流和源头水源涵养林区开垦、打井、取土、采砂和采石;（三）狩猎、剥树皮或者违反规定用火；（四）其他破坏植被、景观的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_43f787d9297f_51 : Rule :=
  ⟨"在重点保护区域内，禁止下列行为：", .prohibited, ["烧山开垦、烧炭", "在干流以及主要支流和源头水源涵养林区开垦、打井、取土、采砂和采石", "狩猎、剥树皮或者违反规定用火", "其他破坏植被、景观的行为"]⟩
theorem rule_43f787d9297f_51 (e : Evidence) :
    confirmed check_43f787d9297f_51 e = true ↔ e.sameCase = true ∧ e.common check_43f787d9297f_51.head = .yes ∧
      (∃ s ∈ check_43f787d9297f_51.items, matched check_43f787d9297f_51 e s = true) ∧
      (requiresAll check_43f787d9297f_51.mode = true → ∀ s ∈ check_43f787d9297f_51.items, accounted check_43f787d9297f_51 e s = true) :=
  confirmed_iff check_43f787d9297f_51 e
set_option maxRecDepth 4096 in
example : tests check_43f787d9297f_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十五条（节选）　平陆运河运营单位应当按照国家和自治区的规定，公布下列通航条件信息，并及时更新：（一）通航建筑物概况、运行条件与相关技术标准、开放时间、调度规则；（二）跨河桥梁位置、通航净高和桥区航道的宽度；（三）禁止通行的船舶种类、主尺度；（四）禁止运输的货物种类；（五）通航管制，停航、复航安排；（六）通航建筑物运行突发事件应急预案；（七）航道图和航道水文信息；（八）法律、法规规定公布的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_f953ef1d4022_15 : Rule :=
  ⟨"平陆运河运营单位应当按照国家和自治区的规定，公布下列通航条件信息，并及时更新：", .candidate, ["通航建筑物概况、运行条件与相关技术标准、开放时间、调度规则", "跨河桥梁位置、通航净高和桥区航道的宽度", "禁止通行的船舶种类、主尺度", "禁止运输的货物种类", "通航管制，停航、复航安排", "通航建筑物运行突发事件应急预案", "航道图和航道水文信息", "法律、法规规定公布的其他信息"]⟩
theorem rule_f953ef1d4022_15 (e : Evidence) :
    confirmed check_f953ef1d4022_15 e = true ↔ e.sameCase = true ∧ e.common check_f953ef1d4022_15.head = .yes ∧
      (∃ s ∈ check_f953ef1d4022_15.items, matched check_f953ef1d4022_15 e s = true) ∧
      (requiresAll check_f953ef1d4022_15.mode = true → ∀ s ∈ check_f953ef1d4022_15.items, accounted check_f953ef1d4022_15 e s = true) :=
  confirmed_iff check_f953ef1d4022_15 e
set_option maxRecDepth 4096 in
example : tests check_f953ef1d4022_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十二条（节选）　建设单位违反本条例规定，有下列行为之一的，责令改正，可处以五千元以上三万元以下的罚款：（一）不按规定进行工程勘察设计项目招标投标的；（二）工程项目未经过工程勘察设计就进行施工的；（三）擅自修改工程勘察设计文件的。
连续编号分项核对·择一事由的触发
-/
def check_992dd5d68951_32 : Rule :=
  ⟨"建设单位违反本条例规定，有下列行为之一的，责令改正，可处以五千元以上三万元以下的罚款：", .reason, ["不按规定进行工程勘察设计项目招标投标的", "工程项目未经过工程勘察设计就进行施工的", "擅自修改工程勘察设计文件的"]⟩
theorem rule_992dd5d68951_32 (e : Evidence) :
    confirmed check_992dd5d68951_32 e = true ↔ e.sameCase = true ∧ e.common check_992dd5d68951_32.head = .yes ∧
      (∃ s ∈ check_992dd5d68951_32.items, matched check_992dd5d68951_32 e s = true) ∧
      (requiresAll check_992dd5d68951_32.mode = true → ∀ s ∈ check_992dd5d68951_32.items, accounted check_992dd5d68951_32 e s = true) :=
  confirmed_iff check_992dd5d68951_32 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第七条（节选）　建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构，按照下列规定实施建设工程质量监督管理：（一）受理业主办理建设工程质量监督手续；（二）自业主办理完工程质量监督手续之日起7日内，制定工程质量监督工作方案，指定负责该项目的质量监督工程师，并将质量监督工作方案通知业主、勘察、设计、施工、监理单位；（三）核查施工现场工程建设各方主体及有关人员的资质或者资格，检查勘察、设计、施工、监理单位的质量保证体系和质量责任制落实情况，检查有关质量文件、技术资料是否齐全并符合规定；（四）按照质量监督工作方案，对建设工程地基基础、主体结构和其它涉及结构安全的关键部位进行现场实地抽查，对用于工程的主要建筑材料、构配件的质量进行抽查，对地基基础分部、主体结构分部工程和其它涉及结构安全的分部工程的质量验收进行监督；（五）监督业主组织的工程竣工验收的组织形式、验收程序以及在验收过程中提供的有关资料和形成的质量评定文件是否符合有关规定，实体质量是否存在严重缺陷，工程质量的检验评定是否符合国家验收标准；（六）对预制建筑构件和商品混凝土的质量进行监督；（七）受委托的建设工程质量监督机构应当在工程竣工验收后的7日内，向委托方报送建设工程质量监督报告。
连续编号分项核对·列举事项的分项归属
-/
def check_e8d6f1c2289c_7 : Rule :=
  ⟨"建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构，按照下列规定实施建设工程质量监督管理：", .candidate, ["受理业主办理建设工程质量监督手续", "自业主办理完工程质量监督手续之日起7日内，制定工程质量监督工作方案，指定负责该项目的质量监督工程师，并将质量监督工作方案通知业主、勘察、设计、施工、监理单位", "核查施工现场工程建设各方主体及有关人员的资质或者资格，检查勘察、设计、施工、监理单位的质量保证体系和质量责任制落实情况，检查有关质量文件、技术资料是否齐全并符合规定", "按照质量监督工作方案，对建设工程地基基础、主体结构和其它涉及结构安全的关键部位进行现场实地抽查，对用于工程的主要建筑材料、构配件的质量进行抽查，对地基基础分部、主体结构分部工程和其它涉及结构安全的分部工程的质量验收进行监督", "监督业主组织的工程竣工验收的组织形式、验收程序以及在验收过程中提供的有关资料和形成的质量评定文件是否符合有关规定，实体质量是否存在严重缺陷，工程质量的检验评定是否符合国家验收标准", "对预制建筑构件和商品混凝土的质量进行监督", "受委托的建设工程质量监督机构应当在工程竣工验收后的7日内，向委托方报送建设工程质量监督报告"]⟩
theorem rule_e8d6f1c2289c_7 (e : Evidence) :
    confirmed check_e8d6f1c2289c_7 e = true ↔ e.sameCase = true ∧ e.common check_e8d6f1c2289c_7.head = .yes ∧
      (∃ s ∈ check_e8d6f1c2289c_7.items, matched check_e8d6f1c2289c_7 e s = true) ∧
      (requiresAll check_e8d6f1c2289c_7.mode = true → ∀ s ∈ check_e8d6f1c2289c_7.items, accounted check_e8d6f1c2289c_7 e s = true) :=
  confirmed_iff check_e8d6f1c2289c_7 e
set_option maxRecDepth 4096 in
example : tests check_e8d6f1c2289c_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第五条（节选）　征兵办公室履行下列职责：（一）宣传、贯彻征兵工作法律法规和政策；（二）制定、实施征兵工作方案、计划；（三）指导开展兵员预征预储工作；（四）组织实施体格检查、政治考核、役前教育、审定新兵、交接运输、接收退回新兵等工作；（五）开展新兵入营后跟踪回访，协助有关部门落实抚恤优待等政策；（六）组织落实廉洁征兵规定，接待和处理征兵信访；（七）总结分析征兵工作情况，提出加强和改进征兵工作意见建议；（八）承办其他征兵工作事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e77a4d17dba5_5 : Rule :=
  ⟨"征兵办公室履行下列职责：", .role, ["宣传、贯彻征兵工作法律法规和政策", "制定、实施征兵工作方案、计划", "指导开展兵员预征预储工作", "组织实施体格检查、政治考核、役前教育、审定新兵、交接运输、接收退回新兵等工作", "开展新兵入营后跟踪回访，协助有关部门落实抚恤优待等政策", "组织落实廉洁征兵规定，接待和处理征兵信访", "总结分析征兵工作情况，提出加强和改进征兵工作意见建议", "承办其他征兵工作事项"]⟩
theorem rule_e77a4d17dba5_5 (e : Evidence) :
    confirmed check_e77a4d17dba5_5 e = true ↔ e.sameCase = true ∧ e.common check_e77a4d17dba5_5.head = .yes ∧
      (∃ s ∈ check_e77a4d17dba5_5.items, matched check_e77a4d17dba5_5 e s = true) ∧
      (requiresAll check_e77a4d17dba5_5.mode = true → ∀ s ∈ check_e77a4d17dba5_5.items, accounted check_e77a4d17dba5_5 e s = true) :=
  confirmed_iff check_e77a4d17dba5_5 e
set_option maxRecDepth 4096 in
example : tests check_e77a4d17dba5_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十八条（节选）　志愿服务组织应当履行下列职责：（一）建立健全志愿服务工作制度；（二）依照章程和宗旨制定志愿服务工作计划并组织实施志愿服务活动；（三）发布志愿服务信息；（四）开展志愿者的招募、注册、培训、安全教育、监督管理、考核评价、适度激励嘉许等，建立和完善志愿服务档案；（五）依法筹集、使用和管理志愿服务工作和志愿服务活动的经费、物资，并定期公开，接受有关部门和捐赠者、资助者、志愿者以及社会的监督；（六）尊重志愿者的人格尊严和意愿，根据其时间、能力等条件，安排从事相应的志愿服务活动；（七）维护志愿者的合法权益，为志愿者参加志愿服务活动提供相关的知识信息、技能培训和安全教育、卫生、医疗等必要条件和保障；（八）在志愿服务信息系统如实记录志愿者个人基本信息，以及志愿服务项目、内容、时间、培训、表彰奖励、考核评价等情况的信息，按照统一的信息数据标准录入志愿服务信息系统，根据志愿者申请，无偿、如实、及时出具志愿服务记录证明；（九）组织开展志愿服务的宣传、合作与交流、调查研究活动；（十）法律、法规和志愿服务组织章程规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_36cb7aec25a5_18 : Rule :=
  ⟨"志愿服务组织应当履行下列职责：", .role, ["建立健全志愿服务工作制度", "依照章程和宗旨制定志愿服务工作计划并组织实施志愿服务活动", "发布志愿服务信息", "开展志愿者的招募、注册、培训、安全教育、监督管理、考核评价、适度激励嘉许等，建立和完善志愿服务档案", "依法筹集、使用和管理志愿服务工作和志愿服务活动的经费、物资，并定期公开，接受有关部门和捐赠者、资助者、志愿者以及社会的监督", "尊重志愿者的人格尊严和意愿，根据其时间、能力等条件，安排从事相应的志愿服务活动", "维护志愿者的合法权益，为志愿者参加志愿服务活动提供相关的知识信息、技能培训和安全教育、卫生、医疗等必要条件和保障", "在志愿服务信息系统如实记录志愿者个人基本信息，以及志愿服务项目、内容、时间、培训、表彰奖励、考核评价等情况的信息，按照统一的信息数据标准录入志愿服务信息系统，根据志愿者申请，无偿、如实、及时出具志愿服务记录证明", "组织开展志愿服务的宣传、合作与交流、调查研究活动", "法律、法规和志愿服务组织章程规定的其他职责"]⟩
theorem rule_36cb7aec25a5_18 (e : Evidence) :
    confirmed check_36cb7aec25a5_18 e = true ↔ e.sameCase = true ∧ e.common check_36cb7aec25a5_18.head = .yes ∧
      (∃ s ∈ check_36cb7aec25a5_18.items, matched check_36cb7aec25a5_18 e s = true) ∧
      (requiresAll check_36cb7aec25a5_18.mode = true → ∀ s ∈ check_36cb7aec25a5_18.items, accounted check_36cb7aec25a5_18 e s = true) :=
  confirmed_iff check_36cb7aec25a5_18 e
set_option maxRecDepth 4096 in
example : tests check_36cb7aec25a5_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十四条（节选）　国家工作人员在扶贫开发工作中有下列行为之一的，依法给予处分，构成犯罪的，依法追究刑事责任：(一)在扶贫开发工作中滥用职权、玩忽职守、徇私舞弊的；(二)滞留、截留、挪用、侵占或者套取扶贫开发资金的；(三)干扰、阻碍扶贫开发工作的监督检查或者弄虚作假、隐瞒事实真相的；(四)其他不依法履行或者不依法正确履行扶贫开发工作职责，对扶贫开发工作造成不良影响的。
连续编号分项核对·择一事由的触发
-/
def check_cc06983fe49c_64 : Rule :=
  ⟨"国家工作人员在扶贫开发工作中有下列行为之一的，依法给予处分，构成犯罪的，依法追究刑事责任：", .reason, ["在扶贫开发工作中滥用职权、玩忽职守、徇私舞弊的", "滞留、截留、挪用、侵占或者套取扶贫开发资金的", "干扰、阻碍扶贫开发工作的监督检查或者弄虚作假、隐瞒事实真相的", "其他不依法履行或者不依法正确履行扶贫开发工作职责，对扶贫开发工作造成不良影响的"]⟩
theorem rule_cc06983fe49c_64 (e : Evidence) :
    confirmed check_cc06983fe49c_64 e = true ↔ e.sameCase = true ∧ e.common check_cc06983fe49c_64.head = .yes ∧
      (∃ s ∈ check_cc06983fe49c_64.items, matched check_cc06983fe49c_64 e s = true) ∧
      (requiresAll check_cc06983fe49c_64.mode = true → ∀ s ∈ check_cc06983fe49c_64.items, accounted check_cc06983fe49c_64 e s = true) :=
  confirmed_iff check_cc06983fe49c_64 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_64 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十七条（节选）　科技无形资产包括：（一）专利权、专有技术和其他科技成果权；（二）技术秘密和技术信誉；（三）科学书刊著作权；（四）计算机软件、科技管理系统；（五）法律、法规规定或者国际惯例承认的其他科技无形资产。
连续编号分项核对·列举事项的分项归属
-/
def check_c787f8783220_17 : Rule :=
  ⟨"科技无形资产包括：", .candidate, ["专利权、专有技术和其他科技成果权", "技术秘密和技术信誉", "科学书刊著作权", "计算机软件、科技管理系统", "法律、法规规定或者国际惯例承认的其他科技无形资产"]⟩
theorem rule_c787f8783220_17 (e : Evidence) :
    confirmed check_c787f8783220_17 e = true ↔ e.sameCase = true ∧ e.common check_c787f8783220_17.head = .yes ∧
      (∃ s ∈ check_c787f8783220_17.items, matched check_c787f8783220_17 e s = true) ∧
      (requiresAll check_c787f8783220_17.mode = true → ∀ s ∈ check_c787f8783220_17.items, accounted check_c787f8783220_17 e s = true) :=
  confirmed_iff check_c787f8783220_17 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十九条（节选）　发生轻度干旱和中度干旱，县级以上人民政府防汛抗旱指挥机构应当按照抗旱预案的规定启动以下应急响应措施：（一）启用应急备用水源或者应急打井、挖泉，兴建蓄水池、水窖、水柜等；（二）设置临时抽水泵站，开挖输水渠道或者临时在江河沟渠内截水，以及通过管网连通补水；（三）使用再生水、海水等非常规水源，组织实施人工增雨；（四）组织向人畜饮水困难地区送水；（五）有利于缓解旱情的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3c0ff846b905_19 : Rule :=
  ⟨"发生轻度干旱和中度干旱，县级以上人民政府防汛抗旱指挥机构应当按照抗旱预案的规定启动以下应急响应措施：", .candidate, ["启用应急备用水源或者应急打井、挖泉，兴建蓄水池、水窖、水柜等", "设置临时抽水泵站，开挖输水渠道或者临时在江河沟渠内截水，以及通过管网连通补水", "使用再生水、海水等非常规水源，组织实施人工增雨", "组织向人畜饮水困难地区送水", "有利于缓解旱情的其他措施"]⟩
theorem rule_3c0ff846b905_19 (e : Evidence) :
    confirmed check_3c0ff846b905_19 e = true ↔ e.sameCase = true ∧ e.common check_3c0ff846b905_19.head = .yes ∧
      (∃ s ∈ check_3c0ff846b905_19.items, matched check_3c0ff846b905_19 e s = true) ∧
      (requiresAll check_3c0ff846b905_19.mode = true → ∀ s ∈ check_3c0ff846b905_19.items, accounted check_3c0ff846b905_19 e s = true) :=
  confirmed_iff check_3c0ff846b905_19 e
set_option maxRecDepth 4096 in
example : tests check_3c0ff846b905_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十条（节选）　发生严重干旱和特大干旱，采取本条例第十九条规定的措施仍不足以应对时，县级以上人民政府除采取国家规定的应急响应措施外，还可以采取与干旱可能造成的危害程度和范围相适应的下列措施：（一）在保证水工程设施安全的前提下，适量取用水库死库容水量；（二）实行临时阶梯水价；（三）暂停建设项目新增取水许可审批；（四）限制市政环境用水。
连续编号分项核对·列举事项的分项归属
-/
def check_3c0ff846b905_20 : Rule :=
  ⟨"发生严重干旱和特大干旱，采取本条例第十九条规定的措施仍不足以应对时，县级以上人民政府除采取国家规定的应急响应措施外，还可以采取与干旱可能造成的危害程度和范围相适应的下列措施：", .candidate, ["在保证水工程设施安全的前提下，适量取用水库死库容水量", "实行临时阶梯水价", "暂停建设项目新增取水许可审批", "限制市政环境用水"]⟩
theorem rule_3c0ff846b905_20 (e : Evidence) :
    confirmed check_3c0ff846b905_20 e = true ↔ e.sameCase = true ∧ e.common check_3c0ff846b905_20.head = .yes ∧
      (∃ s ∈ check_3c0ff846b905_20.items, matched check_3c0ff846b905_20 e s = true) ∧
      (requiresAll check_3c0ff846b905_20.mode = true → ∀ s ∈ check_3c0ff846b905_20.items, accounted check_3c0ff846b905_20 e s = true) :=
  confirmed_iff check_3c0ff846b905_20 e
set_option maxRecDepth 4096 in
example : tests check_3c0ff846b905_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十五条（节选）　违反本办法规定，有下列行为之一的，由县级以上财政、审计部门依法予以警告，收缴非法取得的收据，有违法所得的，没收违法所得，可以并处违法所得百分之十以上百分之二十以下的罚款：（一）收取行政事业性收费、政府性基金（资金、附加）、集资，接受捐赠、赞助以及进行罚没，未使用本办法规定的收据，或者使用法定收据非法收费的；（二）涂改、撕毁、转让、转借、代开、买卖、拆本、擅自销毁收据或者遗失收据未及时报告的；（三）使用收费收据超出规定的项目、范围，标准的。
连续编号分项核对·择一事由的触发
-/
def check_a4b86dedb239_25 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由县级以上财政、审计部门依法予以警告，收缴非法取得的收据，有违法所得的，没收违法所得，可以并处违法所得百分之十以上百分之二十以下的罚款：", .reason, ["收取行政事业性收费、政府性基金（资金、附加）、集资，接受捐赠、赞助以及进行罚没，未使用本办法规定的收据，或者使用法定收据非法收费的", "涂改、撕毁、转让、转借、代开、买卖、拆本、擅自销毁收据或者遗失收据未及时报告的", "使用收费收据超出规定的项目、范围，标准的"]⟩
theorem rule_a4b86dedb239_25 (e : Evidence) :
    confirmed check_a4b86dedb239_25 e = true ↔ e.sameCase = true ∧ e.common check_a4b86dedb239_25.head = .yes ∧
      (∃ s ∈ check_a4b86dedb239_25.items, matched check_a4b86dedb239_25 e s = true) ∧
      (requiresAll check_a4b86dedb239_25.mode = true → ∀ s ∈ check_a4b86dedb239_25.items, accounted check_a4b86dedb239_25 e s = true) :=
  confirmed_iff check_a4b86dedb239_25 e
set_option maxRecDepth 4096 in
example : tests check_a4b86dedb239_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十八条（节选）　公民应当文明驾驶，自觉遵守下列规定：（一）驾驶机动车发现发生交通事故、尚无他人救援处理时，应当立即拨打报警电话，主动提供帮助；（二）主动让行执行紧急任务的消防车、救护车、工程救险车、警车和其他有紧急情况的车辆，不占用应急车道；（三）驾驶机动车和非机动车时不以手持方式使用电话，不观看视频；（四）驾驶机动车和非机动车按照规定避让行人，不随意穿插、变道加塞，不追逐竞驶，不故意占道阻拦其他车辆正常通行；（五）低速通过积水路段，防止积水溅起、妨碍他人；（六）停放机动车和非机动车规范有序，服从管理；（七）不向车外抛撒物品；（八）出租车驾驶员不拒载、不绕路；（九）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_641e3d33b94c_18 : Rule :=
  ⟨"公民应当文明驾驶，自觉遵守下列规定：", .duty, ["驾驶机动车发现发生交通事故、尚无他人救援处理时，应当立即拨打报警电话，主动提供帮助", "主动让行执行紧急任务的消防车、救护车、工程救险车、警车和其他有紧急情况的车辆，不占用应急车道", "驾驶机动车和非机动车时不以手持方式使用电话，不观看视频", "驾驶机动车和非机动车按照规定避让行人，不随意穿插、变道加塞，不追逐竞驶，不故意占道阻拦其他车辆正常通行", "低速通过积水路段，防止积水溅起、妨碍他人", "停放机动车和非机动车规范有序，服从管理", "不向车外抛撒物品", "出租车驾驶员不拒载、不绕路", "法律、法规的其他规定"]⟩
theorem rule_641e3d33b94c_18 (e : Evidence) :
    confirmed check_641e3d33b94c_18 e = true ↔ e.sameCase = true ∧ e.common check_641e3d33b94c_18.head = .yes ∧
      (∃ s ∈ check_641e3d33b94c_18.items, matched check_641e3d33b94c_18 e s = true) ∧
      (requiresAll check_641e3d33b94c_18.mode = true → ∀ s ∈ check_641e3d33b94c_18.items, accounted check_641e3d33b94c_18 e s = true) :=
  confirmed_iff check_641e3d33b94c_18 e
set_option maxRecDepth 4096 in
example : tests check_641e3d33b94c_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第八条（节选）　旅游者享有下列权利：（一）知悉相关旅游产品和服务的内容、标准、价格、注意事项等信息；（二）自主选择旅游产品、服务和旅游经营者；（三）拒绝旅游经营者的强制交易行为；（四）要求旅游经营者按照合同约定提供旅游产品和服务、获取相关合同文本以及旅游过程中相关的发票等支付凭证；（五）人格尊严、民族风俗习惯和宗教信仰得到尊重；（六）人身、财产遇有危险时，请求救助和保护；（七）人身、财产受到侵害的，依法获得赔偿；（八）法律、法规规定和旅游合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_568236a136d9_8 : Rule :=
  ⟨"旅游者享有下列权利：", .candidate, ["知悉相关旅游产品和服务的内容、标准、价格、注意事项等信息", "自主选择旅游产品、服务和旅游经营者", "拒绝旅游经营者的强制交易行为", "要求旅游经营者按照合同约定提供旅游产品和服务、获取相关合同文本以及旅游过程中相关的发票等支付凭证", "人格尊严、民族风俗习惯和宗教信仰得到尊重", "人身、财产遇有危险时，请求救助和保护", "人身、财产受到侵害的，依法获得赔偿", "法律、法规规定和旅游合同约定的其他权利"]⟩
theorem rule_568236a136d9_8 (e : Evidence) :
    confirmed check_568236a136d9_8 e = true ↔ e.sameCase = true ∧ e.common check_568236a136d9_8.head = .yes ∧
      (∃ s ∈ check_568236a136d9_8.items, matched check_568236a136d9_8 e s = true) ∧
      (requiresAll check_568236a136d9_8.mode = true → ∀ s ∈ check_568236a136d9_8.items, accounted check_568236a136d9_8 e s = true) :=
  confirmed_iff check_568236a136d9_8 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十条（节选）　具有下列条件之一者，各级人民政府或者林业主管部门应当给予表扬或者奖励：（一）保护、管理和发展自然资源成绩显著的；（二）开展科学研究，探索合理利用自然资源途径和生物资源自然演变规律，成绩显著的；（三）同破坏自然资源的违法行为作斗争有功的；（四）其他对自然保护区保护工作有显著成绩或者重大贡献的。
连续编号分项核对·择一事由的触发
-/
def check_ad12079c27ff_20 : Rule :=
  ⟨"具有下列条件之一者，各级人民政府或者林业主管部门应当给予表扬或者奖励：", .reason, ["保护、管理和发展自然资源成绩显著的", "开展科学研究，探索合理利用自然资源途径和生物资源自然演变规律，成绩显著的", "同破坏自然资源的违法行为作斗争有功的", "其他对自然保护区保护工作有显著成绩或者重大贡献的"]⟩
theorem rule_ad12079c27ff_20 (e : Evidence) :
    confirmed check_ad12079c27ff_20 e = true ↔ e.sameCase = true ∧ e.common check_ad12079c27ff_20.head = .yes ∧
      (∃ s ∈ check_ad12079c27ff_20.items, matched check_ad12079c27ff_20 e s = true) ∧
      (requiresAll check_ad12079c27ff_20.mode = true → ∀ s ∈ check_ad12079c27ff_20.items, accounted check_ad12079c27ff_20 e s = true) :=
  confirmed_iff check_ad12079c27ff_20 e
set_option maxRecDepth 4096 in
example : tests check_ad12079c27ff_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第八条（节选）　火葬区的公民死亡后，除下列情形之外，应当实行火化：（一）国家规定允许土葬的少数民族公民死亡后，应当在当地人民政府划定的区域内土葬；（二）宗教教职人员死亡后，在遵守国家有关规定的前提下，可以按照宗教习俗安置、处理遗体；允许土葬的少数民族公民和宗教教职人员以及土葬区公民死亡，自愿实行火化的，他人不得干涉；在火葬区内，除国家规定允许土葬的以外，严禁将公民的遗体土葬，禁止将公民遗体运出火葬区；任何单位和个人不得为违法土葬提供运送等服务活动，不得唆使、胁迫死者亲属违法土葬。
连续编号分项核对·列举事项的分项归属
-/
def check_357a4e09601b_8 : Rule :=
  ⟨"火葬区的公民死亡后，除下列情形之外，应当实行火化：", .candidate, ["国家规定允许土葬的少数民族公民死亡后，应当在当地人民政府划定的区域内土葬", "宗教教职人员死亡后，在遵守国家有关规定的前提下，可以按照宗教习俗安置、处理遗体；允许土葬的少数民族公民和宗教教职人员以及土葬区公民死亡，自愿实行火化的，他人不得干涉；在火葬区内，除国家规定允许土葬的以外，严禁将公民的遗体土葬，禁止将公民遗体运出火葬区；任何单位和个人不得为违法土葬提供运送等服务活动，不得唆使、胁迫死者亲属违法土葬"]⟩
theorem rule_357a4e09601b_8 (e : Evidence) :
    confirmed check_357a4e09601b_8 e = true ↔ e.sameCase = true ∧ e.common check_357a4e09601b_8.head = .yes ∧
      (∃ s ∈ check_357a4e09601b_8.items, matched check_357a4e09601b_8 e s = true) ∧
      (requiresAll check_357a4e09601b_8.mode = true → ∀ s ∈ check_357a4e09601b_8.items, accounted check_357a4e09601b_8 e s = true) :=
  confirmed_iff check_357a4e09601b_8 e
set_option maxRecDepth 4096 in
example : tests check_357a4e09601b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十九条（节选）　雷电防护装置检测不得有下列弄虚作假行为：（一）未经实地检测出具检测报告；（二）伪造、变造原始检测数据、记录、仪器设备信息，或者未按照规定采用原始检测数据、记录；（三）伪造检测单位公章、检测专用章，或者伪造技术负责人、授权签字人、检测人员签名、签发时间；（四）报告签字检测人员与现场检测人员不一致；（五）减少、遗漏或者变更应当检测的项目，或者改变关键检测条件；（六）法律、法规规定的其他弄虚作假行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_9f0c7729a1d4_19 : Rule :=
  ⟨"雷电防护装置检测不得有下列弄虚作假行为：", .prohibited, ["未经实地检测出具检测报告", "伪造、变造原始检测数据、记录、仪器设备信息，或者未按照规定采用原始检测数据、记录", "伪造检测单位公章、检测专用章，或者伪造技术负责人、授权签字人、检测人员签名、签发时间", "报告签字检测人员与现场检测人员不一致", "减少、遗漏或者变更应当检测的项目，或者改变关键检测条件", "法律、法规规定的其他弄虚作假行为"]⟩
theorem rule_9f0c7729a1d4_19 (e : Evidence) :
    confirmed check_9f0c7729a1d4_19 e = true ↔ e.sameCase = true ∧ e.common check_9f0c7729a1d4_19.head = .yes ∧
      (∃ s ∈ check_9f0c7729a1d4_19.items, matched check_9f0c7729a1d4_19 e s = true) ∧
      (requiresAll check_9f0c7729a1d4_19.mode = true → ∀ s ∈ check_9f0c7729a1d4_19.items, accounted check_9f0c7729a1d4_19 e s = true) :=
  confirmed_iff check_9f0c7729a1d4_19 e
set_option maxRecDepth 4096 in
example : tests check_9f0c7729a1d4_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十一条（节选）　水文监测环境保护范围根据以下标准划定：（一）西江、浔江、黔江、柳江、郁江、桂江、南流江的监测河段的保护范围以水文测站基本水尺断面的上、下游各1000米为界，两岸为历史最高洪水位以下的河槽区域；其他河流以基本水尺断面的上、下游各500米为界，两岸为历史最高洪水位以下的河槽区域；（二）沿海潮位站的保护范围为基本水尺周围200米；（三）水文监测场地的保护范围为监测设施周围10米及监测场所周围15米。
连续编号分项核对·列举事项的分项归属
-/
def check_11b53b821def_31 : Rule :=
  ⟨"水文监测环境保护范围根据以下标准划定：", .candidate, ["西江、浔江、黔江、柳江、郁江、桂江、南流江的监测河段的保护范围以水文测站基本水尺断面的上、下游各1000米为界，两岸为历史最高洪水位以下的河槽区域；其他河流以基本水尺断面的上、下游各500米为界，两岸为历史最高洪水位以下的河槽区域", "沿海潮位站的保护范围为基本水尺周围200米", "水文监测场地的保护范围为监测设施周围10米及监测场所周围15米"]⟩
theorem rule_11b53b821def_31 (e : Evidence) :
    confirmed check_11b53b821def_31 e = true ↔ e.sameCase = true ∧ e.common check_11b53b821def_31.head = .yes ∧
      (∃ s ∈ check_11b53b821def_31.items, matched check_11b53b821def_31 e s = true) ∧
      (requiresAll check_11b53b821def_31.mode = true → ∀ s ∈ check_11b53b821def_31.items, accounted check_11b53b821def_31 e s = true) :=
  confirmed_iff check_11b53b821def_31 e
set_option maxRecDepth 4096 in
example : tests check_11b53b821def_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十一条（节选）　下列区域为禁采区:（一）河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围;（二）河道顶冲段、险工、险段;（三）桥梁、码头、浮桥、渡口、过河电缆、管道、隧道等工程及其附属设施的安全保护范围;（四）饮用水水源保护区;（五）自然保护区、风景名胜区、森林公园、湿地公园以及红树林生长区域;（六）国际界河以及安全事故多发区域;（七）法律法规规定禁止采砂的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_ef0837f3a3ad_11 : Rule :=
  ⟨"下列区域为禁采区:", .candidate, ["河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围", "河道顶冲段、险工、险段", "桥梁、码头、浮桥、渡口、过河电缆、管道、隧道等工程及其附属设施的安全保护范围", "饮用水水源保护区", "自然保护区、风景名胜区、森林公园、湿地公园以及红树林生长区域", "国际界河以及安全事故多发区域", "法律法规规定禁止采砂的其他区域"]⟩
theorem rule_ef0837f3a3ad_11 (e : Evidence) :
    confirmed check_ef0837f3a3ad_11 e = true ↔ e.sameCase = true ∧ e.common check_ef0837f3a3ad_11.head = .yes ∧
      (∃ s ∈ check_ef0837f3a3ad_11.items, matched check_ef0837f3a3ad_11 e s = true) ∧
      (requiresAll check_ef0837f3a3ad_11.mode = true → ∀ s ∈ check_ef0837f3a3ad_11.items, accounted check_ef0837f3a3ad_11 e s = true) :=
  confirmed_iff check_ef0837f3a3ad_11 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四十一条（节选）　水行政主管部门或者其他有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分:（一）不执行已经批准的河道采砂规划、擅自修改河道采砂规划或者违反河道采砂规划批准采砂;（二）不按照规定审批发放河道采砂许可证或者其他批准文件;（三）不履行河道采砂管理和监督检查职责，造成河道采砂秩序混乱或者发生重大责任事故;（四）不按照规定的项目、范围和标准征收河道砂石开采权出让费;（五）截留、挪用河道砂石开采权出让费;（六）其他在河道采砂管理中玩忽职守、滥用职权、徇私舞弊的行为。
连续编号分项核对·择一事由的触发
-/
def check_ef0837f3a3ad_41 : Rule :=
  ⟨"水行政主管部门或者其他有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分:", .reason, ["不执行已经批准的河道采砂规划、擅自修改河道采砂规划或者违反河道采砂规划批准采砂", "不按照规定审批发放河道采砂许可证或者其他批准文件", "不履行河道采砂管理和监督检查职责，造成河道采砂秩序混乱或者发生重大责任事故", "不按照规定的项目、范围和标准征收河道砂石开采权出让费", "截留、挪用河道砂石开采权出让费", "其他在河道采砂管理中玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_ef0837f3a3ad_41 (e : Evidence) :
    confirmed check_ef0837f3a3ad_41 e = true ↔ e.sameCase = true ∧ e.common check_ef0837f3a3ad_41.head = .yes ∧
      (∃ s ∈ check_ef0837f3a3ad_41.items, matched check_ef0837f3a3ad_41 e s = true) ∧
      (requiresAll check_ef0837f3a3ad_41.mode = true → ∀ s ∈ check_ef0837f3a3ad_41.items, accounted check_ef0837f3a3ad_41 e s = true) :=
  confirmed_iff check_ef0837f3a3ad_41 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第七条（节选）　编制海洋功能区划除遵循《中华人民共和国海域使用管理法》规定的原则外，应当根据当地经济社会发展水平以及海洋环境保护要求，重点明确下列内容：（一）按照海域的区位、资源和环境等自然属性，明确海域功能；（二）确定渔业养殖海域最低保有面积，以及渔业资源增殖区和重要渔业品种养护区；（三）确定生态保护海域最低保有面积和填海、围海规模，划定可围填区、限制围填区和禁止围填区；（四）明确红树林、珊瑚礁、海草床、滨海湿地、海湾、入海河口、重要渔业水域等具有典型性、代表性的海洋生态系统，以及珍稀、濒危海洋生物的天然集中分布区，具有重要经济价值的海洋生物生存区域以及有重大科学文化价值的海洋自然历史遗迹和自然景观的保护措施。
连续编号分项核对·列举事项的分项归属
-/
def check_ed6d36e39005_7 : Rule :=
  ⟨"编制海洋功能区划除遵循《中华人民共和国海域使用管理法》规定的原则外，应当根据当地经济社会发展水平以及海洋环境保护要求，重点明确下列内容：", .candidate, ["按照海域的区位、资源和环境等自然属性，明确海域功能", "确定渔业养殖海域最低保有面积，以及渔业资源增殖区和重要渔业品种养护区", "确定生态保护海域最低保有面积和填海、围海规模，划定可围填区、限制围填区和禁止围填区", "明确红树林、珊瑚礁、海草床、滨海湿地、海湾、入海河口、重要渔业水域等具有典型性、代表性的海洋生态系统，以及珍稀、濒危海洋生物的天然集中分布区，具有重要经济价值的海洋生物生存区域以及有重大科学文化价值的海洋自然历史遗迹和自然景观的保护措施"]⟩
theorem rule_ed6d36e39005_7 (e : Evidence) :
    confirmed check_ed6d36e39005_7 e = true ↔ e.sameCase = true ∧ e.common check_ed6d36e39005_7.head = .yes ∧
      (∃ s ∈ check_ed6d36e39005_7.items, matched check_ed6d36e39005_7 e s = true) ∧
      (requiresAll check_ed6d36e39005_7.mode = true → ∀ s ∈ check_ed6d36e39005_7.items, accounted check_ed6d36e39005_7 e s = true) :=
  confirmed_iff check_ed6d36e39005_7 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十七条（节选）　自治区人民政府审批下列项目用海：（一）填海五十公顷以下的项目用海；（二）围海五十公顷以上一百公顷以下的项目用海；（三）自治区重大建设项目用海。
连续编号分项核对·列举事项的分项归属
-/
def check_ed6d36e39005_17 : Rule :=
  ⟨"自治区人民政府审批下列项目用海：", .candidate, ["填海五十公顷以下的项目用海", "围海五十公顷以上一百公顷以下的项目用海", "自治区重大建设项目用海"]⟩
theorem rule_ed6d36e39005_17 (e : Evidence) :
    confirmed check_ed6d36e39005_17 e = true ↔ e.sameCase = true ∧ e.common check_ed6d36e39005_17.head = .yes ∧
      (∃ s ∈ check_ed6d36e39005_17.items, matched check_ed6d36e39005_17 e s = true) ∧
      (requiresAll check_ed6d36e39005_17.mode = true → ∀ s ∈ check_ed6d36e39005_17.items, accounted check_ed6d36e39005_17 e s = true) :=
  confirmed_iff check_ed6d36e39005_17 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十九条（节选）　市场监督管理部门和其他有关行政部门在依法保护消费者合法权益时，可以行使下列职权：（一）向有关单位和人员调查、了解与涉嫌侵害消费者合法权益经营行为有关的情况；（二）进入涉嫌侵害消费者合法权益的场所实施检查；（三）查阅、复制与涉嫌侵害消费者合法权益有关的合同、票据、账簿以及其他资料；（四）对涉嫌侵害消费者合法权益的商品或者服务依法进行抽样检验；（五）对有根据认为危害消费者人身、财产安全的有严重缺陷的商品，依照有关法律、行政法规予以查封、扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_806d2f66e240_49 : Rule :=
  ⟨"市场监督管理部门和其他有关行政部门在依法保护消费者合法权益时，可以行使下列职权：", .candidate, ["向有关单位和人员调查、了解与涉嫌侵害消费者合法权益经营行为有关的情况", "进入涉嫌侵害消费者合法权益的场所实施检查", "查阅、复制与涉嫌侵害消费者合法权益有关的合同、票据、账簿以及其他资料", "对涉嫌侵害消费者合法权益的商品或者服务依法进行抽样检验", "对有根据认为危害消费者人身、财产安全的有严重缺陷的商品，依照有关法律、行政法规予以查封、扣押"]⟩
theorem rule_806d2f66e240_49 (e : Evidence) :
    confirmed check_806d2f66e240_49 e = true ↔ e.sameCase = true ∧ e.common check_806d2f66e240_49.head = .yes ∧
      (∃ s ∈ check_806d2f66e240_49.items, matched check_806d2f66e240_49 e s = true) ∧
      (requiresAll check_806d2f66e240_49.mode = true → ∀ s ∈ check_806d2f66e240_49.items, accounted check_806d2f66e240_49 e s = true) :=
  confirmed_iff check_806d2f66e240_49 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十一条（节选）　在漓江流域生态环境保护范围内禁止下列行为：（一）在漓江源头自然保护区砍伐、捕捞、狩猎、放牧、采药、剥树皮、烧炭、违反规定用火；（二）在漓江源头自然保护区开矿、采石、挖砂、取土、烧山开垦、山体开采；（三）非法采伐水源涵养林、水土保持林、护岸林、风景林和珍贵林木，侵占林地或者擅自改变林地用途；（四）在重点保护区域违反规定移植树木；（五）在幼林地、特种用途林地和封山育林区砍柴、放牧。
连续编号分项核对·列举禁令的行为命中
-/
def check_7f50d9566151_21 : Rule :=
  ⟨"在漓江流域生态环境保护范围内禁止下列行为：", .prohibited, ["在漓江源头自然保护区砍伐、捕捞、狩猎、放牧、采药、剥树皮、烧炭、违反规定用火", "在漓江源头自然保护区开矿、采石、挖砂、取土、烧山开垦、山体开采", "非法采伐水源涵养林、水土保持林、护岸林、风景林和珍贵林木，侵占林地或者擅自改变林地用途", "在重点保护区域违反规定移植树木", "在幼林地、特种用途林地和封山育林区砍柴、放牧"]⟩
theorem rule_7f50d9566151_21 (e : Evidence) :
    confirmed check_7f50d9566151_21 e = true ↔ e.sameCase = true ∧ e.common check_7f50d9566151_21.head = .yes ∧
      (∃ s ∈ check_7f50d9566151_21.items, matched check_7f50d9566151_21 e s = true) ∧
      (requiresAll check_7f50d9566151_21.mode = true → ∀ s ∈ check_7f50d9566151_21.items, accounted check_7f50d9566151_21 e s = true) :=
  confirmed_iff check_7f50d9566151_21 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十三条（节选）　漓江流域市、县人民政府应当采取下列措施，保护地下水资源：（一）在地下水超采地区，严格控制开采地下水；在地下水严重超采地区，依法划定地下水禁止开采或者限制开采区；（二）在城市供水管网到达的范围，限期关闭自备水井；（三）改造城市生活饮用水和工业用水供水管网，制定并逐步实施工业用水、生态环境建设用水和河道生态用水等使用地表水的方案。
连续编号分项核对·逐项要求的履行记录
-/
def check_7f50d9566151_23 : Rule :=
  ⟨"漓江流域市、县人民政府应当采取下列措施，保护地下水资源：", .duty, ["在地下水超采地区，严格控制开采地下水；在地下水严重超采地区，依法划定地下水禁止开采或者限制开采区", "在城市供水管网到达的范围，限期关闭自备水井", "改造城市生活饮用水和工业用水供水管网，制定并逐步实施工业用水、生态环境建设用水和河道生态用水等使用地表水的方案"]⟩
theorem rule_7f50d9566151_23 (e : Evidence) :
    confirmed check_7f50d9566151_23 e = true ↔ e.sameCase = true ∧ e.common check_7f50d9566151_23.head = .yes ∧
      (∃ s ∈ check_7f50d9566151_23.items, matched check_7f50d9566151_23 e s = true) ∧
      (requiresAll check_7f50d9566151_23.mode = true → ∀ s ∈ check_7f50d9566151_23.items, accounted check_7f50d9566151_23 e s = true) :=
  confirmed_iff check_7f50d9566151_23 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十三条（节选）　烟草制品的运输按照下列规定办理：（一）运输依法没收的走私烟草制品，必须持有国务院烟草专卖行政主管部门核发的准运证，跨省运输国内生产的烟草制品，必须持有国务院烟草专卖行政主管部门或者自治区烟草专卖行政主管部门核发的准运证；（二）跨省运输外国烟草制品必须持有国务院烟草专卖行政主管部门核发的准运证，在本自治区行政区域内运输外国烟草制品必须持有自治区烟草专卖行政主管部门核发的准运证；（三）在本自治区行政区域内运输国内生产的复烤烟叶，必须持有自治区烟草专卖行政主管部门核发的准运证；（四）在本自治区行政区域内跨市、县运输烟草制品，必须持有自治区烟草专卖行政主管部门或者其授权机构签发的烟草制品准运证或者有效供货发票；（五）经营烟草制品零售业务的单位和个人，在规定的经营区域内运输烟草制品，必须持有当地烟草制品批发企业出具的有效供货发票。
连续编号分项核对·列举事项的分项归属
-/
def check_4d61dcf6cbba_23 : Rule :=
  ⟨"烟草制品的运输按照下列规定办理：", .candidate, ["运输依法没收的走私烟草制品，必须持有国务院烟草专卖行政主管部门核发的准运证，跨省运输国内生产的烟草制品，必须持有国务院烟草专卖行政主管部门或者自治区烟草专卖行政主管部门核发的准运证", "跨省运输外国烟草制品必须持有国务院烟草专卖行政主管部门核发的准运证，在本自治区行政区域内运输外国烟草制品必须持有自治区烟草专卖行政主管部门核发的准运证", "在本自治区行政区域内运输国内生产的复烤烟叶，必须持有自治区烟草专卖行政主管部门核发的准运证", "在本自治区行政区域内跨市、县运输烟草制品，必须持有自治区烟草专卖行政主管部门或者其授权机构签发的烟草制品准运证或者有效供货发票", "经营烟草制品零售业务的单位和个人，在规定的经营区域内运输烟草制品，必须持有当地烟草制品批发企业出具的有效供货发票"]⟩
theorem rule_4d61dcf6cbba_23 (e : Evidence) :
    confirmed check_4d61dcf6cbba_23 e = true ↔ e.sameCase = true ∧ e.common check_4d61dcf6cbba_23.head = .yes ∧
      (∃ s ∈ check_4d61dcf6cbba_23.items, matched check_4d61dcf6cbba_23 e s = true) ∧
      (requiresAll check_4d61dcf6cbba_23.mode = true → ∀ s ∈ check_4d61dcf6cbba_23.items, accounted check_4d61dcf6cbba_23 e s = true) :=
  confirmed_iff check_4d61dcf6cbba_23 e
set_option maxRecDepth 4096 in
example : tests check_4d61dcf6cbba_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十一条（节选）　公共场所设置的吸烟区，应当符合下列规定：（一）避开行人必经的通道；（二）设置吸烟区标志、引导标志，并在吸烟区设置吸烟危害健康的警示标志；（三）放置收集烟灰、烟蒂等废弃物的器具；（四）符合消防安全要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_ffdad61ffdf1_41 : Rule :=
  ⟨"公共场所设置的吸烟区，应当符合下列规定：", .duty, ["避开行人必经的通道", "设置吸烟区标志、引导标志，并在吸烟区设置吸烟危害健康的警示标志", "放置收集烟灰、烟蒂等废弃物的器具", "符合消防安全要求"]⟩
theorem rule_ffdad61ffdf1_41 (e : Evidence) :
    confirmed check_ffdad61ffdf1_41 e = true ↔ e.sameCase = true ∧ e.common check_ffdad61ffdf1_41.head = .yes ∧
      (∃ s ∈ check_ffdad61ffdf1_41.items, matched check_ffdad61ffdf1_41 e s = true) ∧
      (requiresAll check_ffdad61ffdf1_41.mode = true → ∀ s ∈ check_ffdad61ffdf1_41.items, accounted check_ffdad61ffdf1_41 e s = true) :=
  confirmed_iff check_ffdad61ffdf1_41 e
set_option maxRecDepth 4096 in
example : tests check_ffdad61ffdf1_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守临时管理规约、管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序、消防安全、环境卫生的维护和应对突发事件等方面的制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家和自治区有关规定交纳物业专项维修资金；（五）按照物业服务合同约定支付物业费；（六）履行其承担的房屋使用安全责任；（七）配合物业服务人实施物业管理，向物业服务人、业主委员会提供联系地址、通讯方式；（八）法律、法规规定的其他义务。
连续编号分项核对·列举事项的分项归属
-/
def check_d2c63f5fc350_10 : Rule :=
  ⟨"业主在物业管理活动中，履行下列义务：", .candidate, ["遵守临时管理规约、管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序、消防安全、环境卫生的维护和应对突发事件等方面的制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家和自治区有关规定交纳物业专项维修资金", "按照物业服务合同约定支付物业费", "履行其承担的房屋使用安全责任", "配合物业服务人实施物业管理，向物业服务人、业主委员会提供联系地址、通讯方式", "法律、法规规定的其他义务"]⟩
theorem rule_d2c63f5fc350_10 (e : Evidence) :
    confirmed check_d2c63f5fc350_10 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_10.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_10.items, matched check_d2c63f5fc350_10 e s = true) ∧
      (requiresAll check_d2c63f5fc350_10.mode = true → ∀ s ∈ check_d2c63f5fc350_10.items, accounted check_d2c63f5fc350_10 e s = true) :=
  confirmed_iff check_d2c63f5fc350_10 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十一条（节选）　业主委员会委员应当是本物业管理区域内的业主并符合下列条件：（一）具有完全民事行为能力；（二）遵守国家有关法律、法规；（三）遵守业主大会议事规则、管理规约，模范履行业主义务；（四）具有一定的组织能力和必要的工作时间，热心公益事业，责任心强，公正廉洁。
连续编号分项核对·逐项要求的履行记录
-/
def check_d2c63f5fc350_31 : Rule :=
  ⟨"业主委员会委员应当是本物业管理区域内的业主并符合下列条件：", .duty, ["具有完全民事行为能力", "遵守国家有关法律、法规", "遵守业主大会议事规则、管理规约，模范履行业主义务", "具有一定的组织能力和必要的工作时间，热心公益事业，责任心强，公正廉洁"]⟩
theorem rule_d2c63f5fc350_31 (e : Evidence) :
    confirmed check_d2c63f5fc350_31 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_31.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_31.items, matched check_d2c63f5fc350_31 e s = true) ∧
      (requiresAll check_d2c63f5fc350_31.mode = true → ∀ s ∈ check_d2c63f5fc350_31.items, accounted check_d2c63f5fc350_31 e s = true) :=
  confirmed_iff check_d2c63f5fc350_31 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十九条（节选）　建设单位有下列行为之一的，由物业所在地的县级以上人民政府住房城乡建设主管部门予以处罚：（一）违反本条例第十三条第二款和第三款规定，不申请划分物业管理区域或者不按照规定公示物业管理区域的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；（二）违反本条例第十五条规定，逾期未将物业管理区域符合业主大会成立条件的情况书面报告物业所在地的街道办事处或者乡镇人民政府的，责令限期改正，可以处一万元以上十万元以下罚款；（三）违反本条例第十八条规定，未按照要求交纳首次业主大会会议筹备经费的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；（四）违反本条例第四十六条规定，未进行物业承接查验的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；（五）违反本条例第四十九条第一款规定，不履行保修义务或者拖延履行保修义务的，责令改正，处十万元以上二十万元以下罚款，并对在保修期限内因质量缺陷造成的损失承担赔偿责任；（六）违反本条例第八十条第三款规定，未首先满足业主的需要，将车位、车库出售给本物业管理区域内业主外的单位或者个人的，责令限期改正，按每个违法出售车位、车库处五万元以上十五万元以下罚款；（七）违反本条例第八十条第三款规定，以只售不租为由拒绝向业主或者物业使用人出租尚未出售的车位、车库的，责令限期改正；逾期未改正的，处十万元以上五十万元以下罚款；（八）违反本条例第八十条第四款规定，将尚未出售的车位、车库出租给本物业管理区域内业主外的单位或者个人的，责令限期改正，按每个违法出租车位、车库处五千元以上一万元以下罚款；逾期未改正的，按每个违法出租车位、车库处每月一千元罚款。
连续编号分项核对·择一事由的触发
-/
def check_d2c63f5fc350_99 : Rule :=
  ⟨"建设单位有下列行为之一的，由物业所在地的县级以上人民政府住房城乡建设主管部门予以处罚：", .reason, ["违反本条例第十三条第二款和第三款规定，不申请划分物业管理区域或者不按照规定公示物业管理区域的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款", "违反本条例第十五条规定，逾期未将物业管理区域符合业主大会成立条件的情况书面报告物业所在地的街道办事处或者乡镇人民政府的，责令限期改正，可以处一万元以上十万元以下罚款", "违反本条例第十八条规定，未按照要求交纳首次业主大会会议筹备经费的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款", "违反本条例第四十六条规定，未进行物业承接查验的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款", "违反本条例第四十九条第一款规定，不履行保修义务或者拖延履行保修义务的，责令改正，处十万元以上二十万元以下罚款，并对在保修期限内因质量缺陷造成的损失承担赔偿责任", "违反本条例第八十条第三款规定，未首先满足业主的需要，将车位、车库出售给本物业管理区域内业主外的单位或者个人的，责令限期改正，按每个违法出售车位、车库处五万元以上十五万元以下罚款", "违反本条例第八十条第三款规定，以只售不租为由拒绝向业主或者物业使用人出租尚未出售的车位、车库的，责令限期改正；逾期未改正的，处十万元以上五十万元以下罚款", "违反本条例第八十条第四款规定，将尚未出售的车位、车库出租给本物业管理区域内业主外的单位或者个人的，责令限期改正，按每个违法出租车位、车库处五千元以上一万元以下罚款；逾期未改正的，按每个违法出租车位、车库处每月一千元罚款"]⟩
theorem rule_d2c63f5fc350_99 (e : Evidence) :
    confirmed check_d2c63f5fc350_99 e = true ↔ e.sameCase = true ∧ e.common check_d2c63f5fc350_99.head = .yes ∧
      (∃ s ∈ check_d2c63f5fc350_99.items, matched check_d2c63f5fc350_99 e s = true) ∧
      (requiresAll check_d2c63f5fc350_99.mode = true → ∀ s ∈ check_d2c63f5fc350_99.items, accounted check_d2c63f5fc350_99 e s = true) :=
  confirmed_iff check_d2c63f5fc350_99 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_99 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二条（节选）　下列特种行业治安管理适用本条例：（一）旅馆业；（二）典当业；（三）公章刻制业；（四）印刷业；（五）废旧金属收购业；（六）报废机动车回收拆解业；（七）开锁业；（八）寄卖业；（九）二手机动车交易业；（十）法律、法规规定的其他特种行业。
连续编号分项核对·列举事项的分项归属
-/
def check_a57812cb04a6_2 : Rule :=
  ⟨"下列特种行业治安管理适用本条例：", .candidate, ["旅馆业", "典当业", "公章刻制业", "印刷业", "废旧金属收购业", "报废机动车回收拆解业", "开锁业", "寄卖业", "二手机动车交易业", "法律、法规规定的其他特种行业"]⟩
theorem rule_a57812cb04a6_2 (e : Evidence) :
    confirmed check_a57812cb04a6_2 e = true ↔ e.sameCase = true ∧ e.common check_a57812cb04a6_2.head = .yes ∧
      (∃ s ∈ check_a57812cb04a6_2.items, matched check_a57812cb04a6_2 e s = true) ∧
      (requiresAll check_a57812cb04a6_2.mode = true → ∀ s ∈ check_a57812cb04a6_2.items, accounted check_a57812cb04a6_2 e s = true) :=
  confirmed_iff check_a57812cb04a6_2 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十一条（节选）　从事开锁业经营活动应当遵守下列规定：（一）经营者需在聘用从业人员后七日内将从业人员的相关个人信息报送所在地县级人民政府公安机关备案；（二）上门开启房锁前确认委托人身份，有邻居、物业管理人员或者社区、居（村）民委员会工作人员当场证明，不能确认的应当拒绝；发现有违法犯罪嫌疑的，立即向公安机关报告；（三）开启汽车锁具的，核对委托人拥有汽车所有权或者使用权的有关证件；不能提供证明的，在公安机关派员见证下可以开锁；（四）填写自治区人民政府公安机关统一样式的开锁服务记录单，并由委托人、见证人、开锁技术人员分别签名确认并记录联系方式，开锁服务记录单至少保存三个月；（五）对委托人的身份和财产信息予以保密；（六）禁止向未经公安机关备案的开锁从业人员出售、出借专用开锁工具或者传授开锁技术。
连续编号分项核对·逐项要求的履行记录
-/
def check_a57812cb04a6_21 : Rule :=
  ⟨"从事开锁业经营活动应当遵守下列规定：", .duty, ["经营者需在聘用从业人员后七日内将从业人员的相关个人信息报送所在地县级人民政府公安机关备案", "上门开启房锁前确认委托人身份，有邻居、物业管理人员或者社区、居（村）民委员会工作人员当场证明，不能确认的应当拒绝；发现有违法犯罪嫌疑的，立即向公安机关报告", "开启汽车锁具的，核对委托人拥有汽车所有权或者使用权的有关证件；不能提供证明的，在公安机关派员见证下可以开锁", "填写自治区人民政府公安机关统一样式的开锁服务记录单，并由委托人、见证人、开锁技术人员分别签名确认并记录联系方式，开锁服务记录单至少保存三个月", "对委托人的身份和财产信息予以保密", "禁止向未经公安机关备案的开锁从业人员出售、出借专用开锁工具或者传授开锁技术"]⟩
theorem rule_a57812cb04a6_21 (e : Evidence) :
    confirmed check_a57812cb04a6_21 e = true ↔ e.sameCase = true ∧ e.common check_a57812cb04a6_21.head = .yes ∧
      (∃ s ∈ check_a57812cb04a6_21.items, matched check_a57812cb04a6_21 e s = true) ∧
      (requiresAll check_a57812cb04a6_21.mode = true → ∀ s ∈ check_a57812cb04a6_21.items, accounted check_a57812cb04a6_21 e s = true) :=
  confirmed_iff check_a57812cb04a6_21 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十三条（节选）　县级以上人民政府生态环境主管部门和其他负有环境保护监督管理职责的部门应当定期公布以下信息:（一）违反环境保护法律法规规定的企事业单位和其他生产经营者的名单；（二）污染严重的企业事业单位和其他生产经营者名单；（三）发生重大、特大突发环境事件的企业事业单位和其他生产经营者名单；（四）拒不执行已生效的环境行政处罚决定的企业事业单位和其他生产经营者名单。
连续编号分项核对·列举事项的分项归属
-/
def check_bb557d6e4999_53 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有环境保护监督管理职责的部门应当定期公布以下信息:", .candidate, ["违反环境保护法律法规规定的企事业单位和其他生产经营者的名单", "污染严重的企业事业单位和其他生产经营者名单", "发生重大、特大突发环境事件的企业事业单位和其他生产经营者名单", "拒不执行已生效的环境行政处罚决定的企业事业单位和其他生产经营者名单"]⟩
theorem rule_bb557d6e4999_53 (e : Evidence) :
    confirmed check_bb557d6e4999_53 e = true ↔ e.sameCase = true ∧ e.common check_bb557d6e4999_53.head = .yes ∧
      (∃ s ∈ check_bb557d6e4999_53.items, matched check_bb557d6e4999_53 e s = true) ∧
      (requiresAll check_bb557d6e4999_53.mode = true → ∀ s ∈ check_bb557d6e4999_53.items, accounted check_bb557d6e4999_53 e s = true) :=
  confirmed_iff check_bb557d6e4999_53 e
set_option maxRecDepth 4096 in
example : tests check_bb557d6e4999_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第四十五条（节选）　县级以上人民政府应当加强生态文化基础设施建设，鼓励、支持、引导将下列场所建设成为生态文明教育的载体：（一）图书馆、博物馆、展览馆、文化馆、艺术馆、科教馆；（二）世界遗产、国家公园、自然保护区、自然公园；（三）其他适于开展生态文明教育的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_d8d4949f1a9a_45 : Rule :=
  ⟨"县级以上人民政府应当加强生态文化基础设施建设，鼓励、支持、引导将下列场所建设成为生态文明教育的载体：", .candidate, ["图书馆、博物馆、展览馆、文化馆、艺术馆、科教馆", "世界遗产、国家公园、自然保护区、自然公园", "其他适于开展生态文明教育的场所"]⟩
theorem rule_d8d4949f1a9a_45 (e : Evidence) :
    confirmed check_d8d4949f1a9a_45 e = true ↔ e.sameCase = true ∧ e.common check_d8d4949f1a9a_45.head = .yes ∧
      (∃ s ∈ check_d8d4949f1a9a_45.items, matched check_d8d4949f1a9a_45 e s = true) ∧
      (requiresAll check_d8d4949f1a9a_45.mode = true → ∀ s ∈ check_d8d4949f1a9a_45.items, accounted check_d8d4949f1a9a_45 e s = true) :=
  confirmed_iff check_d8d4949f1a9a_45 e
set_option maxRecDepth 4096 in
example : tests check_d8d4949f1a9a_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十四条（节选）　检验、检测机构在从事电梯检验、检测活动时，应当遵守下列规定：（一）确保其从事检验、检测活动的人员具有国家规定的资格；（二）检验、检测、安全评估活动符合相关规定要求；（三）在规定期限内出具检验、检测报告或者安全评估报告，并对出具的报告负责；（四）对检验、检测、安全评估活动中知悉的商业秘密负有保密义务；（五）检验、检测、安全评估活动中发现电梯存在事故隐患的，应当书面告知使用管理单位；属于严重事故隐患的，应当书面告知使用管理单位暂停使用电梯，及时采取相应措施，并向电梯所在地特种设备安全监督管理部门报告；（六）告知使用管理单位按期申请检验，对逾期未申请检验的，应当及时报告电梯所在地特种设备安全监督管理部门；（七）在检验活动中，对电梯生产、使用管理单位执行法律法规标准规定、落实安全责任的相关工作质量情况进行核查；（八）将监督检验、定期检验结果报送电梯所在地特种设备安全监督管理部门。
连续编号分项核对·逐项要求的履行记录
-/
def check_aa9480b84d91_34 : Rule :=
  ⟨"检验、检测机构在从事电梯检验、检测活动时，应当遵守下列规定：", .duty, ["确保其从事检验、检测活动的人员具有国家规定的资格", "检验、检测、安全评估活动符合相关规定要求", "在规定期限内出具检验、检测报告或者安全评估报告，并对出具的报告负责", "对检验、检测、安全评估活动中知悉的商业秘密负有保密义务", "检验、检测、安全评估活动中发现电梯存在事故隐患的，应当书面告知使用管理单位；属于严重事故隐患的，应当书面告知使用管理单位暂停使用电梯，及时采取相应措施，并向电梯所在地特种设备安全监督管理部门报告", "告知使用管理单位按期申请检验，对逾期未申请检验的，应当及时报告电梯所在地特种设备安全监督管理部门", "在检验活动中，对电梯生产、使用管理单位执行法律法规标准规定、落实安全责任的相关工作质量情况进行核查", "将监督检验、定期检验结果报送电梯所在地特种设备安全监督管理部门"]⟩
theorem rule_aa9480b84d91_34 (e : Evidence) :
    confirmed check_aa9480b84d91_34 e = true ↔ e.sameCase = true ∧ e.common check_aa9480b84d91_34.head = .yes ∧
      (∃ s ∈ check_aa9480b84d91_34.items, matched check_aa9480b84d91_34 e s = true) ∧
      (requiresAll check_aa9480b84d91_34.mode = true → ∀ s ∈ check_aa9480b84d91_34.items, accounted check_aa9480b84d91_34 e s = true) :=
  confirmed_iff check_aa9480b84d91_34 e
set_option maxRecDepth 4096 in
example : tests check_aa9480b84d91_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十六条（节选）　地质矿产主管部门对违反矿产资源法律、法规的行为进行检查时，有权采取下列措施：（一）按照规定程序询问违法的行为人、利害关系人、证明人，制作询问笔录，并要求提供证明材料；（二）进入违法勘查、开采的现场进行勘测；（三）查阅、复制与违法行为有关的合同、发票、账单及其他资料。
连续编号分项核对·列举事项的分项归属
-/
def check_965f39e06827_36 : Rule :=
  ⟨"地质矿产主管部门对违反矿产资源法律、法规的行为进行检查时，有权采取下列措施：", .candidate, ["按照规定程序询问违法的行为人、利害关系人、证明人，制作询问笔录，并要求提供证明材料", "进入违法勘查、开采的现场进行勘测", "查阅、复制与违法行为有关的合同、发票、账单及其他资料"]⟩
theorem rule_965f39e06827_36 (e : Evidence) :
    confirmed check_965f39e06827_36 e = true ↔ e.sameCase = true ∧ e.common check_965f39e06827_36.head = .yes ∧
      (∃ s ∈ check_965f39e06827_36.items, matched check_965f39e06827_36 e s = true) ∧
      (requiresAll check_965f39e06827_36.mode = true → ∀ s ∈ check_965f39e06827_36.items, accounted check_965f39e06827_36 e s = true) :=
  confirmed_iff check_965f39e06827_36 e
set_option maxRecDepth 4096 in
example : tests check_965f39e06827_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十条（节选）　纳入公共信用信息补充目录的失信信息应当限制在下列范围：（一）行政处罚、行政强制、行政裁决等行政行为中反映信用主体违法失信的信息；（二）在信用承诺中虚假承诺或者不履行承诺的信息；（三）提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息；（四）违反诚信执业相关规范造成不良影响的信息；（五）拒不履行生效法律文书确定义务的信息；（六）地方性法规规定的其他失信行为的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_c7b050c547da_20 : Rule :=
  ⟨"纳入公共信用信息补充目录的失信信息应当限制在下列范围：", .candidate, ["行政处罚、行政强制、行政裁决等行政行为中反映信用主体违法失信的信息", "在信用承诺中虚假承诺或者不履行承诺的信息", "提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息", "违反诚信执业相关规范造成不良影响的信息", "拒不履行生效法律文书确定义务的信息", "地方性法规规定的其他失信行为的信息"]⟩
theorem rule_c7b050c547da_20 (e : Evidence) :
    confirmed check_c7b050c547da_20 e = true ↔ e.sameCase = true ∧ e.common check_c7b050c547da_20.head = .yes ∧
      (∃ s ∈ check_c7b050c547da_20.items, matched check_c7b050c547da_20 e s = true) ∧
      (requiresAll check_c7b050c547da_20.mode = true → ∀ s ∈ check_c7b050c547da_20.items, accounted check_c7b050c547da_20 e s = true) :=
  confirmed_iff check_c7b050c547da_20 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十条（节选）　自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构、公共信用信息提供单位、市场信用信息采集单位等应当履行下列信息安全管理义务：（一）建立健全信息安全管理制度和应急处理机制，确定责任人员；（二）建立健全信息查询制度规范，明确本单位工作人员的查询权限和程序；（三）建立健全信息管理安全措施和保密审查制度；（四）遵守国家和自治区有关信息安全的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_c7b050c547da_30 : Rule :=
  ⟨"自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构、公共信用信息提供单位、市场信用信息采集单位等应当履行下列信息安全管理义务：", .duty, ["建立健全信息安全管理制度和应急处理机制，确定责任人员", "建立健全信息查询制度规范，明确本单位工作人员的查询权限和程序", "建立健全信息管理安全措施和保密审查制度", "遵守国家和自治区有关信息安全的其他规定"]⟩
theorem rule_c7b050c547da_30 (e : Evidence) :
    confirmed check_c7b050c547da_30 e = true ↔ e.sameCase = true ∧ e.common check_c7b050c547da_30.head = .yes ∧
      (∃ s ∈ check_c7b050c547da_30.items, matched check_c7b050c547da_30 e s = true) ∧
      (requiresAll check_c7b050c547da_30.mode = true → ∀ s ∈ check_c7b050c547da_30.items, accounted check_c7b050c547da_30 e s = true) :=
  confirmed_iff check_c7b050c547da_30 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第七十三条（节选）　本条例下列用语的含义：（一）本条例所称信用服务机构，是指依法设立，向社会提供信用信息产品和信用管理咨询服务的单位；（二）本条例所称信用报告，是指由自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构或者信用服务机构出具的信用主体当前信用状况的分析报告；（三）本条例所称信用记录，是指能够客观反映信用主体信用状况的行为信息；（四）本条例所称信用档案，是指信用记录和信用评价等信用信息的集合。
连续编号分项核对·列举事项的分项归属
-/
def check_c7b050c547da_73 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["本条例所称信用服务机构，是指依法设立，向社会提供信用信息产品和信用管理咨询服务的单位", "本条例所称信用报告，是指由自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构或者信用服务机构出具的信用主体当前信用状况的分析报告", "本条例所称信用记录，是指能够客观反映信用主体信用状况的行为信息", "本条例所称信用档案，是指信用记录和信用评价等信用信息的集合"]⟩
theorem rule_c7b050c547da_73 (e : Evidence) :
    confirmed check_c7b050c547da_73 e = true ↔ e.sameCase = true ∧ e.common check_c7b050c547da_73.head = .yes ∧
      (∃ s ∈ check_c7b050c547da_73.items, matched check_c7b050c547da_73 e s = true) ∧
      (requiresAll check_c7b050c547da_73.mode = true → ∀ s ∈ check_c7b050c547da_73.items, accounted check_c7b050c547da_73 e s = true) :=
  confirmed_iff check_c7b050c547da_73 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第六条（节选）　私营企业投资下列产业和领域的，按照有关规定给予优惠待遇：（一）供电、供水、供气、公共交通、道路、站场、港口以及企业铁路专线、地方铁路支线、城际铁路线等基础设施和公用事业；（二）文化、教育、卫生、体育、社区服务、社会福利等公益事业；（三）用于出口的机电产品、高新技术产品、产品深加工产业；（四）科技开发、科技服务、科技成果转化和运用高新技术改造传统制造业；（五）垃圾污水处理、园林绿化等环保产业；（六）信息、物流、咨询产业；（七）从事农产品加工、储运、营销和大型农产品原料基地建设；（八）法律、法规、政策鼓励的其他产业和领域。
连续编号分项核对·列举事项的分项归属
-/
def check_7a9b32ae00ee_6 : Rule :=
  ⟨"私营企业投资下列产业和领域的，按照有关规定给予优惠待遇：", .candidate, ["供电、供水、供气、公共交通、道路、站场、港口以及企业铁路专线、地方铁路支线、城际铁路线等基础设施和公用事业", "文化、教育、卫生、体育、社区服务、社会福利等公益事业", "用于出口的机电产品、高新技术产品、产品深加工产业", "科技开发、科技服务、科技成果转化和运用高新技术改造传统制造业", "垃圾污水处理、园林绿化等环保产业", "信息、物流、咨询产业", "从事农产品加工、储运、营销和大型农产品原料基地建设", "法律、法规、政策鼓励的其他产业和领域"]⟩
theorem rule_7a9b32ae00ee_6 (e : Evidence) :
    confirmed check_7a9b32ae00ee_6 e = true ↔ e.sameCase = true ∧ e.common check_7a9b32ae00ee_6.head = .yes ∧
      (∃ s ∈ check_7a9b32ae00ee_6.items, matched check_7a9b32ae00ee_6 e s = true) ∧
      (requiresAll check_7a9b32ae00ee_6.mode = true → ∀ s ∈ check_7a9b32ae00ee_6.items, accounted check_7a9b32ae00ee_6 e s = true) :=
  confirmed_iff check_7a9b32ae00ee_6 e
set_option maxRecDepth 4096 in
example : tests check_7a9b32ae00ee_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十三条（节选）　财政性科学技术资金除应用于科学技术研究开发、科技成果转移转化、科学技术普及、科技人才队伍建设等法律规定的事项以外，还应当用于支持下列事项：（一）高新技术企业、科技型中小企业等创新型企业培育；（二）科学技术研究开发机构改革和发展建设；（三）重大科技创新平台、科技创新基地、重大科技基础设施建设；（四）区域创新体系建设；（五）其他与科技创新相关事项。
连续编号分项核对·列举事项的分项归属
-/
def check_54b7a84fb807_13 : Rule :=
  ⟨"财政性科学技术资金除应用于科学技术研究开发、科技成果转移转化、科学技术普及、科技人才队伍建设等法律规定的事项以外，还应当用于支持下列事项：", .candidate, ["高新技术企业、科技型中小企业等创新型企业培育", "科学技术研究开发机构改革和发展建设", "重大科技创新平台、科技创新基地、重大科技基础设施建设", "区域创新体系建设", "其他与科技创新相关事项"]⟩
theorem rule_54b7a84fb807_13 (e : Evidence) :
    confirmed check_54b7a84fb807_13 e = true ↔ e.sameCase = true ∧ e.common check_54b7a84fb807_13.head = .yes ∧
      (∃ s ∈ check_54b7a84fb807_13.items, matched check_54b7a84fb807_13 e s = true) ∧
      (requiresAll check_54b7a84fb807_13.mode = true → ∀ s ∈ check_54b7a84fb807_13.items, accounted check_54b7a84fb807_13 e s = true) :=
  confirmed_iff check_54b7a84fb807_13 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十条（节选）　违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：（一）虚报、瞒报、伪造、篡改统计资料的；（二）授意、指使、胁迫统计人员提供不真实统计资料的；（三）对检举、控告、抵制统计违法行为的人员打击报复的。
连续编号分项核对·择一事由的触发
-/
def check_a95482820f0a_20 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：", .reason, ["虚报、瞒报、伪造、篡改统计资料的", "授意、指使、胁迫统计人员提供不真实统计资料的", "对检举、控告、抵制统计违法行为的人员打击报复的"]⟩
theorem rule_a95482820f0a_20 (e : Evidence) :
    confirmed check_a95482820f0a_20 e = true ↔ e.sameCase = true ∧ e.common check_a95482820f0a_20.head = .yes ∧
      (∃ s ∈ check_a95482820f0a_20.items, matched check_a95482820f0a_20 e s = true) ∧
      (requiresAll check_a95482820f0a_20.mode = true → ∀ s ∈ check_a95482820f0a_20.items, accounted check_a95482820f0a_20 e s = true) :=
  confirmed_iff check_a95482820f0a_20 e
set_option maxRecDepth 4096 in
example : tests check_a95482820f0a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十八条（节选）　禁止下列危害航道通航安全的行为：（一）在航道内设置渔具或者水产养殖设施的；（二）在航道和航道保护范围内倾倒或者堆放砂石、泥土、垃圾以及其他废弃物的；（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；（四）种植植物或者修建建筑物、构筑物等物体混淆、遮挡助导航标志的，以及破坏航道整治建筑物、航标等危害航道设施安全的；（五）设置影响通航的电缆、缆绳或者其他设施，以及占用航道水域过驳作业等危害航道通航安全的；（六）其他危害航道通航安全的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_d04208e346a6_28 : Rule :=
  ⟨"禁止下列危害航道通航安全的行为：", .prohibited, ["在航道内设置渔具或者水产养殖设施的", "在航道和航道保护范围内倾倒或者堆放砂石、泥土、垃圾以及其他废弃物的", "在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的", "种植植物或者修建建筑物、构筑物等物体混淆、遮挡助导航标志的，以及破坏航道整治建筑物、航标等危害航道设施安全的", "设置影响通航的电缆、缆绳或者其他设施，以及占用航道水域过驳作业等危害航道通航安全的", "其他危害航道通航安全的行为"]⟩
theorem rule_d04208e346a6_28 (e : Evidence) :
    confirmed check_d04208e346a6_28 e = true ↔ e.sameCase = true ∧ e.common check_d04208e346a6_28.head = .yes ∧
      (∃ s ∈ check_d04208e346a6_28.items, matched check_d04208e346a6_28 e s = true) ∧
      (requiresAll check_d04208e346a6_28.mode = true → ∀ s ∈ check_d04208e346a6_28.items, accounted check_d04208e346a6_28 e s = true) :=
  confirmed_iff check_d04208e346a6_28 e
set_option maxRecDepth 4096 in
example : tests check_d04208e346a6_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第五条（节选）　从事下列活动必须使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目；（三）发表报告、学术论文；（四）制作、发布广告；（五）制定各种技术标准、检定规程；（六）出版发行图书、报纸、刊物；（七）印制票据、票证、帐册；（八）出具检定、检验、测试数据；（九）制造、销售商品及标注商品标识；（十）国家和自治区规定必须标明计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0e9ac936dafa_5 : Rule :=
  ⟨"从事下列活动必须使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编播广播、电视节目", "发表报告、学术论文", "制作、发布广告", "制定各种技术标准、检定规程", "出版发行图书、报纸、刊物", "印制票据、票证、帐册", "出具检定、检验、测试数据", "制造、销售商品及标注商品标识", "国家和自治区规定必须标明计量单位的其他活动"]⟩
theorem rule_0e9ac936dafa_5 (e : Evidence) :
    confirmed check_0e9ac936dafa_5 e = true ↔ e.sameCase = true ∧ e.common check_0e9ac936dafa_5.head = .yes ∧
      (∃ s ∈ check_0e9ac936dafa_5.items, matched check_0e9ac936dafa_5 e s = true) ∧
      (requiresAll check_0e9ac936dafa_5.mode = true → ∀ s ∈ check_0e9ac936dafa_5.items, accounted check_0e9ac936dafa_5 e s = true) :=
  confirmed_iff check_0e9ac936dafa_5 e
set_option maxRecDepth 4096 in
example : tests check_0e9ac936dafa_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第八条（节选）　任何单位和个人不得制造、销售下列情形之一的计量器具：（一）国家明令禁止使用的；（二）以欺骗为目的的；（三）伪造或者冒用《制造计量器具许可证》标志及编号、产品合格印、证，以及他人厂名、厂址的；（四）无产品合格印、证，无《制造计量器具许可证》标志、编号以及制造厂厂名、厂址的；（五）未经检定或者检定不合格的；（六）用残次的零配件组装的。
连续编号分项核对·列举禁令的行为命中
-/
def check_0e9ac936dafa_8 : Rule :=
  ⟨"任何单位和个人不得制造、销售下列情形之一的计量器具：", .prohibited, ["国家明令禁止使用的", "以欺骗为目的的", "伪造或者冒用《制造计量器具许可证》标志及编号、产品合格印、证，以及他人厂名、厂址的", "无产品合格印、证，无《制造计量器具许可证》标志、编号以及制造厂厂名、厂址的", "未经检定或者检定不合格的", "用残次的零配件组装的"]⟩
theorem rule_0e9ac936dafa_8 (e : Evidence) :
    confirmed check_0e9ac936dafa_8 e = true ↔ e.sameCase = true ∧ e.common check_0e9ac936dafa_8.head = .yes ∧
      (∃ s ∈ check_0e9ac936dafa_8.items, matched check_0e9ac936dafa_8 e s = true) ∧
      (requiresAll check_0e9ac936dafa_8.mode = true → ∀ s ∈ check_0e9ac936dafa_8.items, accounted check_0e9ac936dafa_8 e s = true) :=
  confirmed_iff check_0e9ac936dafa_8 e
set_option maxRecDepth 4096 in
example : tests check_0e9ac936dafa_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第七条（节选）　财政部门对下列事项实施监督:（一）部门和单位预算、决算草案编制以及预算执行情况;（二）部门和单位预算收入上缴情况;（三）预算收入征收部门征收预算收入情况;（四）部门和单位财政性资金的申请、拨付和使用以及政府采购执行情况;（五）国库办理的本级地方预算收入的收纳、划分、留解、退付和预算支出的拨付情况;（六）政府非税收入的征缴管理使用情况;（七）政府债务管理以及债务资金使用情况;（八）部门、单位依法合理有效使用国有资产及其收益、防止国有资产流失情况;（九）财务会计制度执行情况;（十）法律、法规、规章规定的其他财政监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_39c6fad0c7ba_7 : Rule :=
  ⟨"财政部门对下列事项实施监督:", .candidate, ["部门和单位预算、决算草案编制以及预算执行情况", "部门和单位预算收入上缴情况", "预算收入征收部门征收预算收入情况", "部门和单位财政性资金的申请、拨付和使用以及政府采购执行情况", "国库办理的本级地方预算收入的收纳、划分、留解、退付和预算支出的拨付情况", "政府非税收入的征缴管理使用情况", "政府债务管理以及债务资金使用情况", "部门、单位依法合理有效使用国有资产及其收益、防止国有资产流失情况", "财务会计制度执行情况", "法律、法规、规章规定的其他财政监督事项"]⟩
theorem rule_39c6fad0c7ba_7 (e : Evidence) :
    confirmed check_39c6fad0c7ba_7 e = true ↔ e.sameCase = true ∧ e.common check_39c6fad0c7ba_7.head = .yes ∧
      (∃ s ∈ check_39c6fad0c7ba_7.items, matched check_39c6fad0c7ba_7 e s = true) ∧
      (requiresAll check_39c6fad0c7ba_7.mode = true → ∀ s ∈ check_39c6fad0c7ba_7.items, accounted check_39c6fad0c7ba_7 e s = true) :=
  confirmed_iff check_39c6fad0c7ba_7 e
set_option maxRecDepth 4096 in
example : tests check_39c6fad0c7ba_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十四条（节选）　移民管理机构、公安机关及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）接到界标、界线标志物和边界通视道情况异常报告不及时处理的；（二）利用职务上的便利收受他人财物或者谋取其他利益的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
连续编号分项核对·择一事由的触发
-/
def check_a3235f4120e7_34 : Rule :=
  ⟨"移民管理机构、公安机关及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：", .reason, ["接到界标、界线标志物和边界通视道情况异常报告不及时处理的", "利用职务上的便利收受他人财物或者谋取其他利益的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_a3235f4120e7_34 (e : Evidence) :
    confirmed check_a3235f4120e7_34 e = true ↔ e.sameCase = true ∧ e.common check_a3235f4120e7_34.head = .yes ∧
      (∃ s ∈ check_a3235f4120e7_34.items, matched check_a3235f4120e7_34 e s = true) ∧
      (requiresAll check_a3235f4120e7_34.mode = true → ∀ s ∈ check_a3235f4120e7_34.items, accounted check_a3235f4120e7_34 e s = true) :=
  confirmed_iff check_a3235f4120e7_34 e
set_option maxRecDepth 4096 in
example : tests check_a3235f4120e7_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十八条（节选）　非机动车驾驶人有下列行为之一的，处20元罚款：（一）不在规定地点停放非机动车或者在未设停放地点的道路上停放非机动车时妨碍其他车辆和行人通行的；（二）不避让盲人的；（三）通过交叉路口时不按规定让行、停车等候或者不按规定路线行驶的；（四）驾驶自行车、电动自行车、三轮车时不按规定横过机动车道的；（五）因非机动车道被占用而借用机动车道行驶，在驶过被占用路段后未迅速驶回非机动车道的；（六）未满十六周岁驾驶电动自行车、残疾人机动轮椅车或者驾驭畜力车的；（七）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车转弯前未减速慢行、伸手示意，转弯时突然猛拐，超越前车时妨碍被超越车辆行驶的；（八）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车牵引、攀扶车辆或者被其他车辆牵引的；（九）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车双手离把或者手中持物的；（十）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车时扶身并行、互相追逐或者曲折竞驶的；（十一）在道路上骑独轮自行车或者二人以上骑行的自行车的；（十二）在道路上学习驾驶非机动车的；（十三）驾驭畜力车时并行或者驾驭人离开车辆的；（十四）驾驭畜力车违反规定超车的；（十五）驾驭畜力车横过道路或者驾驭两轮畜力车，驾驭人不下车牵引牲畜的；（十六）使用未经驯服的牲畜驾车或者未栓系随车幼畜的；（十七）停放畜力车未拉紧车闸、栓系牲畜的；（十八）与前方或者相邻行驶的车辆未保持安全距离的；（十九）设有转向灯的非机动车，在转弯时不提前开启转向灯的；（二十）自行车、电动自行车、三轮车制动失效时不下车推行的；（二十一）在车行道上停车滞留的；（二十二）交通阻塞时在机动车之间穿行的。
连续编号分项核对·择一事由的触发
-/
def check_2ae4e0e4396f_58 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处20元罚款：", .reason, ["不在规定地点停放非机动车或者在未设停放地点的道路上停放非机动车时妨碍其他车辆和行人通行的", "不避让盲人的", "通过交叉路口时不按规定让行、停车等候或者不按规定路线行驶的", "驾驶自行车、电动自行车、三轮车时不按规定横过机动车道的", "因非机动车道被占用而借用机动车道行驶，在驶过被占用路段后未迅速驶回非机动车道的", "未满十六周岁驾驶电动自行车、残疾人机动轮椅车或者驾驭畜力车的", "驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车转弯前未减速慢行、伸手示意，转弯时突然猛拐，超越前车时妨碍被超越车辆行驶的", "驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车牵引、攀扶车辆或者被其他车辆牵引的", "驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车双手离把或者手中持物的", "驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车时扶身并行、互相追逐或者曲折竞驶的", "在道路上骑独轮自行车或者二人以上骑行的自行车的", "在道路上学习驾驶非机动车的", "驾驭畜力车时并行或者驾驭人离开车辆的", "驾驭畜力车违反规定超车的", "驾驭畜力车横过道路或者驾驭两轮畜力车，驾驭人不下车牵引牲畜的", "使用未经驯服的牲畜驾车或者未栓系随车幼畜的", "停放畜力车未拉紧车闸、栓系牲畜的", "与前方或者相邻行驶的车辆未保持安全距离的", "设有转向灯的非机动车，在转弯时不提前开启转向灯的", "自行车、电动自行车、三轮车制动失效时不下车推行的", "在车行道上停车滞留的", "交通阻塞时在机动车之间穿行的"]⟩
theorem rule_2ae4e0e4396f_58 (e : Evidence) :
    confirmed check_2ae4e0e4396f_58 e = true ↔ e.sameCase = true ∧ e.common check_2ae4e0e4396f_58.head = .yes ∧
      (∃ s ∈ check_2ae4e0e4396f_58.items, matched check_2ae4e0e4396f_58 e s = true) ∧
      (requiresAll check_2ae4e0e4396f_58.mode = true → ∀ s ∈ check_2ae4e0e4396f_58.items, accounted check_2ae4e0e4396f_58 e s = true) :=
  confirmed_iff check_2ae4e0e4396f_58 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十九条（节选）　非机动车驾驶人有下列行为之一的，处50元罚款：（一）驾驶未经注册登记的电动自行车、残疾人机动轮椅车上道路行驶的；（二）逆向行驶的；（三）违反规定使用专用车道的；（四）不按交通信号通行的；（五）违反限制通行、禁止通行或者交通管制的；（六）不避让执行紧急任务的警车、消防车、救护车、工程救险车的；（七）不避让正在作业的道路养护车辆、工程作业车的；（八）不在非机动车道内行驶或者在没有划分非机动车道的道路上不靠车行道右侧行驶的；（九）驾驶电动自行车、残疾人机动轮椅车超速行驶的；（十）进入高速公路的；（十一）违反规定载人、载物的；（十二）醉酒驾驶或者驾驭非机动车的；（十三）非下肢残疾的人驾驶残疾人机动轮椅车的；（十四）自行车、三轮车加装动力装置的。
连续编号分项核对·择一事由的触发
-/
def check_2ae4e0e4396f_59 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处50元罚款：", .reason, ["驾驶未经注册登记的电动自行车、残疾人机动轮椅车上道路行驶的", "逆向行驶的", "违反规定使用专用车道的", "不按交通信号通行的", "违反限制通行、禁止通行或者交通管制的", "不避让执行紧急任务的警车、消防车、救护车、工程救险车的", "不避让正在作业的道路养护车辆、工程作业车的", "不在非机动车道内行驶或者在没有划分非机动车道的道路上不靠车行道右侧行驶的", "驾驶电动自行车、残疾人机动轮椅车超速行驶的", "进入高速公路的", "违反规定载人、载物的", "醉酒驾驶或者驾驭非机动车的", "非下肢残疾的人驾驶残疾人机动轮椅车的", "自行车、三轮车加装动力装置的"]⟩
theorem rule_2ae4e0e4396f_59 (e : Evidence) :
    confirmed check_2ae4e0e4396f_59 e = true ↔ e.sameCase = true ∧ e.common check_2ae4e0e4396f_59.head = .yes ∧
      (∃ s ∈ check_2ae4e0e4396f_59.items, matched check_2ae4e0e4396f_59 e s = true) ∧
      (requiresAll check_2ae4e0e4396f_59.mode = true → ∀ s ∈ check_2ae4e0e4396f_59.items, accounted check_2ae4e0e4396f_59 e s = true) :=
  confirmed_iff check_2ae4e0e4396f_59 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十二条（节选）　机动车驾驶人有下列行为之一的，处50元罚款：（一）上道路行驶的机动车未放置检验合格标志、保险标志的；（二）驾驶机动车上道路行驶，未随车携带机动车行驶证、驾驶证的；（三）在高速公路以外道路上行驶，不按规定使用安全带的；（四）驾驶摩托车未按规定配戴安全头盔的；（五）在车身两侧的车窗和前后风窗玻璃粘贴、喷涂妨碍驾驶视线的文字、图案，粘贴镜面反光遮阳膜的；（六）在实习期内驾驶机动车，未按规定粘贴或者悬挂实习标志的；（七）机动车驶近急弯、坡道顶端等影响安全视距的路段以及超车或者遇有紧急情况时，未减速慢行并鸣喇叭示意的；（八）在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品的；（九）驾驶摩托车在车把上悬挂物品的；（十）机动车行经渡口不服从渡口管理人员指挥，不按指定地点依次待渡或者上下渡船时未减速慢行的；（十一）在单位院内、居民居住区内，未低速行驶、不避让行人的。
连续编号分项核对·择一事由的触发
-/
def check_2ae4e0e4396f_62 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处50元罚款：", .reason, ["上道路行驶的机动车未放置检验合格标志、保险标志的", "驾驶机动车上道路行驶，未随车携带机动车行驶证、驾驶证的", "在高速公路以外道路上行驶，不按规定使用安全带的", "驾驶摩托车未按规定配戴安全头盔的", "在车身两侧的车窗和前后风窗玻璃粘贴、喷涂妨碍驾驶视线的文字、图案，粘贴镜面反光遮阳膜的", "在实习期内驾驶机动车，未按规定粘贴或者悬挂实习标志的", "机动车驶近急弯、坡道顶端等影响安全视距的路段以及超车或者遇有紧急情况时，未减速慢行并鸣喇叭示意的", "在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品的", "驾驶摩托车在车把上悬挂物品的", "机动车行经渡口不服从渡口管理人员指挥，不按指定地点依次待渡或者上下渡船时未减速慢行的", "在单位院内、居民居住区内，未低速行驶、不避让行人的"]⟩
theorem rule_2ae4e0e4396f_62 (e : Evidence) :
    confirmed check_2ae4e0e4396f_62 e = true ↔ e.sameCase = true ∧ e.common check_2ae4e0e4396f_62.head = .yes ∧
      (∃ s ∈ check_2ae4e0e4396f_62.items, matched check_2ae4e0e4396f_62 e s = true) ∧
      (requiresAll check_2ae4e0e4396f_62.mode = true → ∀ s ∈ check_2ae4e0e4396f_62.items, accounted check_2ae4e0e4396f_62 e s = true) :=
  confirmed_iff check_2ae4e0e4396f_62 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十三条（节选）　机动车驾驶人有下列行为之一的，处100元罚款：（一）未按规定车道行驶的；（二）在没有划分机动车道、非机动车道和人行道的道路上，机动车不在道路右侧靠中心线行驶或者在没有划分道路中心线的道路上不在道路中间行驶的；（三）违反规定使用专用车道的；（四）在高速公路以外道路上行驶，未按规定与同车道行驶的机动车保持安全距离的；（五）在车道减少的路段、路口，或者在没有交通信号的交叉路口遇到前方机动车停车排队等候或者缓慢行驶时，未按规定依次交替通行的；（六）通过铁路道口时不按规定通行的；（七）在高速公路上行驶时，不按规定使用安全带的；（八）不避让正在作业的道路养护车辆、工程作业车的；（九）不避让盲人的；（十）大中型营运载客汽车、载货汽车及其挂车、拖拉机及其挂车未按规定喷涂反光放大牌号或者喷涂的牌号不清晰、完整的；（十一）未按规定使用灯光装置的；（十二）遇前方交叉路口交通阻塞时未依次停在路口以外等候而进入路口的；（十三）遇前方机动车停车排队等候或者缓慢行驶时，从前方车辆两侧穿插或者超越行驶，或者在人行横道、网状线区域内停车等候的；（十四）驾驶摩托车搭载未满十二周岁的未成年人或者驾驶轻便摩托车载人的；（十五）在车门、车厢未关好时行车的；（十六）驾驶时拨打或者接听手持电话、观看电视或者进行其他妨碍安全驾驶的行为的；（十七）下陡坡时熄火或者空挡滑行的；（十八）驾驶摩托车手离车把的；（十九）在禁止鸣喇叭的区域或者路段鸣喇叭的；（二十）行经漫水路或者漫水桥时未低速通过的；（二十一）对因非机动车道被占用而借用相邻机动车道行驶的非机动车，不减速让行的。
连续编号分项核对·择一事由的触发
-/
def check_2ae4e0e4396f_63 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处100元罚款：", .reason, ["未按规定车道行驶的", "在没有划分机动车道、非机动车道和人行道的道路上，机动车不在道路右侧靠中心线行驶或者在没有划分道路中心线的道路上不在道路中间行驶的", "违反规定使用专用车道的", "在高速公路以外道路上行驶，未按规定与同车道行驶的机动车保持安全距离的", "在车道减少的路段、路口，或者在没有交通信号的交叉路口遇到前方机动车停车排队等候或者缓慢行驶时，未按规定依次交替通行的", "通过铁路道口时不按规定通行的", "在高速公路上行驶时，不按规定使用安全带的", "不避让正在作业的道路养护车辆、工程作业车的", "不避让盲人的", "大中型营运载客汽车、载货汽车及其挂车、拖拉机及其挂车未按规定喷涂反光放大牌号或者喷涂的牌号不清晰、完整的", "未按规定使用灯光装置的", "遇前方交叉路口交通阻塞时未依次停在路口以外等候而进入路口的", "遇前方机动车停车排队等候或者缓慢行驶时，从前方车辆两侧穿插或者超越行驶，或者在人行横道、网状线区域内停车等候的", "驾驶摩托车搭载未满十二周岁的未成年人或者驾驶轻便摩托车载人的", "在车门、车厢未关好时行车的", "驾驶时拨打或者接听手持电话、观看电视或者进行其他妨碍安全驾驶的行为的", "下陡坡时熄火或者空挡滑行的", "驾驶摩托车手离车把的", "在禁止鸣喇叭的区域或者路段鸣喇叭的", "行经漫水路或者漫水桥时未低速通过的", "对因非机动车道被占用而借用相邻机动车道行驶的非机动车，不减速让行的"]⟩
theorem rule_2ae4e0e4396f_63 (e : Evidence) :
    confirmed check_2ae4e0e4396f_63 e = true ↔ e.sameCase = true ∧ e.common check_2ae4e0e4396f_63.head = .yes ∧
      (∃ s ∈ check_2ae4e0e4396f_63.items, matched check_2ae4e0e4396f_63 e s = true) ∧
      (requiresAll check_2ae4e0e4396f_63.mode = true → ∀ s ∈ check_2ae4e0e4396f_63.items, accounted check_2ae4e0e4396f_63 e s = true) :=
  confirmed_iff check_2ae4e0e4396f_63 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十六条（节选）　在高速公路上行驶，机动车驾驶人有下列行为之一的，处200元罚款：（一）驾驶不准进入高速公路的机动车进入高速公路的；（二）机动车发生故障或者交通事故，无法正常行驶时，未由救援车、清障车拖曳、牵引的；（三）不按规定从匝道驶入或者驶离高速公路的；（四）不按规定与同车道前车保持距离的；（五）在低能见度气象条件下不按规定在高速公路行驶的；（六）倒车、逆行、穿越中央分隔带掉头或者违反规定在车道内停车、上下乘客的；（七）在匝道、加速车道或者减速车道上超车的；（八）骑、轧车行道分界线或者在路肩上行驶的；（九）非紧急情况下在应急车道上行驶或者停车的；（十）试车、学习驾驶机动车的；（十一）在高速公路上载货汽车车厢载人的；（十二）两轮摩托车在高速公路上载人的；（十三）通过施工作业路段不减速行驶的；（十四）遇交通阻塞时未按规定使用灯光装置的。
连续编号分项核对·择一事由的触发
-/
def check_2ae4e0e4396f_66 : Rule :=
  ⟨"在高速公路上行驶，机动车驾驶人有下列行为之一的，处200元罚款：", .reason, ["驾驶不准进入高速公路的机动车进入高速公路的", "机动车发生故障或者交通事故，无法正常行驶时，未由救援车、清障车拖曳、牵引的", "不按规定从匝道驶入或者驶离高速公路的", "不按规定与同车道前车保持距离的", "在低能见度气象条件下不按规定在高速公路行驶的", "倒车、逆行、穿越中央分隔带掉头或者违反规定在车道内停车、上下乘客的", "在匝道、加速车道或者减速车道上超车的", "骑、轧车行道分界线或者在路肩上行驶的", "非紧急情况下在应急车道上行驶或者停车的", "试车、学习驾驶机动车的", "在高速公路上载货汽车车厢载人的", "两轮摩托车在高速公路上载人的", "通过施工作业路段不减速行驶的", "遇交通阻塞时未按规定使用灯光装置的"]⟩
theorem rule_2ae4e0e4396f_66 (e : Evidence) :
    confirmed check_2ae4e0e4396f_66 e = true ↔ e.sameCase = true ∧ e.common check_2ae4e0e4396f_66.head = .yes ∧
      (∃ s ∈ check_2ae4e0e4396f_66.items, matched check_2ae4e0e4396f_66 e s = true) ∧
      (requiresAll check_2ae4e0e4396f_66.mode = true → ∀ s ∈ check_2ae4e0e4396f_66.items, accounted check_2ae4e0e4396f_66 e s = true) :=
  confirmed_iff check_2ae4e0e4396f_66 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
