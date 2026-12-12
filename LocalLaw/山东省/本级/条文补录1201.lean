import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十八条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的，有关部门应当及时提出建议，
及时办理
-/
def check_4568229a5cfb_58 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的，有关部门", "及时", "提出建议"⟩
theorem rule_4568229a5cfb_58 (e : Evidence) :
    review check_4568229a5cfb_58 e = .complete ↔ fulfilled check_4568229a5cfb_58 e :=
  complete_iff check_4568229a5cfb_58 e
example : tests check_4568229a5cfb_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第三十四条（节选）　各级政府采购人和大型企业应当及时确认与中小企业的债权债务关系，
及时办理
-/
def check_6e5a65df1ffb_34 : Rule := ⟨.time, "各级政府采购人和大型企业", "及时", "确认与中小企业的债权债务关系"⟩
theorem rule_6e5a65df1ffb_34 (e : Evidence) :
    review check_6e5a65df1ffb_34 e = .complete ↔ fulfilled check_6e5a65df1ffb_34 e :=
  complete_iff check_6e5a65df1ffb_34 e
example : tests check_6e5a65df1ffb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第十一条（节选）　县级以上人民政府支持人力资源服务机构创建自主品牌，对获得中国驰名商标、省著名商标和省服务名牌的，应当按照有关规定给予奖励。
依指定依据办理
-/
def check_f5bceec54f28_11 : Rule := ⟨.basis, "县级以上人民政府支持人力资源服务机构创建自主品牌，对获得中国驰名商标、省著名商标和省服务名牌的，", "按照有关规定", "给予奖励"⟩
theorem rule_f5bceec54f28_11 (e : Evidence) :
    review check_f5bceec54f28_11 e = .complete ↔ fulfilled check_f5bceec54f28_11 e :=
  complete_iff check_f5bceec54f28_11 e
example : tests check_f5bceec54f28_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十条（节选）　求职者应当如实向人力资源服务机构或者用人单位提供个人基本情况以及与应聘岗位直接相关的专业知识、技能水平、工作经历等情况，
如实提供
-/
def check_f5bceec54f28_30 : Rule := ⟨.truthful, "求职者", "如实", "向人力资源服务机构或者用人单位提供个人基本情况以及与应聘岗位直接相关的专业知识、技能水平、工作经历等情况"⟩
theorem rule_f5bceec54f28_30 (e : Evidence) :
    review check_f5bceec54f28_30 e = .complete ↔ fulfilled check_f5bceec54f28_30 e :=
  complete_iff check_f5bceec54f28_30 e
example : tests check_f5bceec54f28_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十条（节选）　被检查单位应当如实提供相关统计数据和信息。
如实提供
-/
def check_f5bceec54f28_40 : Rule := ⟨.truthful, "被检查单位", "如实", "提供相关统计数据和信息"⟩
theorem rule_f5bceec54f28_40 (e : Evidence) :
    review check_f5bceec54f28_40 e = .complete ↔ fulfilled check_f5bceec54f28_40 e :=
  complete_iff check_f5bceec54f28_40 e
example : tests check_f5bceec54f28_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十七条（节选）　作业地气象台站应当及时无偿提供实施人工影响天气作业所需的气象探测资料、情报和预报，
及时办理
-/
def check_15bfaf706842_17 : Rule := ⟨.time, "作业地气象台站", "及时", "无偿提供实施人工影响天气作业所需的气象探测资料、情报和预报"⟩
theorem rule_15bfaf706842_17 (e : Evidence) :
    review check_15bfaf706842_17 e = .complete ↔ fulfilled check_15bfaf706842_17 e :=
  complete_iff check_15bfaf706842_17 e
example : tests check_15bfaf706842_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十九条（节选）　听证机构应当及时将听证报告印发省人民代表大会常务委员会全体组成人员。
及时办理
-/
def check_a853768c455c_29 : Rule := ⟨.time, "听证机构", "及时", "将听证报告印发省人民代表大会常务委员会全体组成人员"⟩
theorem rule_a853768c455c_29 (e : Evidence) :
    review check_a853768c455c_29 e = .complete ↔ fulfilled check_a853768c455c_29 e :=
  complete_iff check_a853768c455c_29 e
example : tests check_a853768c455c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十一条（节选）　新闻单位应当及时对常务委员会会议进行宣传报道。
及时办理
-/
def check_0328901fc30f_11 : Rule := ⟨.time, "新闻单位", "及时", "对常务委员会会议进行宣传报道"⟩
theorem rule_0328901fc30f_11 (e : Evidence) :
    review check_0328901fc30f_11 e = .complete ↔ fulfilled check_0328901fc30f_11 e :=
  complete_iff check_0328901fc30f_11 e
example : tests check_0328901fc30f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十条（节选）　有关专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_54d1c01650ec_40 : Rule := ⟨.time, "有关专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_54d1c01650ec_40 (e : Evidence) :
    review check_54d1c01650ec_40 e = .complete ↔ fulfilled check_54d1c01650ec_40 e :=
  complete_iff check_54d1c01650ec_40 e
example : tests check_54d1c01650ec_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第七十四条（节选）　省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，应当及时在省人民代表大会常务委员会公报、大众日报和山东人大门户网站上刊载。
及时办理
-/
def check_54d1c01650ec_74 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，", "及时", "在省人民代表大会常务委员会公报、大众日报和山东人大门户网站上刊载"⟩
theorem rule_54d1c01650ec_74 (e : Evidence) :
    review check_54d1c01650ec_74 e = .complete ↔ fulfilled check_54d1c01650ec_74 e :=
  complete_iff check_54d1c01650ec_74 e
example : tests check_54d1c01650ec_74 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十二条（节选）　企业实施技术改造项目申请财政、税收、融资等政策优惠，应当如实提供信息资料，
如实提供
-/
def check_c5d6378a7c8d_22 : Rule := ⟨.truthful, "企业实施技术改造项目申请财政、税收、融资等政策优惠，", "如实", "提供信息资料"⟩
theorem rule_c5d6378a7c8d_22 (e : Evidence) :
    review check_c5d6378a7c8d_22 e = .complete ↔ fulfilled check_c5d6378a7c8d_22 e :=
  complete_iff check_c5d6378a7c8d_22 e
example : tests check_c5d6378a7c8d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十九条（节选）　供水、供电、供气、供热、通信、排水与污水处理等公用企业，应当向社会公开服务标准、服务流程、办理时限、资费标准等信息，
社会公开
-/
def check_6c39065599ce_19 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、通信、排水与污水处理等公用企业，", "向社会", "公开服务标准、服务流程、办理时限、资费标准等信息"⟩
theorem rule_6c39065599ce_19 (e : Evidence) :
    review check_6c39065599ce_19 e = .complete ↔ fulfilled check_6c39065599ce_19 e :=
  complete_iff check_6c39065599ce_19 e
example : tests check_6c39065599ce_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十一条（节选）　县级以上人民政府科学技术行政部门应当会同有关部门建立科技报告制度，
会同办理
-/
def check_e048484a5eee_11 : Rule := ⟨.joint, "县级以上人民政府科学技术行政部门", "会同有关部门", "建立科技报告制度"⟩
theorem rule_e048484a5eee_11 (e : Evidence) :
    review check_e048484a5eee_11 e = .complete ↔ fulfilled check_e048484a5eee_11 e :=
  complete_iff check_e048484a5eee_11 e
example : tests check_e048484a5eee_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十一条（节选）　县级以上人民政府应当每年组织全民健身运动会，
逐年办理
-/
def check_e295a5e49ce0_31 : Rule := ⟨.period, "县级以上人民政府", "每年", "组织全民健身运动会"⟩
theorem rule_e295a5e49ce0_31 (e : Evidence) :
    review check_e295a5e49ce0_31 e = .complete ↔ fulfilled check_e295a5e49ce0_31 e :=
  complete_iff check_e295a5e49ce0_31 e
example : tests check_e295a5e49ce0_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十六条（节选）　公路监督检查专用车辆应当按照国务院交通运输主管部门的规定设置统一的标志和示警灯，
依指定依据办理
-/
def check_2dc39b38b2df_36 : Rule := ⟨.basis, "公路监督检查专用车辆", "按照国务院交通运输主管部门的规定", "设置统一的标志和示警灯"⟩
theorem rule_2dc39b38b2df_36 (e : Evidence) :
    review check_2dc39b38b2df_36 e = .complete ↔ fulfilled check_2dc39b38b2df_36 e :=
  complete_iff check_2dc39b38b2df_36 e
example : tests check_2dc39b38b2df_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第三十九条（节选）　以委托管理方式运营的，运营方应当定期向委托方报告机构资产、运营以及其他重大情况。
周期办理
-/
def check_04240c5e77a3_39 : Rule := ⟨.period, "以委托管理方式运营的，运营方", "定期", "向委托方报告机构资产、运营以及其他重大情况"⟩
theorem rule_04240c5e77a3_39 (e : Evidence) :
    review check_04240c5e77a3_39 e = .complete ↔ fulfilled check_04240c5e77a3_39 e :=
  complete_iff check_04240c5e77a3_39 e
example : tests check_04240c5e77a3_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五十三条（节选）　养老服务组织应当定期组织工作人员进行职业道德教育和技能培训。
周期办理
-/
def check_04240c5e77a3_53 : Rule := ⟨.period, "养老服务组织", "定期", "组织工作人员进行职业道德教育和技能培训"⟩
theorem rule_04240c5e77a3_53 (e : Evidence) :
    review check_04240c5e77a3_53 e = .complete ↔ fulfilled check_04240c5e77a3_53 e :=
  complete_iff check_04240c5e77a3_53 e
example : tests check_04240c5e77a3_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十三条（节选）　对调查结果表明污染物含量超过污染风险管控标准的农用地地块、黄海和渤海海域、淡水渔业水域，县级以上人民政府农业农村、林业、畜牧兽医部门应当会同生态环境、自然资源等部门组织进行土壤、水域污染风险评估。
会同办理
-/
def check_f1aa2e44d4e4_13 : Rule := ⟨.joint, "对调查结果表明污染物含量超过污染风险管控标准的农用地地块、黄海和渤海海域、淡水渔业水域，县级以上人民政府农业农村、林业、畜牧兽医部门", "会同生态环境、自然资源等部门", "组织进行土壤、水域污染风险评估"⟩
theorem rule_f1aa2e44d4e4_13 (e : Evidence) :
    review check_f1aa2e44d4e4_13 e = .complete ↔ fulfilled check_f1aa2e44d4e4_13 e :=
  complete_iff check_f1aa2e44d4e4_13 e
example : tests check_f1aa2e44d4e4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十五条（节选）　对受污染的养殖水域，应当依照水污染防治法律、法规的规定进行治理，
依指定依据办理
-/
def check_f1aa2e44d4e4_15 : Rule := ⟨.basis, "对受污染的养殖水域，", "依照水污染防治法律、法规的规定", "进行治理"⟩
theorem rule_f1aa2e44d4e4_15 (e : Evidence) :
    review check_f1aa2e44d4e4_15 e = .complete ↔ fulfilled check_f1aa2e44d4e4_15 e :=
  complete_iff check_f1aa2e44d4e4_15 e
example : tests check_f1aa2e44d4e4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十六条（节选）　县级以上人民政府农业农村、林业、畜牧兽医部门应当会同生态环境、自然资源等部门按照保障农产品质量安全的要求，
会同办理
-/
def check_f1aa2e44d4e4_16 : Rule := ⟨.joint, "县级以上人民政府农业农村、林业、畜牧兽医部门", "会同生态环境、自然资源等部门", "按照保障农产品质量安全的要求"⟩
theorem rule_f1aa2e44d4e4_16 (e : Evidence) :
    review check_f1aa2e44d4e4_16 e = .complete ↔ fulfilled check_f1aa2e44d4e4_16 e :=
  complete_iff check_f1aa2e44d4e4_16 e
example : tests check_f1aa2e44d4e4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十条（节选）　省人民政府农业农村、林业、畜牧兽医部门应当会同市场监督管理等部门建立农产品追溯协作机制，
会同办理
-/
def check_f1aa2e44d4e4_50 : Rule := ⟨.joint, "省人民政府农业农村、林业、畜牧兽医部门", "会同市场监督管理等部门", "建立农产品追溯协作机制"⟩
theorem rule_f1aa2e44d4e4_50 (e : Evidence) :
    review check_f1aa2e44d4e4_50 e = .complete ↔ fulfilled check_f1aa2e44d4e4_50 e :=
  complete_iff check_f1aa2e44d4e4_50 e
example : tests check_f1aa2e44d4e4_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第六十条（节选）　农产品生产经营者应当立即采取措施，
立即办理
-/
def check_f1aa2e44d4e4_60 : Rule := ⟨.time, "农产品生产经营者", "立即", "采取措施"⟩
theorem rule_f1aa2e44d4e4_60 (e : Evidence) :
    review check_f1aa2e44d4e4_60 e = .complete ↔ fulfilled check_f1aa2e44d4e4_60 e :=
  complete_iff check_f1aa2e44d4e4_60 e
example : tests check_f1aa2e44d4e4_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二十五条（节选）　采用厌氧发酵等技术处理有机垃圾、污水和畜禽养殖废弃物生产沼气用于发电或者向农村集中供气，以及采用秸秆发酵沼气、秸秆气化、秸秆固化等技术综合利用秸秆的，县级以上人民政府应当按照国家和省的有关规定给予补贴。
依指定依据办理
-/
def check_32692cda7987_25 : Rule := ⟨.basis, "采用厌氧发酵等技术处理有机垃圾、污水和畜禽养殖废弃物生产沼气用于发电或者向农村集中供气，以及采用秸秆发酵沼气、秸秆气化、秸秆固化等技术综合利用秸秆的，县级以上人民政府", "按照国家和省的有关规定", "给予补贴"⟩
theorem rule_32692cda7987_25 (e : Evidence) :
    review check_32692cda7987_25 e = .complete ↔ fulfilled check_32692cda7987_25 e :=
  complete_iff check_32692cda7987_25 e
example : tests check_32692cda7987_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二十六条（节选）　农村新建或者改建校舍、医院、敬老院等公用设施，采用太阳能供水供热采暖、光伏发电和建筑节能技术的，县级以上人民政府应当按照国家和省的有关规定给予适当补贴。
依指定依据办理
-/
def check_32692cda7987_26 : Rule := ⟨.basis, "农村新建或者改建校舍、医院、敬老院等公用设施，采用太阳能供水供热采暖、光伏发电和建筑节能技术的，县级以上人民政府", "按照国家和省的有关规定", "给予适当补贴"⟩
theorem rule_32692cda7987_26 (e : Evidence) :
    review check_32692cda7987_26 e = .complete ↔ fulfilled check_32692cda7987_26 e :=
  complete_iff check_32692cda7987_26 e
example : tests check_32692cda7987_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第七条（节选）　如有特殊需要，进行其他工程建设或者对纪念地的纪念建筑物、遗址进行迁移、拆除的，必须依照文物保护法及其实施细则的规定履行报批手续。
依指定依据办理
-/
def check_7effc0f8ff6e_7 : Rule := ⟨.basis, "如有特殊需要，进行其他工程建设或者对纪念地的纪念建筑物、遗址进行迁移、拆除的，", "依照文物保护法及其实施细则的规定", "履行报批手续"⟩
theorem rule_7effc0f8ff6e_7 (e : Evidence) :
    review check_7effc0f8ff6e_7 e = .complete ↔ fulfilled check_7effc0f8ff6e_7 e :=
  complete_iff check_7effc0f8ff6e_7 e
example : tests check_7effc0f8ff6e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第十一条（节选）　人力资源社会保障部门和工会应当定期对调解员进行劳动人事争议调解业务培训。
周期办理
-/
def check_ad20becafe1b_11 : Rule := ⟨.period, "人力资源社会保障部门和工会", "定期", "对调解员进行劳动人事争议调解业务培训"⟩
theorem rule_ad20becafe1b_11 (e : Evidence) :
    review check_ad20becafe1b_11 e = .complete ↔ fulfilled check_ad20becafe1b_11 e :=
  complete_iff check_ad20becafe1b_11 e
example : tests check_ad20becafe1b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第四十五条（节选）　双方首席代表应当定期向职工代表大会或者职工大会报告集体合同的履行情况，
周期办理
-/
def check_7912c8cb29ce_45 : Rule := ⟨.period, "双方首席代表", "定期", "向职工代表大会或者职工大会报告集体合同的履行情况"⟩
theorem rule_7912c8cb29ce_45 (e : Evidence) :
    review check_7912c8cb29ce_45 e = .complete ↔ fulfilled check_7912c8cb29ce_45 e :=
  complete_iff check_7912c8cb29ce_45 e
example : tests check_7912c8cb29ce_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第二十六条（节选）　雨情、水情出现重大变化，水量调度方案无法实施的，应当及时进行调整并报告省水行政主管部门。
及时办理
-/
def check_fc34e37477a7_26 : Rule := ⟨.time, "雨情、水情出现重大变化，水量调度方案无法实施的，", "及时", "进行调整并报告省水行政主管部门"⟩
theorem rule_fc34e37477a7_26 (e : Evidence) :
    review check_fc34e37477a7_26 e = .complete ↔ fulfilled check_fc34e37477a7_26 e :=
  complete_iff check_fc34e37477a7_26 e
example : tests check_fc34e37477a7_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第九条（节选）　相关部门接到投诉和举报，应当及时受理并组织核查、处理。
及时办理
-/
def check_0e7762a63ea7_9 : Rule := ⟨.time, "相关部门接到投诉和举报，", "及时", "受理并组织核查、处理"⟩
theorem rule_0e7762a63ea7_9 (e : Evidence) :
    review check_0e7762a63ea7_9 e = .complete ↔ fulfilled check_0e7762a63ea7_9 e :=
  complete_iff check_0e7762a63ea7_9 e
example : tests check_0e7762a63ea7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十八条（节选）　城市、县人民政府保护主管部门应当会同同级文物主管部门编制历史建筑保护图则，
会同办理
-/
def check_0e7762a63ea7_38 : Rule := ⟨.joint, "城市、县人民政府保护主管部门", "会同同级文物主管部门", "编制历史建筑保护图则"⟩
theorem rule_0e7762a63ea7_38 (e : Evidence) :
    review check_0e7762a63ea7_38 e = .complete ↔ fulfilled check_0e7762a63ea7_38 e :=
  complete_iff check_0e7762a63ea7_38 e
example : tests check_0e7762a63ea7_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第八条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_1e09e07284c3_8 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_1e09e07284c3_8 (e : Evidence) :
    review check_1e09e07284c3_8 e = .complete ↔ fulfilled check_1e09e07284c3_8 e :=
  complete_iff check_1e09e07284c3_8 e
example : tests check_1e09e07284c3_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十九条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_1e09e07284c3_59 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_1e09e07284c3_59 (e : Evidence) :
    review check_1e09e07284c3_59 e = .complete ↔ fulfilled check_1e09e07284c3_59 e :=
  complete_iff check_1e09e07284c3_59 e
example : tests check_1e09e07284c3_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十三条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体应当定期组织开展家庭美德和反家庭暴力宣传教育以及相关活动，
周期办理
-/
def check_056e36bc6b07_13 : Rule := ⟨.period, "工会、共产主义青年团、妇女联合会、残疾人联合会等团体", "定期", "组织开展家庭美德和反家庭暴力宣传教育以及相关活动"⟩
theorem rule_056e36bc6b07_13 (e : Evidence) :
    review check_056e36bc6b07_13 e = .complete ↔ fulfilled check_056e36bc6b07_13 e :=
  complete_iff check_056e36bc6b07_13 e
example : tests check_056e36bc6b07_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十七条（节选）　运输计划如有变动，应当及时向口岸综合管理机构及交通部门报告。
及时办理
-/
def check_f9bad2dc8c42_17 : Rule := ⟨.time, "运输计划如有变动，", "及时", "向口岸综合管理机构及交通部门报告"⟩
theorem rule_f9bad2dc8c42_17 (e : Evidence) :
    review check_f9bad2dc8c42_17 e = .complete ↔ fulfilled check_f9bad2dc8c42_17 e :=
  complete_iff check_f9bad2dc8c42_17 e
example : tests check_f9bad2dc8c42_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十二条（节选）　如有变更，应当及时通知有关单位。
及时办理
-/
def check_f9bad2dc8c42_22 : Rule := ⟨.time, "如有变更，", "及时", "通知有关单位"⟩
theorem rule_f9bad2dc8c42_22 (e : Evidence) :
    review check_f9bad2dc8c42_22 e = .complete ↔ fulfilled check_f9bad2dc8c42_22 e :=
  complete_iff check_f9bad2dc8c42_22 e
example : tests check_f9bad2dc8c42_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十七条（节选）　对口岸单位之间发生影响口岸正常运转的争议，口岸综合管理机构应当按照国家和省的有关规定进行协调、处理；
依指定依据办理
-/
def check_f9bad2dc8c42_27 : Rule := ⟨.basis, "对口岸单位之间发生影响口岸正常运转的争议，口岸综合管理机构", "按照国家和省的有关规定", "进行协调、处理"⟩
theorem rule_f9bad2dc8c42_27 (e : Evidence) :
    review check_f9bad2dc8c42_27 e = .complete ↔ fulfilled check_f9bad2dc8c42_27 e :=
  complete_iff check_f9bad2dc8c42_27 e
example : tests check_f9bad2dc8c42_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十九条（节选）　司法鉴定机构收到司法鉴定委托书和鉴定材料后，应当依照有关规定进行审查，
依指定依据办理
-/
def check_980f8451f170_29 : Rule := ⟨.basis, "司法鉴定机构收到司法鉴定委托书和鉴定材料后，", "依照有关规定", "进行审查"⟩
theorem rule_980f8451f170_29 (e : Evidence) :
    review check_980f8451f170_29 e = .complete ↔ fulfilled check_980f8451f170_29 e :=
  complete_iff check_980f8451f170_29 e
example : tests check_980f8451f170_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第十三条（节选）　发现固体废物的名称、数量、特性、形态等与审批内容或者备案信息不符的，接受单位应当及时告知省外移出单位，
及时办理
-/
def check_0655d78b77ae_13 : Rule := ⟨.time, "发现固体废物的名称、数量、特性、形态等与审批内容或者备案信息不符的，接受单位", "及时", "告知省外移出单位"⟩
theorem rule_0655d78b77ae_13 (e : Evidence) :
    review check_0655d78b77ae_13 e = .complete ↔ fulfilled check_0655d78b77ae_13 e :=
  complete_iff check_0655d78b77ae_13 e
example : tests check_0655d78b77ae_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十一条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当按照有关规定对固体废物污染防治设施、设备和场所进行管理和维护，
依指定依据办理
-/
def check_0655d78b77ae_21 : Rule := ⟨.basis, "产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，", "按照有关规定", "对固体废物污染防治设施、设备和场所进行管理和维护"⟩
theorem rule_0655d78b77ae_21 (e : Evidence) :
    review check_0655d78b77ae_21 e = .complete ↔ fulfilled check_0655d78b77ae_21 e :=
  complete_iff check_0655d78b77ae_21 e
example : tests check_0655d78b77ae_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十七条（节选）　造成尾矿库周边土壤和地下水污染的，尾矿库运营、管理单位应当及时查明原因，
及时办理
-/
def check_0655d78b77ae_27 : Rule := ⟨.time, "造成尾矿库周边土壤和地下水污染的，尾矿库运营、管理单位", "及时", "查明原因"⟩
theorem rule_0655d78b77ae_27 (e : Evidence) :
    review check_0655d78b77ae_27 e = .complete ↔ fulfilled check_0655d78b77ae_27 e :=
  complete_iff check_0655d78b77ae_27 e
example : tests check_0655d78b77ae_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第八条（节选）　接到投诉、举报的人民政府和部门应当及时核实、处理。
及时办理
-/
def check_344b89e5164a_8 : Rule := ⟨.time, "接到投诉、举报的人民政府和部门", "及时", "核实、处理"⟩
theorem rule_344b89e5164a_8 (e : Evidence) :
    review check_344b89e5164a_8 e = .complete ↔ fulfilled check_344b89e5164a_8 e :=
  complete_iff check_344b89e5164a_8 e
example : tests check_344b89e5164a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十三条（节选）　土壤污染风险管控标准、技术规范执行情况应当向社会公布、定期评估，
社会公开
-/
def check_3bab600ae07f_13 : Rule := ⟨.publicNotice, "土壤污染风险管控标准、技术规范执行情况", "向社会", "公布、定期评估"⟩
theorem rule_3bab600ae07f_13 (e : Evidence) :
    review check_3bab600ae07f_13 e = .complete ↔ fulfilled check_3bab600ae07f_13 e :=
  complete_iff check_3bab600ae07f_13 e
example : tests check_3bab600ae07f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十八条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_3bab600ae07f_28 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_3bab600ae07f_28 (e : Evidence) :
    review check_3bab600ae07f_28 e = .complete ↔ fulfilled check_3bab600ae07f_28 e :=
  complete_iff check_3bab600ae07f_28 e
example : tests check_3bab600ae07f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十一条（节选）　省人民政府农业农村、自然资源部门应当会同生态环境部门根据调查和风险评估结果，
会同办理
-/
def check_3bab600ae07f_41 : Rule := ⟨.joint, "省人民政府农业农村、自然资源部门", "会同生态环境部门", "根据调查和风险评估结果"⟩
theorem rule_3bab600ae07f_41 (e : Evidence) :
    review check_3bab600ae07f_41 e = .complete ↔ fulfilled check_3bab600ae07f_41 e :=
  complete_iff check_3bab600ae07f_41 e
example : tests check_3bab600ae07f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十二条（节选）　对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照国家规定进行土壤污染风险评估，
依指定依据办理
-/
def check_3bab600ae07f_52 : Rule := ⟨.basis, "对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照国家规定", "进行土壤污染风险评估"⟩
theorem rule_3bab600ae07f_52 (e : Evidence) :
    review check_3bab600ae07f_52 e = .complete ↔ fulfilled check_3bab600ae07f_52 e :=
  complete_iff check_3bab600ae07f_52 e
example : tests check_3bab600ae07f_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十三条（节选）　经评审后需要实施风险管控、修复的建设用地地块，应当及时纳入建设用地土壤污染风险管控和修复名录。
及时办理
-/
def check_3bab600ae07f_53 : Rule := ⟨.time, "经评审后需要实施风险管控、修复的建设用地地块，", "及时", "纳入建设用地土壤污染风险管控和修复名录"⟩
theorem rule_3bab600ae07f_53 (e : Evidence) :
    review check_3bab600ae07f_53 e = .complete ↔ fulfilled check_3bab600ae07f_53 e :=
  complete_iff check_3bab600ae07f_53 e
example : tests check_3bab600ae07f_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十九条（节选）　省人民政府生态环境主管部门应当会同自然资源等有关部门组织专家对风险管控效果评估报告、修复效果评估报告进行评审。
会同办理
-/
def check_3bab600ae07f_59 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同自然资源等有关部门", "组织专家对风险管控效果评估报告、修复效果评估报告进行评审"⟩
theorem rule_3bab600ae07f_59 (e : Evidence) :
    review check_3bab600ae07f_59 e = .complete ↔ fulfilled check_3bab600ae07f_59 e :=
  complete_iff check_3bab600ae07f_59 e
example : tests check_3bab600ae07f_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十五条（节选）　设区的市的人民代表大会常务委员会对地方性法规作出的解释，应当按照本章相关规定报请省人民代表大会常务委员会批准。
依指定依据办理
-/
def check_0a3ad8d73c99_65 : Rule := ⟨.basis, "设区的市的人民代表大会常务委员会对地方性法规作出的解释，", "按照本章相关规定", "报请省人民代表大会常务委员会批准"⟩
theorem rule_0a3ad8d73c99_65 (e : Evidence) :
    review check_0a3ad8d73c99_65 e = .complete ↔ fulfilled check_0a3ad8d73c99_65 e :=
  complete_iff check_0a3ad8d73c99_65 e
example : tests check_0a3ad8d73c99_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十五条（节选）　省地方性法规公布后，公告、地方性法规文本以及草案的说明、审议结果报告等，应当及时在《山东省人民代表大会常务委员会公报》、中国人大网和山东人大门户网站以及全省范围内发行的报纸上刊载。
及时办理
-/
def check_0a3ad8d73c99_85 : Rule := ⟨.time, "省地方性法规公布后，公告、地方性法规文本以及草案的说明、审议结果报告等，", "及时", "在《山东省人民代表大会常务委员会公报》、中国人大网和山东人大门户网站以及全省范围内发行的报纸上刊载"⟩
theorem rule_0a3ad8d73c99_85 (e : Evidence) :
    review check_0a3ad8d73c99_85 e = .complete ↔ fulfilled check_0a3ad8d73c99_85 e :=
  complete_iff check_0a3ad8d73c99_85 e
example : tests check_0a3ad8d73c99_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十条（节选）　国家标准尚未作出规定的，应当会同有关部门按照国家有关标准规定的测试方法、计算公式等，
会同办理
-/
def check_ea48909bb21a_10 : Rule := ⟨.joint, "国家标准尚未作出规定的，", "会同有关部门", "按照国家有关标准规定的测试方法、计算公式等"⟩
theorem rule_ea48909bb21a_10 (e : Evidence) :
    review check_ea48909bb21a_10 e = .complete ↔ fulfilled check_ea48909bb21a_10 e :=
  complete_iff check_ea48909bb21a_10 e
example : tests check_ea48909bb21a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十三条（节选）　城市、县城乡规划主管部门应当会同有关部门组织编制并实施地下空间开发利用规划，
会同办理
-/
def check_7633544400d9_33 : Rule := ⟨.joint, "城市、县城乡规划主管部门", "会同有关部门", "组织编制并实施地下空间开发利用规划"⟩
theorem rule_7633544400d9_33 (e : Evidence) :
    review check_7633544400d9_33 e = .complete ↔ fulfilled check_7633544400d9_33 e :=
  complete_iff check_7633544400d9_33 e
example : tests check_7633544400d9_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十三条（节选）　向城市排放管网及其他设施排放污水，应当按照国家规定办理有关手续，
依指定依据办理
-/
def check_64e2ab4459f9_23 : Rule := ⟨.basis, "向城市排放管网及其他设施排放污水，", "按照国家规定", "办理有关手续"⟩
theorem rule_64e2ab4459f9_23 (e : Evidence) :
    review check_64e2ab4459f9_23 e = .complete ↔ fulfilled check_64e2ab4459f9_23 e :=
  complete_iff check_64e2ab4459f9_23 e
example : tests check_64e2ab4459f9_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第四十条（节选）　数据收集、持有、管理、使用等数据安全责任单位向境外提供国家规定的重要数据，应当按照国家有关规定实行数据出境安全评估和国家安全审查。
依指定依据办理
-/
def check_039a7bf182e0_40 : Rule := ⟨.basis, "数据收集、持有、管理、使用等数据安全责任单位向境外提供国家规定的重要数据，", "按照国家有关规定", "实行数据出境安全评估和国家安全审查"⟩
theorem rule_039a7bf182e0_40 (e : Evidence) :
    review check_039a7bf182e0_40 e = .complete ↔ fulfilled check_039a7bf182e0_40 e :=
  complete_iff check_039a7bf182e0_40 e
example : tests check_039a7bf182e0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十条（节选）　未达到国家大气环境质量标准的地区所在设区的市、县级人民政府，应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_3a96df763123_20 : Rule := ⟨.time, "未达到国家大气环境质量标准的地区所在设区的市、县级人民政府，", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_3a96df763123_20 (e : Evidence) :
    review check_3a96df763123_20 e = .complete ↔ fulfilled check_3a96df763123_20 e :=
  complete_iff check_3a96df763123_20 e
example : tests check_3a96df763123_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十三条（节选）　省人民政府发展改革部门应当会同生态环境等部门制定实施煤炭消费总量控制计划，
会同办理
-/
def check_3a96df763123_23 : Rule := ⟨.joint, "省人民政府发展改革部门", "会同生态环境等部门", "制定实施煤炭消费总量控制计划"⟩
theorem rule_3a96df763123_23 (e : Evidence) :
    review check_3a96df763123_23 e = .complete ↔ fulfilled check_3a96df763123_23 e :=
  complete_iff check_3a96df763123_23 e
example : tests check_3a96df763123_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十六条（节选）　向大气排放有毒有害污染物和持久性有机污染物的排污单位，应当按照国家规定采取有利于减少污染物排放的技术方法和工艺，
依指定依据办理
-/
def check_3a96df763123_36 : Rule := ⟨.basis, "向大气排放有毒有害污染物和持久性有机污染物的排污单位，", "按照国家规定", "采取有利于减少污染物排放的技术方法和工艺"⟩
theorem rule_3a96df763123_36 (e : Evidence) :
    review check_3a96df763123_36 e = .complete ↔ fulfilled check_3a96df763123_36 e :=
  complete_iff check_3a96df763123_36 e
example : tests check_3a96df763123_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第二十条（节选）　住宿、娱乐场所的经营者，在经营活动中发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
及时办理
-/
def check_4a21d4f72ac0_20 : Rule := ⟨.time, "住宿、娱乐场所的经营者，在经营活动中发现可能侵害妇女权益的违法犯罪行为，", "及时", "向公安机关报告"⟩
theorem rule_4a21d4f72ac0_20 (e : Evidence) :
    review check_4a21d4f72ac0_20 e = .complete ↔ fulfilled check_4a21d4f72ac0_20 e :=
  complete_iff check_4a21d4f72ac0_20 e
example : tests check_4a21d4f72ac0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十条（节选）　发生自然灾害、传染性疾病、食物中毒、公共安全等事件时，幼儿园应当立即采取应急措施，
立即办理
-/
def check_1aa457435d95_30 : Rule := ⟨.time, "发生自然灾害、传染性疾病、食物中毒、公共安全等事件时，幼儿园", "立即", "采取应急措施"⟩
theorem rule_1aa457435d95_30 (e : Evidence) :
    review check_1aa457435d95_30 e = .complete ↔ fulfilled check_1aa457435d95_30 e :=
  complete_iff check_1aa457435d95_30 e
example : tests check_1aa457435d95_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十六条（节选）　幼儿园应当按照国家规定配备园长、教师、保育员、卫生保健人员、财务人员、安全保卫人员、后勤服务人员和其他工作人员。
依指定依据办理
-/
def check_1aa457435d95_46 : Rule := ⟨.basis, "幼儿园", "按照国家规定", "配备园长、教师、保育员、卫生保健人员、财务人员、安全保卫人员、后勤服务人员和其他工作人员"⟩
theorem rule_1aa457435d95_46 (e : Evidence) :
    review check_1aa457435d95_46 e = .complete ↔ fulfilled check_1aa457435d95_46 e :=
  complete_iff check_1aa457435d95_46 e
example : tests check_1aa457435d95_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第十三条（节选）　民办中小学校和民办幼儿园的举办者应当按照学校安全防范有关规定配备专职保安员。
依指定依据办理
-/
def check_a9a199b748f7_13 : Rule := ⟨.basis, "民办中小学校和民办幼儿园的举办者", "按照学校安全防范有关规定", "配备专职保安员"⟩
theorem rule_a9a199b748f7_13 (e : Evidence) :
    review check_a9a199b748f7_13 e = .complete ↔ fulfilled check_a9a199b748f7_13 e :=
  complete_iff check_a9a199b748f7_13 e
example : tests check_a9a199b748f7_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十一条（节选）　学生有特异体质、特定疾病或者其他生理、心理异常状况的，其家长应当及时书面告知学校。
及时办理
-/
def check_a9a199b748f7_21 : Rule := ⟨.time, "学生有特异体质、特定疾病或者其他生理、心理异常状况的，其家长", "及时", "书面告知学校"⟩
theorem rule_a9a199b748f7_21 (e : Evidence) :
    review check_a9a199b748f7_21 e = .complete ↔ fulfilled check_a9a199b748f7_21 e :=
  complete_iff check_a9a199b748f7_21 e
example : tests check_a9a199b748f7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十五条（节选）　发生安全事故，学校应当立即启动处置预案，
立即办理
-/
def check_a9a199b748f7_45 : Rule := ⟨.time, "发生安全事故，学校", "立即", "启动处置预案"⟩
theorem rule_a9a199b748f7_45 (e : Evidence) :
    review check_a9a199b748f7_45 e = .complete ↔ fulfilled check_a9a199b748f7_45 e :=
  complete_iff check_a9a199b748f7_45 e
example : tests check_a9a199b748f7_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十条（节选）　发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假或者不完整信息的，县级以上人民政府及其有关部门应当及时采取措施予以澄清。
及时办理
-/
def check_a9a199b748f7_50 : Rule := ⟨.time, "发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假或者不完整信息的，县级以上人民政府及其有关部门", "及时", "采取措施予以澄清"⟩
theorem rule_a9a199b748f7_50 (e : Evidence) :
    review check_a9a199b748f7_50 e = .complete ↔ fulfilled check_a9a199b748f7_50 e :=
  complete_iff check_a9a199b748f7_50 e
example : tests check_a9a199b748f7_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十六条（节选）　矿山、金属冶炼和用于生产、储存、装卸危险物品的建设项目的安全设施设计，应当按照国家有关规定报经有关部门审查，
依指定依据办理
-/
def check_f2944509df6c_26 : Rule := ⟨.basis, "矿山、金属冶炼和用于生产、储存、装卸危险物品的建设项目的安全设施设计，", "按照国家有关规定", "报经有关部门审查"⟩
theorem rule_f2944509df6c_26 (e : Evidence) :
    review check_f2944509df6c_26 e = .complete ↔ fulfilled check_f2944509df6c_26 e :=
  complete_iff check_f2944509df6c_26 e
example : tests check_f2944509df6c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第三十二条（节选）　治理方案、结果等情况应当及时向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告。
及时办理
-/
def check_f2944509df6c_32 : Rule := ⟨.time, "治理方案、结果等情况", "及时", "向负有安全生产监督管理职责的部门和职工大会或者职工代表大会报告"⟩
theorem rule_f2944509df6c_32 (e : Evidence) :
    review check_f2944509df6c_32 e = .complete ↔ fulfilled check_f2944509df6c_32 e :=
  complete_iff check_f2944509df6c_32 e
example : tests check_f2944509df6c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门和乡镇人民政府、街道办事处、功能区管理机构，应当每年至少组织一次应急救援预案演练。
逐年办理
-/
def check_f2944509df6c_63 : Rule := ⟨.period, "县级以上人民政府及其有关部门和乡镇人民政府、街道办事处、功能区管理机构，", "每年", "至少组织一次应急救援预案演练"⟩
theorem rule_f2944509df6c_63 (e : Evidence) :
    review check_f2944509df6c_63 e = .complete ↔ fulfilled check_f2944509df6c_63 e :=
  complete_iff check_f2944509df6c_63 e
example : tests check_f2944509df6c_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十六条（节选）　有关人民政府和负有安全生产监督管理职责的部门以及有关机构、单位接到生产安全事故报告后，应当立即启动应急救援预案，
立即办理
-/
def check_f2944509df6c_66 : Rule := ⟨.time, "有关人民政府和负有安全生产监督管理职责的部门以及有关机构、单位接到生产安全事故报告后，", "立即", "启动应急救援预案"⟩
theorem rule_f2944509df6c_66 (e : Evidence) :
    review check_f2944509df6c_66 e = .complete ↔ fulfilled check_f2944509df6c_66 e :=
  complete_iff check_f2944509df6c_66 e
example : tests check_f2944509df6c_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十九条（节选）　生产安全事故调查组在事故调查中，发现事故责任单位及其有关人员涉嫌犯罪的，应当及时将有关线索移送司法机关处理；
及时办理
-/
def check_f2944509df6c_69 : Rule := ⟨.time, "生产安全事故调查组在事故调查中，发现事故责任单位及其有关人员涉嫌犯罪的，", "及时", "将有关线索移送司法机关处理"⟩
theorem rule_f2944509df6c_69 (e : Evidence) :
    review check_f2944509df6c_69 e = .complete ↔ fulfilled check_f2944509df6c_69 e :=
  complete_iff check_f2944509df6c_69 e
example : tests check_f2944509df6c_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十条（节选）　宗教团体的成立、变更和注销，应当按照国家社会团体管理的有关规定办理登记手续。
依指定依据办理
-/
def check_7c497a7af6eb_10 : Rule := ⟨.basis, "宗教团体的成立、变更和注销，", "按照国家社会团体管理的有关规定", "办理登记手续"⟩
theorem rule_7c497a7af6eb_10 (e : Evidence) :
    review check_7c497a7af6eb_10 e = .complete ↔ fulfilled check_7c497a7af6eb_10 e :=
  complete_iff check_7c497a7af6eb_10 e
example : tests check_7c497a7af6eb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十四条（节选）　代表审议发言中提出的有关具体问题，能当场答复的，有关机关、组织应当当场予以答复；
当场办理
-/
def check_23bea56af515_14 : Rule := ⟨.time, "代表审议发言中提出的有关具体问题，能当场答复的，有关机关、组织", "当场", "予以答复"⟩
theorem rule_23bea56af515_14 (e : Evidence) :
    review check_23bea56af515_14 e = .complete ↔ fulfilled check_23bea56af515_14 e :=
  complete_iff check_23bea56af515_14 e
example : tests check_23bea56af515_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十九条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_23bea56af515_39 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_23bea56af515_39 (e : Evidence) :
    review check_23bea56af515_39 e = .complete ↔ fulfilled check_23bea56af515_39 e :=
  complete_iff check_23bea56af515_39 e
example : tests check_23bea56af515_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十七条（节选）　县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_23bea56af515_47 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_23bea56af515_47 (e : Evidence) :
    review check_23bea56af515_47 e = .complete ↔ fulfilled check_23bea56af515_47 e :=
  complete_iff check_23bea56af515_47 e
example : tests check_23bea56af515_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第十七条（节选）　教育行政部门应当会同卫生行政部门对三十六岁以上或者具备中级以上专业技术职务的教师每二至三年进行一次健康检查；
会同办理
-/
def check_cf515eb8c550_17 : Rule := ⟨.joint, "教育行政部门", "会同卫生行政部门", "对三十六岁以上或者具备中级以上专业技术职务的教师每二至三年进行一次健康检查"⟩
theorem rule_cf515eb8c550_17 (e : Evidence) :
    review check_cf515eb8c550_17 e = .complete ↔ fulfilled check_cf515eb8c550_17 e :=
  complete_iff check_cf515eb8c550_17 e
example : tests check_cf515eb8c550_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十一条（节选）　捕捞许可证应当每年进行年审。
逐年办理
-/
def check_18009cbf8e22_21 : Rule := ⟨.period, "捕捞许可证", "每年", "进行年审"⟩
theorem rule_18009cbf8e22_21 (e : Evidence) :
    review check_18009cbf8e22_21 e = .complete ↔ fulfilled check_18009cbf8e22_21 e :=
  complete_iff check_18009cbf8e22_21 e
example : tests check_18009cbf8e22_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十二条（节选）　从事捕捞作业的单位和个人，必须按照捕捞许可证关于作业类型、场所、时限、渔具数量、捕捞品种以及捕捞限额的规定进行作业，
依指定依据办理
-/
def check_18009cbf8e22_22 : Rule := ⟨.basis, "从事捕捞作业的单位和个人，", "按照捕捞许可证关于作业类型、场所、时限、渔具数量、捕捞品种以及捕捞限额的规定", "进行作业"⟩
theorem rule_18009cbf8e22_22 (e : Evidence) :
    review check_18009cbf8e22_22 e = .complete ↔ fulfilled check_18009cbf8e22_22 e :=
  complete_iff check_18009cbf8e22_22 e
example : tests check_18009cbf8e22_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十三条（节选）　制造、更新改造、进口、购置渔船应当按照国家和省有关规定办理手续。
依指定依据办理
-/
def check_18009cbf8e22_23 : Rule := ⟨.basis, "制造、更新改造、进口、购置渔船", "按照国家和省有关规定", "办理手续"⟩
theorem rule_18009cbf8e22_23 (e : Evidence) :
    review check_18009cbf8e22_23 e = .complete ↔ fulfilled check_18009cbf8e22_23 e :=
  complete_iff check_18009cbf8e22_23 e
example : tests check_18009cbf8e22_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十条（节选）　煤矿建设工程项目应当按照有关招标投标的法律、法规规定实行公开招标，
依指定依据办理
-/
def check_f44f060c38a5_10 : Rule := ⟨.basis, "煤矿建设工程项目", "按照有关招标投标的法律、法规规定", "实行公开招标"⟩
theorem rule_f44f060c38a5_10 (e : Evidence) :
    review check_f44f060c38a5_10 e = .complete ↔ fulfilled check_f44f060c38a5_10 e :=
  complete_iff check_f44f060c38a5_10 e
example : tests check_f44f060c38a5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二十八条（节选）　发生煤矿伤亡事故，煤矿企业必须立即组织抢救，
立即办理
-/
def check_f44f060c38a5_28 : Rule := ⟨.time, "发生煤矿伤亡事故，煤矿企业", "立即", "组织抢救"⟩
theorem rule_f44f060c38a5_28 (e : Evidence) :
    review check_f44f060c38a5_28 e = .complete ↔ fulfilled check_f44f060c38a5_28 e :=
  complete_iff check_f44f060c38a5_28 e
example : tests check_f44f060c38a5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十八条（节选）　农村公路防护、排水以及交通标志等交通安全和其他附属设施应当及时进行养护，
及时办理
-/
def check_f8d99323e4e3_28 : Rule := ⟨.time, "农村公路防护、排水以及交通标志等交通安全和其他附属设施", "及时", "进行养护"⟩
theorem rule_f8d99323e4e3_28 (e : Evidence) :
    review check_f8d99323e4e3_28 e = .complete ↔ fulfilled check_f8d99323e4e3_28 e :=
  complete_iff check_f8d99323e4e3_28 e
example : tests check_f8d99323e4e3_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十三条（节选）　对遮挡交通标志、交通信号灯和交通技术监控设备的树木，有关责任单位和个人应当及时进行修剪。
及时办理
-/
def check_f8d99323e4e3_33 : Rule := ⟨.time, "对遮挡交通标志、交通信号灯和交通技术监控设备的树木，有关责任单位和个人", "及时", "进行修剪"⟩
theorem rule_f8d99323e4e3_33 (e : Evidence) :
    review check_f8d99323e4e3_33 e = .complete ↔ fulfilled check_f8d99323e4e3_33 e :=
  complete_iff check_f8d99323e4e3_33 e
example : tests check_f8d99323e4e3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十七条（节选）　遇有异常天气时，应当及时启动应急预案，
及时办理
-/
def check_f8d99323e4e3_37 : Rule := ⟨.time, "遇有异常天气时，", "及时", "启动应急预案"⟩
theorem rule_f8d99323e4e3_37 (e : Evidence) :
    review check_f8d99323e4e3_37 e = .complete ↔ fulfilled check_f8d99323e4e3_37 e :=
  complete_iff check_f8d99323e4e3_37 e
example : tests check_f8d99323e4e3_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第六条（节选）　受风暴潮威胁的沿海地区的县级以上人民政府水行政主管部门应当会同有关部门编制本地区的防御风暴潮方案，
会同办理
-/
def check_765f52c60101_6 : Rule := ⟨.joint, "受风暴潮威胁的沿海地区的县级以上人民政府水行政主管部门", "会同有关部门", "编制本地区的防御风暴潮方案"⟩
theorem rule_765f52c60101_6 (e : Evidence) :
    review check_765f52c60101_6 e = .complete ↔ fulfilled check_765f52c60101_6 e :=
  complete_iff check_765f52c60101_6 e
example : tests check_765f52c60101_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十一条（节选）　因引、蓄黄河水造成的河道淤积，应当定期进行清淤疏浚，
周期办理
-/
def check_765f52c60101_11 : Rule := ⟨.period, "因引、蓄黄河水造成的河道淤积，", "定期", "进行清淤疏浚"⟩
theorem rule_765f52c60101_11 (e : Evidence) :
    review check_765f52c60101_11 e = .complete ↔ fulfilled check_765f52c60101_11 e :=
  complete_iff check_765f52c60101_11 e
example : tests check_765f52c60101_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第三条（节选）　公民依法行使集会、游行、示威的权利，各级人民政府应当依照《集会游行示威法》和本办法的规定予以保障。
依指定依据办理
-/
def check_97c81e100efc_3 : Rule := ⟨.basis, "公民依法行使集会、游行、示威的权利，各级人民政府", "依照《集会游行示威法》和本办法的规定", "予以保障"⟩
theorem rule_97c81e100efc_3 (e : Evidence) :
    review check_97c81e100efc_3 e = .complete ↔ fulfilled check_97c81e100efc_3 e :=
  complete_iff check_97c81e100efc_3 e
example : tests check_97c81e100efc_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十四条（节选）　家庭教育指导机构应当及时向有需求的家庭提供服务。
及时办理
-/
def check_472da91e071c_24 : Rule := ⟨.time, "家庭教育指导机构", "及时", "向有需求的家庭提供服务"⟩
theorem rule_472da91e071c_24 (e : Evidence) :
    review check_472da91e071c_24 e = .complete ↔ fulfilled check_472da91e071c_24 e :=
  complete_iff check_472da91e071c_24 e
example : tests check_472da91e071c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十三条（节选）　学校发现未成年人严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_472da91e071c_33 : Rule := ⟨.time, "学校发现未成年人严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_472da91e071c_33 (e : Evidence) :
    review check_472da91e071c_33 e = .complete ↔ fulfilled check_472da91e071c_33 e :=
  complete_iff check_472da91e071c_33 e
example : tests check_472da91e071c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地、法治教育实践基地每年应当定期开展公益性家庭教育宣传、指导服务，
周期办理
-/
def check_472da91e071c_40 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地、法治教育实践基地每年", "定期", "开展公益性家庭教育宣传、指导服务"⟩
theorem rule_472da91e071c_40 (e : Evidence) :
    review check_472da91e071c_40 e = .complete ↔ fulfilled check_472da91e071c_40 e :=
  complete_iff check_472da91e071c_40 e
example : tests check_472da91e071c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十七条（节选）　学校和有关部门应当及时对未成年人的父母或者其他监护人进行家庭教育指导。
及时办理
-/
def check_472da91e071c_47 : Rule := ⟨.time, "学校和有关部门", "及时", "对未成年人的父母或者其他监护人进行家庭教育指导"⟩
theorem rule_472da91e071c_47 (e : Evidence) :
    review check_472da91e071c_47 e = .complete ↔ fulfilled check_472da91e071c_47 e :=
  complete_iff check_472da91e071c_47 e
example : tests check_472da91e071c_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十二条（节选）　重大建设工程和可能发生严重次生灾害的建设工程，其建设单位应当按照国家和省的规定开展地震安全性评价。
依指定依据办理
-/
def check_6d8e39b17234_12 : Rule := ⟨.basis, "重大建设工程和可能发生严重次生灾害的建设工程，其建设单位", "按照国家和省的规定", "开展地震安全性评价"⟩
theorem rule_6d8e39b17234_12 (e : Evidence) :
    review check_6d8e39b17234_12 e = .complete ↔ fulfilled check_6d8e39b17234_12 e :=
  complete_iff check_6d8e39b17234_12 e
example : tests check_6d8e39b17234_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十七条（节选）　归侨学生、归侨子女和华侨在国内的子女报考普通高中、中等职业学校、职业培训机构和普通高等学校，招生录取时录取分数应当按照国家和省有关规定给予照顾。
依指定依据办理
-/
def check_91da483a32ec_17 : Rule := ⟨.basis, "归侨学生、归侨子女和华侨在国内的子女报考普通高中、中等职业学校、职业培训机构和普通高等学校，招生录取时录取分数", "按照国家和省有关规定", "给予照顾"⟩
theorem rule_91da483a32ec_17 (e : Evidence) :
    review check_91da483a32ec_17 e = .complete ↔ fulfilled check_91da483a32ec_17 e :=
  complete_iff check_91da483a32ec_17 e
example : tests check_91da483a32ec_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十八条（节选）　归侨、侨眷申请自费出境学习、讲学，或者因经商出境，所在单位和有关部门应当及时办理相关手续。
及时办理
-/
def check_91da483a32ec_18 : Rule := ⟨.time, "归侨、侨眷申请自费出境学习、讲学，或者因经商出境，所在单位和有关部门", "及时", "办理相关手续"⟩
theorem rule_91da483a32ec_18 (e : Evidence) :
    review check_91da483a32ec_18 e = .complete ↔ fulfilled check_91da483a32ec_18 e :=
  complete_iff check_91da483a32ec_18 e
example : tests check_91da483a32ec_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十六条（节选）　对男满六十周岁、女满五十周岁且无养老金、退休金收入，或者孤寡残疾、患有重大疾病的归侨，当地人民政府应当按照有关规定给予生活困难补助。
依指定依据办理
-/
def check_91da483a32ec_26 : Rule := ⟨.basis, "对男满六十周岁、女满五十周岁且无养老金、退休金收入，或者孤寡残疾、患有重大疾病的归侨，当地人民政府", "按照有关规定", "给予生活困难补助"⟩
theorem rule_91da483a32ec_26 (e : Evidence) :
    review check_91da483a32ec_26 e = .complete ↔ fulfilled check_91da483a32ec_26 e :=
  complete_iff check_91da483a32ec_26 e
example : tests check_91da483a32ec_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十条（节选）　应征公民接受有关审查和体格检查时，应当如实反映情况，
如实提供
-/
def check_75da99fbd1ba_10 : Rule := ⟨.truthful, "应征公民接受有关审查和体格检查时，", "如实", "反映情况"⟩
theorem rule_75da99fbd1ba_10 (e : Evidence) :
    review check_75da99fbd1ba_10 e = .complete ↔ fulfilled check_75da99fbd1ba_10 e :=
  complete_iff check_75da99fbd1ba_10 e
example : tests check_75da99fbd1ba_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十一条（节选）　有关单位和个人，必须如实提供应征公民及其亲属的政治表现和有关情况，
如实提供
-/
def check_75da99fbd1ba_11 : Rule := ⟨.truthful, "有关单位和个人，", "如实", "提供应征公民及其亲属的政治表现和有关情况"⟩
theorem rule_75da99fbd1ba_11 (e : Evidence) :
    review check_75da99fbd1ba_11 e = .complete ↔ fulfilled check_75da99fbd1ba_11 e :=
  complete_iff check_75da99fbd1ba_11 e
example : tests check_75da99fbd1ba_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三十八条（节选）　县级以上人民政府财政部门和税务机关，应当及时落实国家规定的资源综合利用、清洁生产等税收优惠政策。
及时办理
-/
def check_9a5819594652_38 : Rule := ⟨.time, "县级以上人民政府财政部门和税务机关，", "及时", "落实国家规定的资源综合利用、清洁生产等税收优惠政策"⟩
theorem rule_9a5819594652_38 (e : Evidence) :
    review check_9a5819594652_38 e = .complete ↔ fulfilled check_9a5819594652_38 e :=
  complete_iff check_9a5819594652_38 e
example : tests check_9a5819594652_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第七条（节选）　申请登记或者认定慈善组织，应当如实提供相关材料。
如实提供
-/
def check_5f75e283cdf8_7 : Rule := ⟨.truthful, "申请登记或者认定慈善组织，", "如实", "提供相关材料"⟩
theorem rule_5f75e283cdf8_7 (e : Evidence) :
    review check_5f75e283cdf8_7 e = .complete ↔ fulfilled check_5f75e283cdf8_7 e :=
  complete_iff check_5f75e283cdf8_7 e
example : tests check_5f75e283cdf8_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十条（节选）　开展定向募捐应当及时向捐赠人告知募捐情况、募得款物的管理使用情况，
及时办理
-/
def check_5f75e283cdf8_20 : Rule := ⟨.time, "开展定向募捐", "及时", "向捐赠人告知募捐情况、募得款物的管理使用情况"⟩
theorem rule_5f75e283cdf8_20 (e : Evidence) :
    review check_5f75e283cdf8_20 e = .complete ↔ fulfilled check_5f75e283cdf8_20 e :=
  complete_iff check_5f75e283cdf8_20 e
example : tests check_5f75e283cdf8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第五十三条（节选）　旅游经营者组织可能危及旅游者人身和财产安全的旅游活动，应当书面告知旅游者，
书面方式
-/
def check_09bd5585ebde_53 : Rule := ⟨.written, "旅游经营者组织可能危及旅游者人身和财产安全的旅游活动，", "书面", "告知旅游者"⟩
theorem rule_09bd5585ebde_53 (e : Evidence) :
    review check_09bd5585ebde_53 e = .complete ↔ fulfilled check_09bd5585ebde_53 e :=
  complete_iff check_09bd5585ebde_53 e
example : tests check_09bd5585ebde_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十一条（节选）　中央驻鲁单位和省直有关部门，对国家分配给本系统使用的无线电专用频率，应当及时制定相应的实施方案，
及时办理
-/
def check_64bbfdf49564_11 : Rule := ⟨.time, "中央驻鲁单位和省直有关部门，对国家分配给本系统使用的无线电专用频率，", "及时", "制定相应的实施方案"⟩
theorem rule_64bbfdf49564_11 (e : Evidence) :
    review check_64bbfdf49564_11 e = .complete ↔ fulfilled check_64bbfdf49564_11 e :=
  complete_iff check_64bbfdf49564_11 e
example : tests check_64bbfdf49564_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十三条（节选）　设置、使用无线电台（站）的单位和个人，应当定期对相关设备进行维护和管理，
周期办理
-/
def check_64bbfdf49564_23 : Rule := ⟨.period, "设置、使用无线电台（站）的单位和个人，", "定期", "对相关设备进行维护和管理"⟩
theorem rule_64bbfdf49564_23 (e : Evidence) :
    review check_64bbfdf49564_23 e = .complete ↔ fulfilled check_64bbfdf49564_23 e :=
  complete_iff check_64bbfdf49564_23 e
example : tests check_64bbfdf49564_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_bb709dcc5de3_7 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_bb709dcc5de3_7 (e : Evidence) :
    review check_bb709dcc5de3_7 e = .complete ↔ fulfilled check_bb709dcc5de3_7 e :=
  complete_iff check_bb709dcc5de3_7 e
example : tests check_bb709dcc5de3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十五条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取医疗救治、心理疏导、隐私保护等相关措施。
及时办理
-/
def check_bb709dcc5de3_25 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取医疗救治、心理疏导、隐私保护等相关措施"⟩
theorem rule_bb709dcc5de3_25 (e : Evidence) :
    review check_bb709dcc5de3_25 e = .complete ↔ fulfilled check_bb709dcc5de3_25 e :=
  complete_iff check_bb709dcc5de3_25 e
example : tests check_bb709dcc5de3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十四条（节选）　学校、幼儿园发现周边设置法律法规规定的不适宜未成年人活动的场所或者销售网点，应当及时采取应对措施，
及时办理
-/
def check_bb709dcc5de3_34 : Rule := ⟨.time, "学校、幼儿园发现周边设置法律法规规定的不适宜未成年人活动的场所或者销售网点，", "及时", "采取应对措施"⟩
theorem rule_bb709dcc5de3_34 (e : Evidence) :
    review check_bb709dcc5de3_34 e = .complete ↔ fulfilled check_bb709dcc5de3_34 e :=
  complete_iff check_bb709dcc5de3_34 e
example : tests check_bb709dcc5de3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十四条（节选）　县级以上人民政府标准化行政主管部门和有关部门应当向社会公开举报、投诉的方式，
社会公开
-/
def check_9a2c971c9263_34 : Rule := ⟨.publicNotice, "县级以上人民政府标准化行政主管部门和有关部门", "向社会", "公开举报、投诉的方式"⟩
theorem rule_9a2c971c9263_34 (e : Evidence) :
    review check_9a2c971c9263_34 e = .complete ↔ fulfilled check_9a2c971c9263_34 e :=
  complete_iff check_9a2c971c9263_34 e
example : tests check_9a2c971c9263_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十八条（节选）　设区的市、县（市、区）综合档案馆应当定期向省档案资料目录信息中心报送档案资料目录，
周期办理
-/
def check_053f8eff7652_28 : Rule := ⟨.period, "设区的市、县（市、区）综合档案馆", "定期", "向省档案资料目录信息中心报送档案资料目录"⟩
theorem rule_053f8eff7652_28 (e : Evidence) :
    review check_053f8eff7652_28 e = .complete ↔ fulfilled check_053f8eff7652_28 e :=
  complete_iff check_053f8eff7652_28 e
example : tests check_053f8eff7652_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十九条（节选）　各级国家机关、社会团体、事业单位应当根据省有关规定向同级综合档案馆和现行文件服务中心移交各类非保密的现行文件。
依指定依据办理
-/
def check_053f8eff7652_29 : Rule := ⟨.basis, "各级国家机关、社会团体、事业单位", "根据省有关规定", "向同级综合档案馆和现行文件服务中心移交各类非保密的现行文件"⟩
theorem rule_053f8eff7652_29 (e : Evidence) :
    review check_053f8eff7652_29 e = .complete ↔ fulfilled check_053f8eff7652_29 e :=
  complete_iff check_053f8eff7652_29 e
example : tests check_053f8eff7652_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第十九条（节选）　发生自然灾害、意外伤害、公共安全事件等可能影响学生心理健康的事件，学校应当及时组织专业人员对学生进行心理援助。
及时办理
-/
def check_3fb46c567450_19 : Rule := ⟨.time, "发生自然灾害、意外伤害、公共安全事件等可能影响学生心理健康的事件，学校", "及时", "组织专业人员对学生进行心理援助"⟩
theorem rule_3fb46c567450_19 (e : Evidence) :
    review check_3fb46c567450_19 e = .complete ↔ fulfilled check_3fb46c567450_19 e :=
  complete_iff check_3fb46c567450_19 e
example : tests check_3fb46c567450_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五十八条（节选）　残疾人联合会应当及时汇总、发布残疾人康复救助等有关规定以及残疾人康复机构地址、联系方式、服务类别等信息，
及时办理
-/
def check_3fb46c567450_58 : Rule := ⟨.time, "残疾人联合会", "及时", "汇总、发布残疾人康复救助等有关规定以及残疾人康复机构地址、联系方式、服务类别等信息"⟩
theorem rule_3fb46c567450_58 (e : Evidence) :
    review check_3fb46c567450_58 e = .complete ↔ fulfilled check_3fb46c567450_58 e :=
  complete_iff check_3fb46c567450_58 e
example : tests check_3fb46c567450_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第十五条（节选）　国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目，应当按照国家有关规定进行气候可行性论证。
依指定依据办理
-/
def check_a4432ed75afa_15 : Rule := ⟨.basis, "国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目，", "按照国家有关规定", "进行气候可行性论证"⟩
theorem rule_a4432ed75afa_15 (e : Evidence) :
    review check_a4432ed75afa_15 e = .complete ↔ fulfilled check_a4432ed75afa_15 e :=
  complete_iff check_a4432ed75afa_15 e
example : tests check_a4432ed75afa_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第八条（节选）　气象灾害应急预案的启动和终止，应当及时向社会公布，
及时办理
-/
def check_be091daf549b_8 : Rule := ⟨.time, "气象灾害应急预案的启动和终止，", "及时", "向社会公布"⟩
theorem rule_be091daf549b_8 (e : Evidence) :
    review check_be091daf549b_8 e = .complete ↔ fulfilled check_be091daf549b_8 e :=
  complete_iff check_be091daf549b_8 e
example : tests check_be091daf549b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十五条（节选）　各级广播、电视台站、人民政府指定的报纸、网站等媒体，应当及时播发当地气象主管机构所属的气象台站直接提供的天气、气候灾害的预报、警报、预警信号和气象主管机构与其他有关部门联合发布的气象次生、衍生灾害的预报、警报，
及时办理
-/
def check_be091daf549b_15 : Rule := ⟨.time, "各级广播、电视台站、人民政府指定的报纸、网站等媒体，", "及时", "播发当地气象主管机构所属的气象台站直接提供的天气、气候灾害的预报、警报、预警信号和气象主管机构与其他有关部门联合发布的气象次生、衍生灾害的预报、警报"⟩
theorem rule_be091daf549b_15 (e : Evidence) :
    review check_be091daf549b_15 e = .complete ↔ fulfilled check_be091daf549b_15 e :=
  complete_iff check_be091daf549b_15 e
example : tests check_be091daf549b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十六条（节选）　乡镇人民政府、街道办事处以及居民委员会、村民委员会，在收到气象灾害预警信息后，应当及时采取措施向辖区内公众广泛传播。
及时办理
-/
def check_be091daf549b_16 : Rule := ⟨.time, "乡镇人民政府、街道办事处以及居民委员会、村民委员会，在收到气象灾害预警信息后，", "及时", "采取措施向辖区内公众广泛传播"⟩
theorem rule_be091daf549b_16 (e : Evidence) :
    review check_be091daf549b_16 e = .complete ↔ fulfilled check_be091daf549b_16 e :=
  complete_iff check_be091daf549b_16 e
example : tests check_be091daf549b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十八条（节选）　发现气象灾害的单位和个人，应当立即向当地人民政府或者气象主管机构、其他有关部门报告。
立即办理
-/
def check_be091daf549b_28 : Rule := ⟨.time, "发现气象灾害的单位和个人，", "立即", "向当地人民政府或者气象主管机构、其他有关部门报告"⟩
theorem rule_be091daf549b_28 (e : Evidence) :
    review check_be091daf549b_28 e = .complete ↔ fulfilled check_be091daf549b_28 e :=
  complete_iff check_be091daf549b_28 e
example : tests check_be091daf549b_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十条（节选）　新建、改建、扩建直接或者间接向水体排放污染物的建设项目，需要依法进行生态环境影响评价的，应当按照国家规定开展并在设计、建设和生产过程中落实生态环境影响报告书、生态环境影响报告表和审批意见。
依指定依据办理
-/
def check_8979e7549857_20 : Rule := ⟨.basis, "新建、改建、扩建直接或者间接向水体排放污染物的建设项目，需要依法进行生态环境影响评价的，", "按照国家规定", "开展并在设计、建设和生产过程中落实生态环境影响报告书、生态环境影响报告表和审批意见"⟩
theorem rule_8979e7549857_20 (e : Evidence) :
    review check_8979e7549857_20 e = .complete ↔ fulfilled check_8979e7549857_20 e :=
  complete_iff check_8979e7549857_20 e
example : tests check_8979e7549857_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第七十一条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，应当立即启动应急预案，
立即办理
-/
def check_8979e7549857_71 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，", "立即", "启动应急预案"⟩
theorem rule_8979e7549857_71 (e : Evidence) :
    review check_8979e7549857_71 e = .complete ↔ fulfilled check_8979e7549857_71 e :=
  complete_iff check_8979e7549857_71 e
example : tests check_8979e7549857_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第七十三条（节选）　突发水污染事故应急处置工作结束后，所在地县级以上人民政府应当立即组织有关部门开展突发水污染事故调查，
立即办理
-/
def check_8979e7549857_73 : Rule := ⟨.time, "突发水污染事故应急处置工作结束后，所在地县级以上人民政府", "立即", "组织有关部门开展突发水污染事故调查"⟩
theorem rule_8979e7549857_73 (e : Evidence) :
    review check_8979e7549857_73 e = .complete ↔ fulfilled check_8979e7549857_73 e :=
  complete_iff check_8979e7549857_73 e
example : tests check_8979e7549857_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十四条（节选）　省人民政府水行政主管部门应当会同自然资源等有关部门组织开展地下水调查评价和比较复核工作，
会同办理
-/
def check_c2914e3a6f34_24 : Rule := ⟨.joint, "省人民政府水行政主管部门", "会同自然资源等有关部门", "组织开展地下水调查评价和比较复核工作"⟩
theorem rule_c2914e3a6f34_24 (e : Evidence) :
    review check_c2914e3a6f34_24 e = .complete ↔ fulfilled check_c2914e3a6f34_24 e :=
  complete_iff check_c2914e3a6f34_24 e
example : tests check_c2914e3a6f34_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十四条（节选）　因水资源变化造成堵航、断航的，省或者设区的市人民政府应当及时组织协调当地人民政府、有关部门和流域管理机构调配水资源，
及时办理
-/
def check_be691cf34257_14 : Rule := ⟨.time, "因水资源变化造成堵航、断航的，省或者设区的市人民政府", "及时", "组织协调当地人民政府、有关部门和流域管理机构调配水资源"⟩
theorem rule_be691cf34257_14 (e : Evidence) :
    review check_be691cf34257_14 e = .complete ↔ fulfilled check_be691cf34257_14 e :=
  complete_iff check_be691cf34257_14 e
example : tests check_be691cf34257_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十五条（节选）　船闸应当定期保养、维护，
周期办理
-/
def check_be691cf34257_15 : Rule := ⟨.period, "船闸", "定期", "保养、维护"⟩
theorem rule_be691cf34257_15 (e : Evidence) :
    review check_be691cf34257_15 e = .complete ↔ fulfilled check_be691cf34257_15 e :=
  complete_iff check_be691cf34257_15 e
example : tests check_be691cf34257_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十八条（节选）　港口建设项目应当按照国家和省有关规定办理审批、核准或者备案手续。
依指定依据办理
-/
def check_be691cf34257_18 : Rule := ⟨.basis, "港口建设项目", "按照国家和省有关规定", "办理审批、核准或者备案手续"⟩
theorem rule_be691cf34257_18 (e : Evidence) :
    review check_be691cf34257_18 e = .complete ↔ fulfilled check_be691cf34257_18 e :=
  complete_iff check_be691cf34257_18 e
example : tests check_be691cf34257_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第三十七条（节选）　内河运输船舶应当按照有关规定设置生活污水、垃圾处理或者收集设施，
依指定依据办理
-/
def check_be691cf34257_37 : Rule := ⟨.basis, "内河运输船舶", "按照有关规定", "设置生活污水、垃圾处理或者收集设施"⟩
theorem rule_be691cf34257_37 (e : Evidence) :
    review check_be691cf34257_37 e = .complete ↔ fulfilled check_be691cf34257_37 e :=
  complete_iff check_be691cf34257_37 e
example : tests check_be691cf34257_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第二十七条（节选）　超限超载货物运输车辆故意堵塞或者强行通过收费站，扰乱通行秩序的，高速公路经营管理单位应当及时报告当地公安机关依法处理。
及时办理
-/
def check_766ff4c17d8e_27 : Rule := ⟨.time, "超限超载货物运输车辆故意堵塞或者强行通过收费站，扰乱通行秩序的，高速公路经营管理单位", "及时", "报告当地公安机关依法处理"⟩
theorem rule_766ff4c17d8e_27 (e : Evidence) :
    review check_766ff4c17d8e_27 e = .complete ↔ fulfilled check_766ff4c17d8e_27 e :=
  complete_iff check_766ff4c17d8e_27 e
example : tests check_766ff4c17d8e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第七条（节选）　对在测绘地理信息科技创新、进步和测绘地理信息共享应用中做出突出贡献的单位和个人，县级以上人民政府及其有关部门应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_c01ec17fe3ce_7 : Rule := ⟨.basis, "对在测绘地理信息科技创新、进步和测绘地理信息共享应用中做出突出贡献的单位和个人，县级以上人民政府及其有关部门", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_c01ec17fe3ce_7 (e : Evidence) :
    review check_c01ec17fe3ce_7 e = .complete ↔ fulfilled check_c01ec17fe3ce_7 e :=
  complete_iff check_c01ec17fe3ce_7 e
example : tests check_c01ec17fe3ce_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十四条（节选）　船舶、设施、民用航空器应当按照国家和省有关规定配备海上报警、救生、消防、导航等设施、设备，
依指定依据办理
-/
def check_b778c354ebb3_44 : Rule := ⟨.basis, "船舶、设施、民用航空器", "按照国家和省有关规定", "配备海上报警、救生、消防、导航等设施、设备"⟩
theorem rule_b778c354ebb3_44 (e : Evidence) :
    review check_b778c354ebb3_44 e = .complete ↔ fulfilled check_b778c354ebb3_44 e :=
  complete_iff check_b778c354ebb3_44 e
example : tests check_b778c354ebb3_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十七条（节选）　海上搜救中心应当定期组织开展海上搜寻救助演习、演练和业务培训。
周期办理
-/
def check_b778c354ebb3_47 : Rule := ⟨.period, "海上搜救中心", "定期", "组织开展海上搜寻救助演习、演练和业务培训"⟩
theorem rule_b778c354ebb3_47 (e : Evidence) :
    review check_b778c354ebb3_47 e = .complete ↔ fulfilled check_b778c354ebb3_47 e :=
  complete_iff check_b778c354ebb3_47 e
example : tests check_b778c354ebb3_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十七条（节选）　经营者发现或者有事实证明其提供的商品或者服务存在缺陷，有可能对消费者人身、财产安全造成危害的，应当立即报告有关部门和告知消费者，
立即办理
-/
def check_4ff885f9e29d_17 : Rule := ⟨.time, "经营者发现或者有事实证明其提供的商品或者服务存在缺陷，有可能对消费者人身、财产安全造成危害的，", "立即", "报告有关部门和告知消费者"⟩
theorem rule_4ff885f9e29d_17 (e : Evidence) :
    review check_4ff885f9e29d_17 e = .complete ↔ fulfilled check_4ff885f9e29d_17 e :=
  complete_iff check_4ff885f9e29d_17 e
example : tests check_4ff885f9e29d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十三条（节选）　县级以上人民政府有关部门发现并认定经营者提供的商品或者服务存在缺陷，可能对消费者人身、财产安全造成危害的，应当立即责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施。
立即办理
-/
def check_4ff885f9e29d_63 : Rule := ⟨.time, "县级以上人民政府有关部门发现并认定经营者提供的商品或者服务存在缺陷，可能对消费者人身、财产安全造成危害的，", "立即", "责令经营者采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施"⟩
theorem rule_4ff885f9e29d_63 (e : Evidence) :
    review check_4ff885f9e29d_63 e = .complete ↔ fulfilled check_4ff885f9e29d_63 e :=
  complete_iff check_4ff885f9e29d_63 e
example : tests check_4ff885f9e29d_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十九条（节选）　对按照国家工程建设消防技术标准需要进行消防设计的建设工程，建设单位应当按照有关规定办理消防设计审查、消防验收或者备案等手续。
依指定依据办理
-/
def check_ca9dd422bfcd_19 : Rule := ⟨.basis, "对按照国家工程建设消防技术标准需要进行消防设计的建设工程，建设单位", "按照有关规定", "办理消防设计审查、消防验收或者备案等手续"⟩
theorem rule_ca9dd422bfcd_19 (e : Evidence) :
    review check_ca9dd422bfcd_19 e = .complete ↔ fulfilled check_ca9dd422bfcd_19 e :=
  complete_iff check_ca9dd422bfcd_19 e
example : tests check_ca9dd422bfcd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十八条（节选）　对不听劝阻、制止的，应当及时向当地消防救援机构或者公安机关报告，
及时办理
-/
def check_ca9dd422bfcd_38 : Rule := ⟨.time, "对不听劝阻、制止的，", "及时", "向当地消防救援机构或者公安机关报告"⟩
theorem rule_ca9dd422bfcd_38 (e : Evidence) :
    review check_ca9dd422bfcd_38 e = .complete ↔ fulfilled check_ca9dd422bfcd_38 e :=
  complete_iff check_ca9dd422bfcd_38 e
example : tests check_ca9dd422bfcd_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十九条（节选）　逾期不维修、更新、改造，或者住宅小区和其他共用建筑未成立业主委员会、未确定管理人的，消防救援机构应当及时报告本级人民政府。
及时办理
-/
def check_ca9dd422bfcd_39 : Rule := ⟨.time, "逾期不维修、更新、改造，或者住宅小区和其他共用建筑未成立业主委员会、未确定管理人的，消防救援机构", "及时", "报告本级人民政府"⟩
theorem rule_ca9dd422bfcd_39 (e : Evidence) :
    review check_ca9dd422bfcd_39 e = .complete ↔ fulfilled check_ca9dd422bfcd_39 e :=
  complete_iff check_ca9dd422bfcd_39 e
example : tests check_ca9dd422bfcd_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十五条（节选）　指挥平台接到火警，应当立即调度消防队赶赴火灾现场。
立即办理
-/
def check_ca9dd422bfcd_55 : Rule := ⟨.time, "指挥平台接到火警，", "立即", "调度消防队赶赴火灾现场"⟩
theorem rule_ca9dd422bfcd_55 (e : Evidence) :
    review check_ca9dd422bfcd_55 e = .complete ↔ fulfilled check_ca9dd422bfcd_55 e :=
  complete_iff check_ca9dd422bfcd_55 e
example : tests check_ca9dd422bfcd_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十条（节选）　专业建设工程应当按照国家有关规定进行施工图设计文件审查、消防设计审查。
依指定依据办理
-/
def check_ca9dd422bfcd_60 : Rule := ⟨.basis, "专业建设工程", "按照国家有关规定", "进行施工图设计文件审查、消防设计审查"⟩
theorem rule_ca9dd422bfcd_60 (e : Evidence) :
    review check_ca9dd422bfcd_60 e = .complete ↔ fulfilled check_ca9dd422bfcd_60 e :=
  complete_iff check_ca9dd422bfcd_60 e
example : tests check_ca9dd422bfcd_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第三十七条（节选）　交通港口管理部门应当按照国家和省有关规定做好港口行政事业性收费的征收和管理工作，
依指定依据办理
-/
def check_4d5da570eeed_37 : Rule := ⟨.basis, "交通港口管理部门", "按照国家和省有关规定", "做好港口行政事业性收费的征收和管理工作"⟩
theorem rule_4d5da570eeed_37 (e : Evidence) :
    review check_4d5da570eeed_37 e = .complete ↔ fulfilled check_4d5da570eeed_37 e :=
  complete_iff check_4d5da570eeed_37 e
example : tests check_4d5da570eeed_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十条（节选）　业主委员会应当定期在物业服务区域内的显著位置书面公告专项维修资金的筹集使用及共有部分收益的账目等情况；
周期办理
-/
def check_4a45af942e52_50 : Rule := ⟨.period, "业主委员会", "定期", "在物业服务区域内的显著位置书面公告专项维修资金的筹集使用及共有部分收益的账目等情况"⟩
theorem rule_4a45af942e52_50 (e : Evidence) :
    review check_4a45af942e52_50 e = .complete ↔ fulfilled check_4a45af942e52_50 e :=
  complete_iff check_4a45af942e52_50 e
example : tests check_4a45af942e52_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十六条（节选）　业主专有部分出现危害安全、影响观瞻、妨碍公共利益及其他影响物业正常使用情形时，业主或者物业使用人应当及时养护、维修，
及时办理
-/
def check_4a45af942e52_66 : Rule := ⟨.time, "业主专有部分出现危害安全、影响观瞻、妨碍公共利益及其他影响物业正常使用情形时，业主或者物业使用人", "及时", "养护、维修"⟩
theorem rule_4a45af942e52_66 (e : Evidence) :
    review check_4a45af942e52_66 e = .complete ↔ fulfilled check_4a45af942e52_66 e :=
  complete_iff check_4a45af942e52_66 e
example : tests check_4a45af942e52_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十一条（节选）　生活垃圾焚烧处理设施产生的飞灰，应当按照国家和省有关危险废物的规定进行无害化处理。
依指定依据办理
-/
def check_199caf521fb5_31 : Rule := ⟨.basis, "生活垃圾焚烧处理设施产生的飞灰，", "按照国家和省有关危险废物的规定", "进行无害化处理"⟩
theorem rule_199caf521fb5_31 (e : Evidence) :
    review check_199caf521fb5_31 e = .complete ↔ fulfilled check_199caf521fb5_31 e :=
  complete_iff check_199caf521fb5_31 e
example : tests check_199caf521fb5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十六条（节选）　其他各有关部门应当及时向省人大财经委员会提交有关经济、金融、统计等综合性统计报表以及有关资料。
及时办理
-/
def check_effea198ecce_16 : Rule := ⟨.time, "其他各有关部门", "及时", "向省人大财经委员会提交有关经济、金融、统计等综合性统计报表以及有关资料"⟩
theorem rule_effea198ecce_16 (e : Evidence) :
    review check_effea198ecce_16 e = .complete ↔ fulfilled check_effea198ecce_16 e :=
  complete_iff check_effea198ecce_16 e
example : tests check_effea198ecce_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十九条（节选）　省政府对省级预算中重要的或者社会普遍关注的专项资金的收支和管理使用情况，应当每年至少向省人大常委会报告一次。
逐年办理
-/
def check_effea198ecce_19 : Rule := ⟨.period, "省政府对省级预算中重要的或者社会普遍关注的专项资金的收支和管理使用情况，", "每年", "至少向省人大常委会报告一次"⟩
theorem rule_effea198ecce_19 (e : Evidence) :
    review check_effea198ecce_19 e = .complete ↔ fulfilled check_effea198ecce_19 e :=
  complete_iff check_effea198ecce_19 e
example : tests check_effea198ecce_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第三十五条（节选）　发生管道事故的，管道企业应当立即启动企业管道事故应急预案，
立即办理
-/
def check_f8adb0b432aa_35 : Rule := ⟨.time, "发生管道事故的，管道企业", "立即", "启动企业管道事故应急预案"⟩
theorem rule_f8adb0b432aa_35 (e : Evidence) :
    review check_f8adb0b432aa_35 e = .complete ↔ fulfilled check_f8adb0b432aa_35 e :=
  complete_iff check_f8adb0b432aa_35 e
example : tests check_f8adb0b432aa_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十条（节选）　编制公共信用信息数据清单，应当向社会公开征求意见。
社会公开
-/
def check_f9a29fdd18d4_10 : Rule := ⟨.publicNotice, "编制公共信用信息数据清单，", "向社会", "公开征求意见"⟩
theorem rule_f9a29fdd18d4_10 (e : Evidence) :
    review check_f9a29fdd18d4_10 e = .complete ↔ fulfilled check_f9a29fdd18d4_10 e :=
  complete_iff check_f9a29fdd18d4_10 e
example : tests check_f9a29fdd18d4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
