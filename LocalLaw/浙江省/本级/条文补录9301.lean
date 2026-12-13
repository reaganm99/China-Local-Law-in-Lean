import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_c378060d1ceb_7 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_c378060d1ceb_7 (i : Nat) (e : Evidence) :
    review check_c378060d1ceb_7 i e = positive check_c378060d1ceb_7.mode ↔
    e.scope check_c378060d1ceb_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c378060d1ceb_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c378060d1ceb_7 i e
example : tests check_c378060d1ceb_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_c378060d1ceb_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_c378060d1ceb_13 (i : Nat) (e : Evidence) :
    review check_c378060d1ceb_13 i e = positive check_c378060d1ceb_13.mode ↔
    e.scope check_c378060d1ceb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c378060d1ceb_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c378060d1ceb_13 i e
example : tests check_c378060d1ceb_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第九条（节选）　具有竞争关系的经营者不得就商品和服务达成下列价格垄断协议：（一）固定或者变更价格水平、价格变动幅度以及对价格有影响的手续费、折扣或者其他费用；（二）约定计算价格的标准公式或者以其他方式变相固定、变更价格；（三）法律、法规、规章规定的其他价格垄断协议。
按项核对明列禁止
-/
def check_f86e7cb33047_9 : Rule :=
  ⟨"具有竞争关系的经营者不得就商品和服务达成下列价格垄断协议：", .ban, ["固定或者变更价格水平、价格变动幅度以及对价格有影响的手续费、折扣或者其他费用", "约定计算价格的标准公式或者以其他方式变相固定、变更价格", "法律、法规、规章规定的其他价格垄断协议"]⟩
theorem rule_f86e7cb33047_9 (i : Nat) (e : Evidence) :
    review check_f86e7cb33047_9 i e = positive check_f86e7cb33047_9.mode ↔
    e.scope check_f86e7cb33047_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f86e7cb33047_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f86e7cb33047_9 i e
example : tests check_f86e7cb33047_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十二条（节选）　具有市场支配地位的经营者不得就商品和服务使用下列价格手段排除、限制市场竞争：（一）以不公平的高价销售或者以不公平的低价购买；（二）无正当理由以低于成本的价格销售；（三）无正当理由设定过高的销售价格或者过低的购买价格，变相拒绝与交易相对人进行交易；（四）无正当理由对条件相同的交易相对人在交易价格上实行差别待遇；（五）交易时在价格之外附加不合理的费用；（六）法律、法规、规章规定的其他使用价格手段滥用市场支配地位的行为。
按项核对明列禁止
-/
def check_f86e7cb33047_12 : Rule :=
  ⟨"具有市场支配地位的经营者不得就商品和服务使用下列价格手段排除、限制市场竞争：", .ban, ["以不公平的高价销售或者以不公平的低价购买", "无正当理由以低于成本的价格销售", "无正当理由设定过高的销售价格或者过低的购买价格，变相拒绝与交易相对人进行交易", "无正当理由对条件相同的交易相对人在交易价格上实行差别待遇", "交易时在价格之外附加不合理的费用", "法律、法规、规章规定的其他使用价格手段滥用市场支配地位的行为"]⟩
theorem rule_f86e7cb33047_12 (i : Nat) (e : Evidence) :
    review check_f86e7cb33047_12 i e = positive check_f86e7cb33047_12.mode ↔
    e.scope check_f86e7cb33047_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f86e7cb33047_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f86e7cb33047_12 i e
example : tests check_f86e7cb33047_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第二十八条（节选）　禁止生产、销售下列农业机械：（一）不符合农业机械安全技术标准的；（二）依法实行工业产品生产许可证管理而未取得许可证的；（三）依法应当进行认证而未经认证的；（四）利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的；（五）国家明令淘汰的。
按项核对明列禁止
-/
def check_a49a5e793ab8_28 : Rule :=
  ⟨"禁止生产、销售下列农业机械：", .ban, ["不符合农业机械安全技术标准的", "依法实行工业产品生产许可证管理而未取得许可证的", "依法应当进行认证而未经认证的", "利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的", "国家明令淘汰的"]⟩
theorem rule_a49a5e793ab8_28 (i : Nat) (e : Evidence) :
    review check_a49a5e793ab8_28 i e = positive check_a49a5e793ab8_28.mode ↔
    e.scope check_a49a5e793ab8_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a49a5e793ab8_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a49a5e793ab8_28 i e
example : tests check_a49a5e793ab8_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十三条（节选）　村集体经济组织经营管理人员应当具备下列条件，并由本集体经济组织选举、任命或者聘任：（一）有良好的品行和信誉；（二）具有农村集体资产经营管理的专业知识和工作能力；（三）有能够正常履职的时间和身体条件；（四）法律、法规规定的其他条件。
按项核对办理要求
-/
def check_5d5bd3105c82_13 : Rule :=
  ⟨"村集体经济组织经营管理人员应当具备下列条件，并由本集体经济组织选举、任命或者聘任：", .duty, ["有良好的品行和信誉", "具有农村集体资产经营管理的专业知识和工作能力", "有能够正常履职的时间和身体条件", "法律、法规规定的其他条件"]⟩
theorem rule_5d5bd3105c82_13 (i : Nat) (e : Evidence) :
    review check_5d5bd3105c82_13 i e = positive check_5d5bd3105c82_13.mode ↔
    e.scope check_5d5bd3105c82_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d5bd3105c82_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d5bd3105c82_13 i e
example : tests check_5d5bd3105c82_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三十九条（节选）　县（市、区）农业农村主管部门和乡镇人民政府（街道办事处），应当对村集体经济组织的下列事项进行审计监督：（一）财务管理制度的执行；（二）资产、负债、损益和收益分配；（三）承包、租赁、转让等合同的签订和履行；（四）集体土地征收征用补偿费的分配和使用；（五）公积金、公益金等农村集体专项资金的提取和使用；（六）重大投资和工程建设项目及非生产性支出；（七）村集体经济组织负责人任期目标和离任经济责任；（八）县级以上人民政府及其审计机关指定的其他审计事项。
按项核对办理要求
-/
def check_5d5bd3105c82_39 : Rule :=
  ⟨"县（市、区）农业农村主管部门和乡镇人民政府（街道办事处），应当对村集体经济组织的下列事项进行审计监督：", .duty, ["财务管理制度的执行", "资产、负债、损益和收益分配", "承包、租赁、转让等合同的签订和履行", "集体土地征收征用补偿费的分配和使用", "公积金、公益金等农村集体专项资金的提取和使用", "重大投资和工程建设项目及非生产性支出", "村集体经济组织负责人任期目标和离任经济责任", "县级以上人民政府及其审计机关指定的其他审计事项"]⟩
theorem rule_5d5bd3105c82_39 (i : Nat) (e : Evidence) :
    review check_5d5bd3105c82_39 i e = positive check_5d5bd3105c82_39.mode ↔
    e.scope check_5d5bd3105c82_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d5bd3105c82_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d5bd3105c82_39 i e
example : tests check_5d5bd3105c82_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第十六条（节选）　对在行政执法监督中发现的问题，按照下列规定处理：（一）具体行政行为违法的，由司法行政部门通知其限期纠正，或者报请本级人民政府予以变更、撤销；（二）违法设立行政执法机构的，由司法行政部门通知其停止执法活动，并报请本级人民政府予以撤销；（三）不履行、拖延履行法定职责的，由司法行政部门通知其限期履行。
按项核对办理规定
-/
def check_2df6c33edfb3_16 : Rule :=
  ⟨"对在行政执法监督中发现的问题，按照下列规定处理：", .standard, ["具体行政行为违法的，由司法行政部门通知其限期纠正，或者报请本级人民政府予以变更、撤销", "违法设立行政执法机构的，由司法行政部门通知其停止执法活动，并报请本级人民政府予以撤销", "不履行、拖延履行法定职责的，由司法行政部门通知其限期履行"]⟩
theorem rule_2df6c33edfb3_16 (i : Nat) (e : Evidence) :
    review check_2df6c33edfb3_16 i e = positive check_2df6c33edfb3_16.mode ↔
    e.scope check_2df6c33edfb3_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2df6c33edfb3_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2df6c33edfb3_16 i e
example : tests check_2df6c33edfb3_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第九条（节选）　经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识；（二）擅自使用他人有一定影响的市场主体名称（包括简称、字号等）、社会组织名称（包括简称等）、姓名（包括笔名、艺名、译名等），或者代表市场主体名称和社会组织名称的标志、图形、代号；（三）擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、自媒体名称、应用软件名称、应用软件交互界面、网页等；（四）将他人未注册的驰名商标或者有一定影响的注册商标作为市场主体名称中的字号使用，误导公众；（五）其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。
按项核对明列禁止
-/
def check_72fef06329bb_9 : Rule :=
  ⟨"经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：", .ban, ["擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识", "擅自使用他人有一定影响的市场主体名称（包括简称、字号等）、社会组织名称（包括简称等）、姓名（包括笔名、艺名、译名等），或者代表市场主体名称和社会组织名称的标志、图形、代号", "擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、自媒体名称、应用软件名称、应用软件交互界面、网页等", "将他人未注册的驰名商标或者有一定影响的注册商标作为市场主体名称中的字号使用，误导公众", "其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为"]⟩
theorem rule_72fef06329bb_9 (i : Nat) (e : Evidence) :
    review check_72fef06329bb_9 i e = positive check_72fef06329bb_9.mode ↔
    e.scope check_72fef06329bb_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72fef06329bb_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72fef06329bb_9 i e
example : tests check_72fef06329bb_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十一条（节选）　常务委员会对年度计划的执行情况报告，重点审查下列内容：（一）贯彻国家决策部署，落实本级人民代表大会的决议要求情况；（二）本级人民政府工作报告确定的目标任务特别是约束性指标的完成情况；（三）重点任务和重大工程项目的进展情况；（四）年度计划执行过程中存在的主要困难和问题及其原因；（五）未达到预期进度指标和任务的说明和解释；（六）推动年度计划完成的对策举措；（七）其他需要重点审查的内容。
按项核对审议与决定事项
-/
def check_7dd7269b174e_21 : Rule :=
  ⟨"常务委员会对年度计划的执行情况报告，重点审查下列内容：", .agenda, ["贯彻国家决策部署，落实本级人民代表大会的决议要求情况", "本级人民政府工作报告确定的目标任务特别是约束性指标的完成情况", "重点任务和重大工程项目的进展情况", "年度计划执行过程中存在的主要困难和问题及其原因", "未达到预期进度指标和任务的说明和解释", "推动年度计划完成的对策举措", "其他需要重点审查的内容"]⟩
theorem rule_7dd7269b174e_21 (i : Nat) (e : Evidence) :
    review check_7dd7269b174e_21 i e = positive check_7dd7269b174e_21.mode ↔
    e.scope check_7dd7269b174e_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7dd7269b174e_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7dd7269b174e_21 i e
example : tests check_7dd7269b174e_21 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十四条（节选）　常务委员会可以通过下列途径向社会公布行使监督职权的情况：（一）常务委员会公报或者其他公开发行的刊物；（二）常务委员会机关的网站、公众号；（三）代表联络站、基层联系点；（四）广播、电视、报刊等媒体；（五）新闻发布会；（六）其他途径。
按项核对可选方式
-/
def check_7dd7269b174e_54 : Rule :=
  ⟨"常务委员会可以通过下列途径向社会公布行使监督职权的情况：", .option, ["常务委员会公报或者其他公开发行的刊物", "常务委员会机关的网站、公众号", "代表联络站、基层联系点", "广播、电视、报刊等媒体", "新闻发布会", "其他途径"]⟩
theorem rule_7dd7269b174e_54 (i : Nat) (e : Evidence) :
    review check_7dd7269b174e_54 i e = positive check_7dd7269b174e_54.mode ↔
    e.scope check_7dd7269b174e_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7dd7269b174e_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7dd7269b174e_54 i e
example : tests check_7dd7269b174e_54 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第五条（节选）　本行政区域内的下列重大事项，应当依法经本级人民代表大会常务委员会审议后，再按照规定权限报请批准，并将批准的重大事项报本级人民代表大会常务委员会备案：（一）主体功能区规划、土地利用总体规划、省域城镇体系规划、城市总体规划、县（市）域总体规划的编制、修改方案；（二）行政区域的调整方案和行政区域名称变更、人民政府驻地的迁移；（三）与外国城市（地区）建立友好关系；（四）法律、法规规定应当先经人民代表大会常务委员会审议的其他重大事项。
按项核对办理要求
-/
def check_3c66e5e410a9_5 : Rule :=
  ⟨"本行政区域内的下列重大事项，应当依法经本级人民代表大会常务委员会审议后，再按照规定权限报请批准，并将批准的重大事项报本级人民代表大会常务委员会备案：", .duty, ["主体功能区规划、土地利用总体规划、省域城镇体系规划、城市总体规划、县（市）域总体规划的编制、修改方案", "行政区域的调整方案和行政区域名称变更、人民政府驻地的迁移", "与外国城市（地区）建立友好关系", "法律、法规规定应当先经人民代表大会常务委员会审议的其他重大事项"]⟩
theorem rule_3c66e5e410a9_5 (i : Nat) (e : Evidence) :
    review check_3c66e5e410a9_5 i e = positive check_3c66e5e410a9_5.mode ↔
    e.scope check_3c66e5e410a9_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c66e5e410a9_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3c66e5e410a9_5 i e
example : tests check_3c66e5e410a9_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五条（节选）　省人民代表大会及其常务委员会可以就下列事项制定地方性法规:（一）为执行法律、行政法规的规定，需要由地方性法规作具体规定的事项；（二）法律规定由地方性法规作出规定的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规，需要制定地方性法规的事项；（五）依法有权规定的其他事项。
按项核对地方立法事项
-/
def check_c36d7bfedabb_5 : Rule :=
  ⟨"省人民代表大会及其常务委员会可以就下列事项制定地方性法规:", .legislation, ["为执行法律、行政法规的规定，需要由地方性法规作具体规定的事项", "法律规定由地方性法规作出规定的事项", "属于地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，其他尚未制定法律、行政法规，需要制定地方性法规的事项", "依法有权规定的其他事项"]⟩
theorem rule_c36d7bfedabb_5 (i : Nat) (e : Evidence) :
    review check_c36d7bfedabb_5 i e = positive check_c36d7bfedabb_5.mode ↔
    e.scope check_c36d7bfedabb_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36d7bfedabb_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36d7bfedabb_5 i e
example : tests check_c36d7bfedabb_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十二条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥省人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见；（三）必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_c36d7bfedabb_42 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥省人民代表大会代表的作用：", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见", "必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_c36d7bfedabb_42 (i : Nat) (e : Evidence) :
    review check_c36d7bfedabb_42 i e = positive check_c36d7bfedabb_42.mode ↔
    e.scope check_c36d7bfedabb_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36d7bfedabb_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36d7bfedabb_42 i e
example : tests check_c36d7bfedabb_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十六条（节选）　注册地在本省行政区域内的法人金融机构存在下列情况的，应当及时将相关信息向注册地人民政府和省地方金融监督管理部门报告：（一）法人治理结构失衡；（二）控股权或者实际控制人变更；（三）董事会（理事会）或者经营管理层发生重大调整；（四）业务模式发生重大变化；（五）注册地、实际经营地发生变更；（六）发生重大诉讼事项；（七）其他可能引发重大金融风险的情况。
按项核对办理要求
-/
def check_2aa226d2ee0f_26 : Rule :=
  ⟨"注册地在本省行政区域内的法人金融机构存在下列情况的，应当及时将相关信息向注册地人民政府和省地方金融监督管理部门报告：", .duty, ["法人治理结构失衡", "控股权或者实际控制人变更", "董事会（理事会）或者经营管理层发生重大调整", "业务模式发生重大变化", "注册地、实际经营地发生变更", "发生重大诉讼事项", "其他可能引发重大金融风险的情况"]⟩
theorem rule_2aa226d2ee0f_26 (i : Nat) (e : Evidence) :
    review check_2aa226d2ee0f_26 i e = positive check_2aa226d2ee0f_26.mode ↔
    e.scope check_2aa226d2ee0f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2aa226d2ee0f_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2aa226d2ee0f_26 i e
example : tests check_2aa226d2ee0f_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十一条（节选）　地方金融监督管理（工作）部门根据风险情况，可以建议有关单位采取下列措施：（一）依法限制地方金融组织法定代表人、实际控制人、董事（理事）、监事、高级管理人员或者经营管理人员出境；（二）依法限制地方金融组织转移、转让财产或者对其财产设定其他权利负担。
按项核对可选方式
-/
def check_2aa226d2ee0f_31 : Rule :=
  ⟨"地方金融监督管理（工作）部门根据风险情况，可以建议有关单位采取下列措施：", .option, ["依法限制地方金融组织法定代表人、实际控制人、董事（理事）、监事、高级管理人员或者经营管理人员出境", "依法限制地方金融组织转移、转让财产或者对其财产设定其他权利负担"]⟩
theorem rule_2aa226d2ee0f_31 (i : Nat) (e : Evidence) :
    review check_2aa226d2ee0f_31 i e = positive check_2aa226d2ee0f_31.mode ↔
    e.scope check_2aa226d2ee0f_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2aa226d2ee0f_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2aa226d2ee0f_31 i e
example : tests check_2aa226d2ee0f_31 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十八条（节选）　下列土地应当用于经依法批准的承包土地调整或者承包给新增人口：（一）农村集体经济组织依法预留的机动地；（二）农村集体经济组织依法围垦、开垦、复垦以及土地整理等增加的；（三）承包方依法、自愿交回的；（四）发包方依法收回的。
按项核对办理要求
-/
def check_368ae3638870_18 : Rule :=
  ⟨"下列土地应当用于经依法批准的承包土地调整或者承包给新增人口：", .duty, ["农村集体经济组织依法预留的机动地", "农村集体经济组织依法围垦、开垦、复垦以及土地整理等增加的", "承包方依法、自愿交回的", "发包方依法收回的"]⟩
theorem rule_368ae3638870_18 (i : Nat) (e : Evidence) :
    review check_368ae3638870_18 i e = positive check_368ae3638870_18.mode ↔
    e.scope check_368ae3638870_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_368ae3638870_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_368ae3638870_18 i e
example : tests check_368ae3638870_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第十七条（节选）　下列事项应当由村民会议通过投票表决的方式决定：（一）法律、法规规定应当由村民会议决定的；（二）村民会议授权村民代表会议决定，但是村民代表会议意见分歧较大难以形成决定的。
按项核对办理要求
-/
def check_d911870738d1_17 : Rule :=
  ⟨"下列事项应当由村民会议通过投票表决的方式决定：", .duty, ["法律、法规规定应当由村民会议决定的", "村民会议授权村民代表会议决定，但是村民代表会议意见分歧较大难以形成决定的"]⟩
theorem rule_d911870738d1_17 (i : Nat) (e : Evidence) :
    review check_d911870738d1_17 i e = positive check_d911870738d1_17.mode ↔
    e.scope check_d911870738d1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d911870738d1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d911870738d1_17 i e
example : tests check_d911870738d1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第三十九条（节选）　工商行政管理部门或者其他有关行政管理部门查处侵害消费者权益的违法行为时，可以按照规定程序行使下列职权：（一）询问有关当事人、利害关系人、证人，并要求提供证明材料或者与违法行为有关的其他资料；（二）检查与违法行为有关的场所、财物，责令被检查的经营者说明商品的来源和数量，责令暂停销售商品或者提供服务；（三）查阅、复制与违法行为有关的合同、发票、账册、文件、广告宣传品和其他资料。
按项核对明列职责
-/
def check_6e24f15f4f76_39 : Rule :=
  ⟨"工商行政管理部门或者其他有关行政管理部门查处侵害消费者权益的违法行为时，可以按照规定程序行使下列职权：", .role, ["询问有关当事人、利害关系人、证人，并要求提供证明材料或者与违法行为有关的其他资料", "检查与违法行为有关的场所、财物，责令被检查的经营者说明商品的来源和数量，责令暂停销售商品或者提供服务", "查阅、复制与违法行为有关的合同、发票、账册、文件、广告宣传品和其他资料"]⟩
theorem rule_6e24f15f4f76_39 (i : Nat) (e : Evidence) :
    review check_6e24f15f4f76_39 i e = positive check_6e24f15f4f76_39.mode ↔
    e.scope check_6e24f15f4f76_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e24f15f4f76_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6e24f15f4f76_39 i e
example : tests check_6e24f15f4f76_39 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十九条（节选）　车辆应当按照下列规定分道通行：（一）在划分机动车道和非机动车道的道路上，机动车和非机动车分道通行；（二）在没有划分机动车道与非机动车道的道路上，非机动车靠近道路右边通行，机动车在道路中间或者靠近道路中心线右边通行；（三）在同方向划有两条以上机动车道，没有交通信号指示的，低速载货汽车、三轮汽车、拖拉机、轮式专用机械车和摩托车应当在最右侧的机动车道内通行；（四）在设有主道、辅道的道路上，三轮汽车、拖拉机应当在辅道内通行。
按项核对办理要求
-/
def check_8466f6c8c5a3_39 : Rule :=
  ⟨"车辆应当按照下列规定分道通行：", .duty, ["在划分机动车道和非机动车道的道路上，机动车和非机动车分道通行", "在没有划分机动车道与非机动车道的道路上，非机动车靠近道路右边通行，机动车在道路中间或者靠近道路中心线右边通行", "在同方向划有两条以上机动车道，没有交通信号指示的，低速载货汽车、三轮汽车、拖拉机、轮式专用机械车和摩托车应当在最右侧的机动车道内通行", "在设有主道、辅道的道路上，三轮汽车、拖拉机应当在辅道内通行"]⟩
theorem rule_8466f6c8c5a3_39 (i : Nat) (e : Evidence) :
    review check_8466f6c8c5a3_39 i e = positive check_8466f6c8c5a3_39.mode ↔
    e.scope check_8466f6c8c5a3_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8466f6c8c5a3_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8466f6c8c5a3_39 i e
example : tests check_8466f6c8c5a3_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十二条（节选）　审计机关对国家和省重大经济社会政策措施贯彻落实情况的审计，重点审查下列内容：（一）相关配套措施的制定和执行情况；（二）相关重大项目的建设、管理和运营情况；（三）重点资金的筹措、分配和使用情况；（四）重大经济社会政策措施的执行效果。
按项核对审议与决定事项
-/
def check_0c47ceb99515_12 : Rule :=
  ⟨"审计机关对国家和省重大经济社会政策措施贯彻落实情况的审计，重点审查下列内容：", .agenda, ["相关配套措施的制定和执行情况", "相关重大项目的建设、管理和运营情况", "重点资金的筹措、分配和使用情况", "重大经济社会政策措施的执行效果"]⟩
theorem rule_0c47ceb99515_12 (i : Nat) (e : Evidence) :
    review check_0c47ceb99515_12 i e = positive check_0c47ceb99515_12.mode ↔
    e.scope check_0c47ceb99515_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c47ceb99515_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c47ceb99515_12 i e
example : tests check_0c47ceb99515_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十三条（节选）　审计机关对国有自然资源资产的管理、配置、使用情况和生态环境保护情况的审计，重点审查下列内容：（一）资源环境保护法律、法规、政策、规划和计划的执行情况及其效果；（二）资源环境保护相关资金的征收、分配、使用情况；（三）资源环境保护项目的建设、管理和运营情况；（四）土地、矿藏、水域、森林、滩涂、海域、海岛、湿地等的开发利用管理和保护治理情况；（五）大气、水、土壤、固体废物等污染治理和生态环境保护情况；（六）特许经营权、排污权、用水权、碳排放权、用能权等的管理、使用情况；（七）自然资源资产负债情况。
按项核对审议与决定事项
-/
def check_0c47ceb99515_13 : Rule :=
  ⟨"审计机关对国有自然资源资产的管理、配置、使用情况和生态环境保护情况的审计，重点审查下列内容：", .agenda, ["资源环境保护法律、法规、政策、规划和计划的执行情况及其效果", "资源环境保护相关资金的征收、分配、使用情况", "资源环境保护项目的建设、管理和运营情况", "土地、矿藏、水域、森林、滩涂、海域、海岛、湿地等的开发利用管理和保护治理情况", "大气、水、土壤、固体废物等污染治理和生态环境保护情况", "特许经营权、排污权、用水权、碳排放权、用能权等的管理、使用情况", "自然资源资产负债情况"]⟩
theorem rule_0c47ceb99515_13 (i : Nat) (e : Evidence) :
    review check_0c47ceb99515_13 i e = positive check_0c47ceb99515_13.mode ↔
    e.scope check_0c47ceb99515_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c47ceb99515_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c47ceb99515_13 i e
example : tests check_0c47ceb99515_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十四条（节选）　审计机关对国有金融机构和国有资本占控股地位或者主导地位的金融机构、参照国有企业管理的金融机构的审计，重点审查下列内容：（一）法人治理结构和股东权益情况；（二）资产、负债、损益情况；（三）金融政策执行情况；（四）合规经营和风险管控情况；（五）区域性金融风险情况。
按项核对审议与决定事项
-/
def check_0c47ceb99515_14 : Rule :=
  ⟨"审计机关对国有金融机构和国有资本占控股地位或者主导地位的金融机构、参照国有企业管理的金融机构的审计，重点审查下列内容：", .agenda, ["法人治理结构和股东权益情况", "资产、负债、损益情况", "金融政策执行情况", "合规经营和风险管控情况", "区域性金融风险情况"]⟩
theorem rule_0c47ceb99515_14 (i : Nat) (e : Evidence) :
    review check_0c47ceb99515_14 i e = positive check_0c47ceb99515_14.mode ↔
    e.scope check_0c47ceb99515_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c47ceb99515_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c47ceb99515_14 i e
example : tests check_0c47ceb99515_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十三条（节选）　设立广播电视台（站）应当按照下列规定办理审批手续：（一）设立广播电视台，由当地广播电视主管部门提出申请，同级人民政府同意，逐级审核上报，由省广播电视主管部门审核并经省有关部门同意后，报国务院广播电视主管部门批准；（二）设立广播电视站，由当地人民政府提出申请，逐级审核上报省广播电视主管部门批准；（三）企业事业单位设立非行政区域性有线广播电视站，由申请单位报上级主管部门和当地广播电视主管部门同意后，逐级审核上报省广播电视主管部门批准。
按项核对办理要求
-/
def check_572cf33c114c_13 : Rule :=
  ⟨"设立广播电视台（站）应当按照下列规定办理审批手续：", .duty, ["设立广播电视台，由当地广播电视主管部门提出申请，同级人民政府同意，逐级审核上报，由省广播电视主管部门审核并经省有关部门同意后，报国务院广播电视主管部门批准", "设立广播电视站，由当地人民政府提出申请，逐级审核上报省广播电视主管部门批准", "企业事业单位设立非行政区域性有线广播电视站，由申请单位报上级主管部门和当地广播电视主管部门同意后，逐级审核上报省广播电视主管部门批准"]⟩
theorem rule_572cf33c114c_13 (i : Nat) (e : Evidence) :
    review check_572cf33c114c_13 i e = positive check_572cf33c114c_13.mode ↔
    e.scope check_572cf33c114c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_572cf33c114c_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_572cf33c114c_13 i e
example : tests check_572cf33c114c_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十一条（节选）　下列建设工程的施工阶段，业主必须委托监理：（一）国家、省的重点建设工程；（二）重要的公共建设工程、基础设施工程和大中型工业工程；（三）成片开发的住宅工程和高层住宅工程；（四）工程造价在五十万元以上的地下工程；（五）利用外国政府或者国际金融组织的贷款、捐赠款建设的工程；（六）国家和省、设区的市人民政府规定应当实行监理的其他建设工程。
按项核对办理要求
-/
def check_7de2d199d388_11 : Rule :=
  ⟨"下列建设工程的施工阶段，业主必须委托监理：", .duty, ["国家、省的重点建设工程", "重要的公共建设工程、基础设施工程和大中型工业工程", "成片开发的住宅工程和高层住宅工程", "工程造价在五十万元以上的地下工程", "利用外国政府或者国际金融组织的贷款、捐赠款建设的工程", "国家和省、设区的市人民政府规定应当实行监理的其他建设工程"]⟩
theorem rule_7de2d199d388_11 (i : Nat) (e : Evidence) :
    review check_7de2d199d388_11 i e = positive check_7de2d199d388_11.mode ↔
    e.scope check_7de2d199d388_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de2d199d388_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de2d199d388_11 i e
example : tests check_7de2d199d388_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第十条（节选）　教育督导机构应当每年结合社会关注的教育热点难点问题，制定专项督导工作计划，对下列事项组织开展专项督导：（一）学生减负、教师违规补课等情况；（二）民办学校招生、收费、教学管理等情况；（三）校外培训机构的审批、管理、规范办学等情况；（四）需要开展专项督导的其他社会关注的教育热点难点事项。
按项核对办理要求
-/
def check_2c00c8acf75e_10 : Rule :=
  ⟨"教育督导机构应当每年结合社会关注的教育热点难点问题，制定专项督导工作计划，对下列事项组织开展专项督导：", .duty, ["学生减负、教师违规补课等情况", "民办学校招生、收费、教学管理等情况", "校外培训机构的审批、管理、规范办学等情况", "需要开展专项督导的其他社会关注的教育热点难点事项"]⟩
theorem rule_2c00c8acf75e_10 (i : Nat) (e : Evidence) :
    review check_2c00c8acf75e_10 i e = positive check_2c00c8acf75e_10.mode ↔
    e.scope check_2c00c8acf75e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2c00c8acf75e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2c00c8acf75e_10 i e
example : tests check_2c00c8acf75e_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十七条（节选）　生态环境主管部门应当对下列场所、单位、机动车进行重点抽查：（一）物流园、工业园、货物集散地、公交场站等机动车集中停放场所；（二）机动车维修地；（三）物流货运、工矿企业、长途客运、环卫、邮政、旅游等用车单位；（四）柴油车、排放黑烟明显的机动车、被投诉举报的机动车等。
按项核对办理要求
-/
def check_77ad534b25e0_27 : Rule :=
  ⟨"生态环境主管部门应当对下列场所、单位、机动车进行重点抽查：", .duty, ["物流园、工业园、货物集散地、公交场站等机动车集中停放场所", "机动车维修地", "物流货运、工矿企业、长途客运、环卫、邮政、旅游等用车单位", "柴油车、排放黑烟明显的机动车、被投诉举报的机动车等"]⟩
theorem rule_77ad534b25e0_27 (i : Nat) (e : Evidence) :
    review check_77ad534b25e0_27 i e = positive check_77ad534b25e0_27.mode ↔
    e.scope check_77ad534b25e0_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77ad534b25e0_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_77ad534b25e0_27 i e
example : tests check_77ad534b25e0_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第四十九条（节选）　县级以上人民政府及其有关主管部门应当采取下列措施，推动标准创新：（一）按照国家和省有关规定建立并实施标准创新贡献奖励制度；（二）将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围；（三）对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在省重点研发计划项目评审时予以优先支持；（四）对企业标准核心要素和关键技术指标达到国际国内先进水平且实施效果显著的企业，在高新技术企业认定时予以优先支持；（五）对在标准创新工作中作出贡献但未纳入前四项激励范围的单位和个人予以褒扬。
按项核对办理要求
-/
def check_93dc882ded32_49 : Rule :=
  ⟨"县级以上人民政府及其有关主管部门应当采取下列措施，推动标准创新：", .duty, ["按照国家和省有关规定建立并实施标准创新贡献奖励制度", "将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围", "对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在省重点研发计划项目评审时予以优先支持", "对企业标准核心要素和关键技术指标达到国际国内先进水平且实施效果显著的企业，在高新技术企业认定时予以优先支持", "对在标准创新工作中作出贡献但未纳入前四项激励范围的单位和个人予以褒扬"]⟩
theorem rule_93dc882ded32_49 (i : Nat) (e : Evidence) :
    review check_93dc882ded32_49 i e = positive check_93dc882ded32_49.mode ↔
    e.scope check_93dc882ded32_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93dc882ded32_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93dc882ded32_49 i e
example : tests check_93dc882ded32_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十七条（节选）　海塘的管理范围按照下列标准确定：（一）一至三级海塘的管理范围，为塘身及其迎水坡脚起（有镇压层的从镇压层的坡脚起，下同）向外延伸七十米，背水坡脚起向外延伸三十米；（二）四级海塘的管理范围，为塘身及其迎水坡脚起向外延伸六十米，背水坡脚起向外延伸二十米；（三）塘身迎水坡外侧的固基增稳、消浪防冲设施涉及区域超过前两项规定范围的，设施涉及区域全部划入管理范围；（四）有护塘河的海塘，护塘河以及护塘河向塘身一侧全部划入管理范围。
按项核对办理规定
-/
def check_6ee22d207577_17 : Rule :=
  ⟨"海塘的管理范围按照下列标准确定：", .standard, ["一至三级海塘的管理范围，为塘身及其迎水坡脚起（有镇压层的从镇压层的坡脚起，下同）向外延伸七十米，背水坡脚起向外延伸三十米", "四级海塘的管理范围，为塘身及其迎水坡脚起向外延伸六十米，背水坡脚起向外延伸二十米", "塘身迎水坡外侧的固基增稳、消浪防冲设施涉及区域超过前两项规定范围的，设施涉及区域全部划入管理范围", "有护塘河的海塘，护塘河以及护塘河向塘身一侧全部划入管理范围"]⟩
theorem rule_6ee22d207577_17 (i : Nat) (e : Evidence) :
    review check_6ee22d207577_17 i e = positive check_6ee22d207577_17.mode ↔
    e.scope check_6ee22d207577_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee22d207577_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ee22d207577_17 i e
example : tests check_6ee22d207577_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十三条（节选）　海塘管理机构按照下列规定确定：（一）省直管海塘由省水行政主管部门所属的钱塘江管理机构负责运行维护；（二）专用海塘由专用单位负责运行维护；（三）前两项规定外的其他海塘，由设区的市、县（市、区）人民政府确定的管理机构负责运行维护。
按项核对办理规定
-/
def check_6ee22d207577_23 : Rule :=
  ⟨"海塘管理机构按照下列规定确定：", .standard, ["省直管海塘由省水行政主管部门所属的钱塘江管理机构负责运行维护", "专用海塘由专用单位负责运行维护", "前两项规定外的其他海塘，由设区的市、县（市、区）人民政府确定的管理机构负责运行维护"]⟩
theorem rule_6ee22d207577_23 (i : Nat) (e : Evidence) :
    review check_6ee22d207577_23 i e = positive check_6ee22d207577_23.mode ↔
    e.scope check_6ee22d207577_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee22d207577_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ee22d207577_23 i e
example : tests check_6ee22d207577_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十五条（节选）　住宅物业的最终用户，按照下列规定确定：（一）专有部分以单个业主作为最终用户；（二）部分业主共有部分以该共有部分的全体业主作为最终用户；（三）全体业主共有部分以全体业主作为最终用户。
按项核对办理规定
-/
def check_5c9164b4ade8_35 : Rule :=
  ⟨"住宅物业的最终用户，按照下列规定确定：", .standard, ["专有部分以单个业主作为最终用户", "部分业主共有部分以该共有部分的全体业主作为最终用户", "全体业主共有部分以全体业主作为最终用户"]⟩
theorem rule_5c9164b4ade8_35 (i : Nat) (e : Evidence) :
    review check_5c9164b4ade8_35 i e = positive check_5c9164b4ade8_35.mode ↔
    e.scope check_5c9164b4ade8_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c9164b4ade8_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c9164b4ade8_35 i e
example : tests check_5c9164b4ade8_35 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十一条（节选）　保护责任人按照下列规定确定：（一）国家所有的，其管理人或者使用人为保护责任人；（二）集体所有的，该集体组织或者使用人为保护责任人；（三）私人所有的，其所有人或者使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人或者县（市、区）人民政府指定的专门机构为保护责任人。
按项核对办理规定
-/
def check_a0a93f3d2fce_21 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，其管理人或者使用人为保护责任人", "集体所有的，该集体组织或者使用人为保护责任人", "私人所有的，其所有人或者使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人或者县（市、区）人民政府指定的专门机构为保护责任人"]⟩
theorem rule_a0a93f3d2fce_21 (i : Nat) (e : Evidence) :
    review check_a0a93f3d2fce_21 i e = positive check_a0a93f3d2fce_21.mode ↔
    e.scope check_a0a93f3d2fce_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0a93f3d2fce_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0a93f3d2fce_21 i e
example : tests check_a0a93f3d2fce_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十条（节选）　人大街道工委根据县级人民代表大会常务委员会的交办，做好下列工作：（一）听取和讨论街道办事处和县级人民政府有关部门、司法机关派驻街道工作机构有关工作报告；（二）对街道预算执行情况、国有资产管理情况进行日常监督；（三）组织对法律、法规的实施情况进行执法检查；（四）组织对街道办事处和县级人民政府有关部门、司法机关派驻街道工作机构的工作进行评议；（五）对列入县级人民代表大会常务委员会审议的有关议题，开展调查研究，提出意见和建议；（六）具体承担街道辖区内县级人民代表大会代表的选举、补选和罢免等工作；（七）组织街道辖区内县级人民代表大会代表向原选区选民述职，接受选民监督；（八）交办的其他工作。
按项核对列明工作
-/
def check_ce53aa3e66e1_10 : Rule :=
  ⟨"人大街道工委根据县级人民代表大会常务委员会的交办，做好下列工作：", .task, ["听取和讨论街道办事处和县级人民政府有关部门、司法机关派驻街道工作机构有关工作报告", "对街道预算执行情况、国有资产管理情况进行日常监督", "组织对法律、法规的实施情况进行执法检查", "组织对街道办事处和县级人民政府有关部门、司法机关派驻街道工作机构的工作进行评议", "对列入县级人民代表大会常务委员会审议的有关议题，开展调查研究，提出意见和建议", "具体承担街道辖区内县级人民代表大会代表的选举、补选和罢免等工作", "组织街道辖区内县级人民代表大会代表向原选区选民述职，接受选民监督", "交办的其他工作"]⟩
theorem rule_ce53aa3e66e1_10 (i : Nat) (e : Evidence) :
    review check_ce53aa3e66e1_10 i e = positive check_ce53aa3e66e1_10.mode ↔
    e.scope check_ce53aa3e66e1_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce53aa3e66e1_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce53aa3e66e1_10 i e
example : tests check_ce53aa3e66e1_10 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十条（节选）　县级以上人民政府对见义勇为人员应当根据其事迹和贡献，分别给予下列表彰或者奖励：（一）嘉奖；（二）记三等功、二等功、一等功；（三）授予荣誉称号。
按项核对办理要求
-/
def check_a218555e218d_10 : Rule :=
  ⟨"县级以上人民政府对见义勇为人员应当根据其事迹和贡献，分别给予下列表彰或者奖励：", .duty, ["嘉奖", "记三等功、二等功、一等功", "授予荣誉称号"]⟩
theorem rule_a218555e218d_10 (i : Nat) (e : Evidence) :
    review check_a218555e218d_10 i e = positive check_a218555e218d_10.mode ↔
    e.scope check_a218555e218d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a218555e218d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a218555e218d_10 i e
example : tests check_a218555e218d_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十八条（节选）　集体协商双方应当就下列多项或者某项内容进行集体协商，签订综合性集体合同或者专项集体合同：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）社会保险与福利；（五）劳动安全与卫生；（六）女职工、未成年工特殊保护以及残疾职工的保护；（七）职业技能培训；（八）劳动合同管理；（九）劳动纪律和职工奖惩；（十）裁员；（十一）集体合同期限；（十二）变更、解除与终止集体合同的条件和程序；（十三）集体合同争议的处理；（十四）违约责任；（十五）双方约定的其他事项。
按项核对办理要求
-/
def check_b368bf21137f_18 : Rule :=
  ⟨"集体协商双方应当就下列多项或者某项内容进行集体协商，签订综合性集体合同或者专项集体合同：", .duty, ["劳动报酬", "工作时间", "休息休假", "社会保险与福利", "劳动安全与卫生", "女职工、未成年工特殊保护以及残疾职工的保护", "职业技能培训", "劳动合同管理", "劳动纪律和职工奖惩", "裁员", "集体合同期限", "变更、解除与终止集体合同的条件和程序", "集体合同争议的处理", "违约责任", "双方约定的其他事项"]⟩
theorem rule_b368bf21137f_18 (i : Nat) (e : Evidence) :
    review check_b368bf21137f_18 i e = positive check_b368bf21137f_18.mode ↔
    e.scope check_b368bf21137f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b368bf21137f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b368bf21137f_18 i e
example : tests check_b368bf21137f_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十一条（节选）　下列食品和食用农产品生产经营者应当按照本规定开展食品安全数字化追溯：（一）食品生产企业；（二）食用农产品生产企业、农民专业合作社以及屠宰企业；（三）从事食品和食用农产品批发业务的经营企业、食品和食用农产品批发市场内的经营者（以下称食品和食用农产品批发经营者）；（四）商场、连锁超市（便利店、生鲜店）以及农贸市场内的经营者（以下称食品和食用农产品零售经营者）；（五）特大型和大型餐饮服务经营者以及集体用餐配送单位、集中用餐单位食堂（以下称餐饮服务提供者）。
按项核对办理要求
-/
def check_d3d79a263e8a_11 : Rule :=
  ⟨"下列食品和食用农产品生产经营者应当按照本规定开展食品安全数字化追溯：", .duty, ["食品生产企业", "食用农产品生产企业、农民专业合作社以及屠宰企业", "从事食品和食用农产品批发业务的经营企业、食品和食用农产品批发市场内的经营者（以下称食品和食用农产品批发经营者）", "商场、连锁超市（便利店、生鲜店）以及农贸市场内的经营者（以下称食品和食用农产品零售经营者）", "特大型和大型餐饮服务经营者以及集体用餐配送单位、集中用餐单位食堂（以下称餐饮服务提供者）"]⟩
theorem rule_d3d79a263e8a_11 (i : Nat) (e : Evidence) :
    review check_d3d79a263e8a_11 i e = positive check_d3d79a263e8a_11.mode ↔
    e.scope check_d3d79a263e8a_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3d79a263e8a_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3d79a263e8a_11 i e
example : tests check_d3d79a263e8a_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十六条（节选）　食品和食用农产品生产经营者应当采用下列方式准确、规范、完整录入追溯信息：（一）食品生产企业、食品和食用农产品批发经营者通过省食品安全追溯系统直接录入，或者将其自建的数字化追溯系统与省食品安全追溯系统对接导入；（二）食用农产品生产企业、农民专业合作社以及屠宰企业通过有关部门食品安全管理系统直接录入，或者将其自建的数字化追溯系统与有关部门食品安全管理系统对接导入；（三）无法按照前两项方式直接录入或者对接导入的，采用省食品安全追溯系统提供的其他方式录入。
按项核对办理要求
-/
def check_d3d79a263e8a_16 : Rule :=
  ⟨"食品和食用农产品生产经营者应当采用下列方式准确、规范、完整录入追溯信息：", .duty, ["食品生产企业、食品和食用农产品批发经营者通过省食品安全追溯系统直接录入，或者将其自建的数字化追溯系统与省食品安全追溯系统对接导入", "食用农产品生产企业、农民专业合作社以及屠宰企业通过有关部门食品安全管理系统直接录入，或者将其自建的数字化追溯系统与有关部门食品安全管理系统对接导入", "无法按照前两项方式直接录入或者对接导入的，采用省食品安全追溯系统提供的其他方式录入"]⟩
theorem rule_d3d79a263e8a_16 (i : Nat) (e : Evidence) :
    review check_d3d79a263e8a_16 i e = positive check_d3d79a263e8a_16.mode ↔
    e.scope check_d3d79a263e8a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3d79a263e8a_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3d79a263e8a_16 i e
example : tests check_d3d79a263e8a_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
