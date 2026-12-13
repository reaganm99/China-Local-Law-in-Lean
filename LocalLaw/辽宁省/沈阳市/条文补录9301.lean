import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十二条（节选）　在历史文化街区内进行建设，必须遵守保护规划和下列规定：（一）符合保护规划确定保护的院落、街巷胡同的布局、格局和风貌要求；（二）按照沈阳的地理、气候特点和园林景观要求，采取科学的绿化方式，配植绿化植物；（三）在非建设地带，不得进行除绿化、道路及市政管线铺设之外的建设活动；（四）按照有关保护要求和技术规范，配置和完善历史文化街区内的市政基础设施。
按项核对办理要求
-/
def check_cdd50cb917f6_22 : Rule :=
  ⟨"在历史文化街区内进行建设，必须遵守保护规划和下列规定：", .duty, ["符合保护规划确定保护的院落、街巷胡同的布局、格局和风貌要求", "按照沈阳的地理、气候特点和园林景观要求，采取科学的绿化方式，配植绿化植物", "在非建设地带，不得进行除绿化、道路及市政管线铺设之外的建设活动", "按照有关保护要求和技术规范，配置和完善历史文化街区内的市政基础设施"]⟩
theorem rule_cdd50cb917f6_22 (i : Nat) (e : Evidence) :
    review check_cdd50cb917f6_22 i e = positive check_cdd50cb917f6_22.mode ↔
    e.scope check_cdd50cb917f6_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cdd50cb917f6_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cdd50cb917f6_22 i e
example : tests check_cdd50cb917f6_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第十八条（节选）　单位为职工缴存的住房公积金，按照下列规定列支：（一）机关在预算中列支；（二）事业单位由财政部门核定收支后，在预算或者费用中列支；（三）企业在成本中列支。
按项核对办理规定
-/
def check_6ea5e7686920_18 : Rule :=
  ⟨"单位为职工缴存的住房公积金，按照下列规定列支：", .standard, ["机关在预算中列支", "事业单位由财政部门核定收支后，在预算或者费用中列支", "企业在成本中列支"]⟩
theorem rule_6ea5e7686920_18 (i : Nat) (e : Evidence) :
    review check_6ea5e7686920_18 i e = positive check_6ea5e7686920_18.mode ↔
    e.scope check_6ea5e7686920_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ea5e7686920_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ea5e7686920_18 i e
example : tests check_6ea5e7686920_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十七条（节选）　禁止下列干扰中小企业正常生产经营活动或者侵犯中小企业合法权益的行为：（一）强制或者变相强制中小企业参加无法定依据的考核、评比、评优、达标、升级、排序等活动；（二）强制或者变相强制中小企业参加无法定依据的指定培训、指定服务、购买指定产品或者法律、法规规定以外的保险；（三）强制或者变相强制中小企业接受有偿新闻、征订报刊；（四）强制或者变相强制中小企业参加各类社会团体、提供赞助或者捐赠；（五）越权收费、超标准收费、自立项目收费、对同一收费项目在法定期限内重复收费，以及各类摊派；（六）在招标采购活动中，强制中小企业参与投标或者限制中小企业参与公平竞标；（七）没有法律、法规、规章依据或者没有明确监督检查事项的检查。
按项核对明列禁止
-/
def check_47043b4c55d2_37 : Rule :=
  ⟨"禁止下列干扰中小企业正常生产经营活动或者侵犯中小企业合法权益的行为：", .ban, ["强制或者变相强制中小企业参加无法定依据的考核、评比、评优、达标、升级、排序等活动", "强制或者变相强制中小企业参加无法定依据的指定培训、指定服务、购买指定产品或者法律、法规规定以外的保险", "强制或者变相强制中小企业接受有偿新闻、征订报刊", "强制或者变相强制中小企业参加各类社会团体、提供赞助或者捐赠", "越权收费、超标准收费、自立项目收费、对同一收费项目在法定期限内重复收费，以及各类摊派", "在招标采购活动中，强制中小企业参与投标或者限制中小企业参与公平竞标", "没有法律、法规、规章依据或者没有明确监督检查事项的检查"]⟩
theorem rule_47043b4c55d2_37 (i : Nat) (e : Evidence) :
    review check_47043b4c55d2_37 i e = positive check_47043b4c55d2_37.mode ↔
    e.scope check_47043b4c55d2_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47043b4c55d2_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_47043b4c55d2_37 i e
example : tests check_47043b4c55d2_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第七条（节选）　发生劳动争议，当事人可以到下列调解组织申请调解：（一）本企业劳动争议调解委员会；（二）劳动合同履行地或者用人单位所在地的依法设立的基层人民调解委员会；（三）在劳动合同履行地或者用人单位所在地的乡镇、街道设立的具有劳动争议调解职能的组织；（四）劳动合同履行地或者用人单位所在地的行业性劳动争议调解组织；（五）其他依法设立的具有劳动争议调解职能的组织。
按项核对可选方式
-/
def check_e4657d5ccd5d_7 : Rule :=
  ⟨"发生劳动争议，当事人可以到下列调解组织申请调解：", .option, ["本企业劳动争议调解委员会", "劳动合同履行地或者用人单位所在地的依法设立的基层人民调解委员会", "在劳动合同履行地或者用人单位所在地的乡镇、街道设立的具有劳动争议调解职能的组织", "劳动合同履行地或者用人单位所在地的行业性劳动争议调解组织", "其他依法设立的具有劳动争议调解职能的组织"]⟩
theorem rule_e4657d5ccd5d_7 (i : Nat) (e : Evidence) :
    review check_e4657d5ccd5d_7 i e = positive check_e4657d5ccd5d_7.mode ↔
    e.scope check_e4657d5ccd5d_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4657d5ccd5d_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4657d5ccd5d_7 i e
example : tests check_e4657d5ccd5d_7 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十五条（节选）　编制一张蓝图应当遵循下列程序：(一)组织各相关部门整理涉及空间的规划的基础数据；(二)组织相关部门按照一张蓝图的数据标准进行校核;(三)编制形成一张蓝图;(四)报送市人民政府审查。
按项核对办理要求
-/
def check_0126f2501054_15 : Rule :=
  ⟨"编制一张蓝图应当遵循下列程序：", .duty, ["组织各相关部门整理涉及空间的规划的基础数据", "组织相关部门按照一张蓝图的数据标准进行校核", "编制形成一张蓝图", "报送市人民政府审查"]⟩
theorem rule_0126f2501054_15 (i : Nat) (e : Evidence) :
    review check_0126f2501054_15 i e = positive check_0126f2501054_15.mode ↔
    e.scope check_0126f2501054_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0126f2501054_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0126f2501054_15 i e
example : tests check_0126f2501054_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十三条（节选）　综合督导和专项督导按下列程序进行：（一）制定督导方案；（二）下达督导提纲；（三）组织实施督导；（四）形成督导结果报告，向本级人民政府报告并通报被督导单位。
按项核对办理规定
-/
def check_93e1e9685eff_13 : Rule :=
  ⟨"综合督导和专项督导按下列程序进行：", .standard, ["制定督导方案", "下达督导提纲", "组织实施督导", "形成督导结果报告，向本级人民政府报告并通报被督导单位"]⟩
theorem rule_93e1e9685eff_13 (i : Nat) (e : Evidence) :
    review check_93e1e9685eff_13 i e = positive check_93e1e9685eff_13.mode ↔
    e.scope check_93e1e9685eff_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93e1e9685eff_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93e1e9685eff_13 i e
example : tests check_93e1e9685eff_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十条（节选）　林地保护利用专项规划应当体现以下目标要求：（一）林地总量适度增加；（二）森林保有量、森林蓄积量、森林覆盖率等指标适度增长；（三）林地保护利用结构逐步优化；（四）林地生产力明显提高；（五）建设项目占用林地规模逐步得到严格控制。
按项核对办理要求
-/
def check_ea5a2d1917e1_10 : Rule :=
  ⟨"林地保护利用专项规划应当体现以下目标要求：", .duty, ["林地总量适度增加", "森林保有量、森林蓄积量、森林覆盖率等指标适度增长", "林地保护利用结构逐步优化", "林地生产力明显提高", "建设项目占用林地规模逐步得到严格控制"]⟩
theorem rule_ea5a2d1917e1_10 (i : Nat) (e : Evidence) :
    review check_ea5a2d1917e1_10 i e = positive check_ea5a2d1917e1_10.mode ↔
    e.scope check_ea5a2d1917e1_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ea5a2d1917e1_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ea5a2d1917e1_10 i e
example : tests check_ea5a2d1917e1_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十条（节选）　因保管条件恶劣，可能导致档案严重损毁和不安全的，按下列规定处理：（一）列入综合档案馆收集范围的档案，经同级档案行政管理部门检查和同意，由综合档案馆提前接收进馆；（二）非综合档案馆收集范围的档案，由同级档案行政管理部门督促档案保管者改善保管条件，或者征得其同意后，由综合档案馆代为保管或者收购。
按项核对办理规定
-/
def check_f70145dd7620_20 : Rule :=
  ⟨"因保管条件恶劣，可能导致档案严重损毁和不安全的，按下列规定处理：", .standard, ["列入综合档案馆收集范围的档案，经同级档案行政管理部门检查和同意，由综合档案馆提前接收进馆", "非综合档案馆收集范围的档案，由同级档案行政管理部门督促档案保管者改善保管条件，或者征得其同意后，由综合档案馆代为保管或者收购"]⟩
theorem rule_f70145dd7620_20 (i : Nat) (e : Evidence) :
    review check_f70145dd7620_20 i e = positive check_f70145dd7620_20.mode ↔
    e.scope check_f70145dd7620_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f70145dd7620_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f70145dd7620_20 i e
example : tests check_f70145dd7620_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十条（节选）　供热设施或者经营权变更，按下列规定办理：（一）向市或者区、县（市）供热用热主管部门提出变更申请，经批准后，方可办理供热设施或者经营权变更手续；（二）在市或者区、县（市）供热用热主管部门的指导下，转让方与受让方就热源、外网、内网、档案材料等管理内容签订转让协议，并向市或者区、县（市）供热用热主管部门备案；（三）接收单位应当具有相应资质。
按项核对办理规定
-/
def check_8bc4ec1029c8_20 : Rule :=
  ⟨"供热设施或者经营权变更，按下列规定办理：", .standard, ["向市或者区、县（市）供热用热主管部门提出变更申请，经批准后，方可办理供热设施或者经营权变更手续", "在市或者区、县（市）供热用热主管部门的指导下，转让方与受让方就热源、外网、内网、档案材料等管理内容签订转让协议，并向市或者区、县（市）供热用热主管部门备案", "接收单位应当具有相应资质"]⟩
theorem rule_8bc4ec1029c8_20 (i : Nat) (e : Evidence) :
    review check_8bc4ec1029c8_20 i e = positive check_8bc4ec1029c8_20.mode ↔
    e.scope check_8bc4ec1029c8_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bc4ec1029c8_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8bc4ec1029c8_20 i e
example : tests check_8bc4ec1029c8_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第九条（节选）　建设单位选聘物业服务企业从事前期物业管理的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的区、县（市）房产主管部门办理招标备案，并提供下列资料：（一）建设单位工商营业执照和资质证书；（二）物业管理区域划分意见书；（三）招标文件；（四）临时管理规约；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_81d0ef21968e_9 : Rule :=
  ⟨"建设单位选聘物业服务企业从事前期物业管理的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的区、县（市）房产主管部门办理招标备案，并提供下列资料：", .duty, ["建设单位工商营业执照和资质证书", "物业管理区域划分意见书", "招标文件", "临时管理规约", "法律、法规规定的其他材料"]⟩
theorem rule_81d0ef21968e_9 (i : Nat) (e : Evidence) :
    review check_81d0ef21968e_9 i e = positive check_81d0ef21968e_9.mode ↔
    e.scope check_81d0ef21968e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_81d0ef21968e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_81d0ef21968e_9 i e
example : tests check_81d0ef21968e_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十三条（节选）　建设单位应当与物业服务企业做好物业承接查验工作，并于现场查验二十日前，向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工验收资料；（二）设施设备安装、使用和维护保养等技术资料（含随机资料）；（三）供水、供电、供气、供热、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）建设单位与专业经营单位办理的设施设备产权移交资料；（六）业主名册；（七）物业管理区域内各类建筑物、构筑物、设施设备的清单；（八）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_81d0ef21968e_13 : Rule :=
  ⟨"建设单位应当与物业服务企业做好物业承接查验工作，并于现场查验二十日前，向物业服务企业移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工验收资料", "设施设备安装、使用和维护保养等技术资料（含随机资料）", "供水、供电、供气、供热、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "建设单位与专业经营单位办理的设施设备产权移交资料", "业主名册", "物业管理区域内各类建筑物、构筑物、设施设备的清单", "承接查验所必需的其他资料"]⟩
theorem rule_81d0ef21968e_13 (i : Nat) (e : Evidence) :
    review check_81d0ef21968e_13 i e = positive check_81d0ef21968e_13.mode ↔
    e.scope check_81d0ef21968e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_81d0ef21968e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_81d0ef21968e_13 i e
example : tests check_81d0ef21968e_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十一条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，承担生活垃圾产生者责任，在投放生活垃圾时遵守下列规定：（一）按照生活垃圾分类管理责任人公示的时间、地点分类投放生活垃圾，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；（二）可回收物、厨余垃圾、有害垃圾、其他垃圾分别投入标有相应标识的收集容器；（三）体积较大的废旧家具、废旧家用电器等废弃物品，单独堆放在指定的地点，另行处理；（四）法律、法规的其他规定。
按项核对办理要求
-/
def check_06c0477e609c_21 : Rule :=
  ⟨"产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，承担生活垃圾产生者责任，在投放生活垃圾时遵守下列规定：", .duty, ["按照生活垃圾分类管理责任人公示的时间、地点分类投放生活垃圾，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", "可回收物、厨余垃圾、有害垃圾、其他垃圾分别投入标有相应标识的收集容器", "体积较大的废旧家具、废旧家用电器等废弃物品，单独堆放在指定的地点，另行处理", "法律、法规的其他规定"]⟩
theorem rule_06c0477e609c_21 (i : Nat) (e : Evidence) :
    review check_06c0477e609c_21 i e = positive check_06c0477e609c_21.mode ↔
    e.scope check_06c0477e609c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06c0477e609c_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06c0477e609c_21 i e
example : tests check_06c0477e609c_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
