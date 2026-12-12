import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十七条（节选）　自贸试验区应当落实国家有关高端人才引进和激励的税收优惠政策，
同一记录办理事项核对
-/
def check_3add263d9e0c_47 : Rule :=
  ⟨"自贸试验区应当", false, .actImplement, "国家有关高端人才引进和激励的税收优惠政策"⟩
theorem rule_3add263d9e0c_47 (e : Evidence) :
    review check_3add263d9e0c_47 e = .matched ↔ backed check_3add263d9e0c_47 e :=
  matched_iff check_3add263d9e0c_47 e
example : tests check_3add263d9e0c_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十七条（节选）　因集体土地灭失、被依法征收等原因申请集体土地所有权注销登记的，应当提交所有权消灭证明材料。
同一记录办理事项核对
-/
def check_4b6702646b86_37 : Rule :=
  ⟨"因集体土地灭失、被依法征收等原因申请集体土地所有权注销登记的，应当", false, .actSubmit, "所有权消灭证明材料"⟩
theorem rule_4b6702646b86_37 (e : Evidence) :
    review check_4b6702646b86_37 e = .matched ↔ backed check_4b6702646b86_37 e :=
  matched_iff check_4b6702646b86_37 e
example : tests check_4b6702646b86_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第十六条（节选）　专业技术人员接受继续教育应当遵守继续教育的有关法律、法规，
同一记录办理事项核对
-/
def check_f57fb986f099_16 : Rule :=
  ⟨"专业技术人员接受继续教育应当", false, .actObserve, "继续教育的有关法律、法规"⟩
theorem rule_f57fb986f099_16 (e : Evidence) :
    review check_f57fb986f099_16 e = .matched ↔ backed check_f57fb986f099_16 e :=
  matched_iff check_f57fb986f099_16 e
example : tests check_f57fb986f099_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第三条（节选）　全面实施乡村振兴战略，应当落实产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，
同一记录办理事项核对
-/
def check_5137605e8517_3 : Rule :=
  ⟨"全面实施乡村振兴战略，应当", false, .actImplement, "产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求"⟩
theorem rule_5137605e8517_3 (e : Evidence) :
    review check_5137605e8517_3 e = .matched ↔ backed check_5137605e8517_3 e :=
  matched_iff check_5137605e8517_3 e
example : tests check_5137605e8517_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第十九条（节选）　对景观、植被资源破坏严重的地区，当地人民政府应当采取封山育林等措施，
同一记录办理事项核对
-/
def check_e5b45b057b67_19 : Rule :=
  ⟨"对景观、植被资源破坏严重的地区，当地人民政府应当", false, .actTake, "封山育林等措施"⟩
theorem rule_e5b45b057b67_19 (e : Evidence) :
    review check_e5b45b057b67_19 e = .matched ↔ backed check_e5b45b057b67_19 e :=
  matched_iff check_e5b45b057b67_19 e
example : tests check_e5b45b057b67_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二十六条（节选）　经营者应当缴纳风景名胜资源有偿使用费。
同一记录办理事项核对
-/
def check_e5b45b057b67_26 : Rule :=
  ⟨"经营者应当", false, .actPay, "风景名胜资源有偿使用费"⟩
theorem rule_e5b45b057b67_26 (e : Evidence) :
    review check_e5b45b057b67_26 e = .matched ↔ backed check_e5b45b057b67_26 e :=
  matched_iff check_e5b45b057b67_26 e
example : tests check_e5b45b057b67_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第六条（节选）　交通建设工程的建设、勘察、设计、施工、监理、试验检测等单位（以下统称从业单位），应当执行国家规定的基本建设程序，
同一记录办理事项核对
-/
def check_9b3bd28c1598_6 : Rule :=
  ⟨"交通建设工程的建设、勘察、设计、施工、监理、试验检测等单位（以下统称从业单位），应当", false, .actExecute, "国家规定的基本建设程序"⟩
theorem rule_9b3bd28c1598_6 (e : Evidence) :
    review check_9b3bd28c1598_6 e = .matched ↔ backed check_9b3bd28c1598_6 e :=
  matched_iff check_9b3bd28c1598_6 e
example : tests check_9b3bd28c1598_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十条（节选）　省人大常委会对提请省人民代表大会及其常务委员会审议的地方性法规草案，应当采取多种方式征求相关省人大代表的意见。
同一记录办理事项核对
-/
def check_9923312a773f_10 : Rule :=
  ⟨"省人大常委会对提请省人民代表大会及其常务委员会审议的地方性法规草案，应当", false, .actTake, "多种方式征求相关省人大代表的意见"⟩
theorem rule_9923312a773f_10 (e : Evidence) :
    review check_9923312a773f_10 e = .matched ↔ backed check_9923312a773f_10 e :=
  matched_iff check_9923312a773f_10 e
example : tests check_9923312a773f_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十四条（节选）　一体化在线政务服务平台应当提供统一身份认证服务，
同一记录办理事项核对
-/
def check_7f9882335c0b_14 : Rule :=
  ⟨"一体化在线政务服务平台应当", false, .actSupply, "统一身份认证服务"⟩
theorem rule_7f9882335c0b_14 (e : Evidence) :
    review check_7f9882335c0b_14 e = .matched ↔ backed check_7f9882335c0b_14 e :=
  matched_iff check_7f9882335c0b_14 e
example : tests check_7f9882335c0b_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十五条（节选）　研究开发机构、高等学校等单位的主管部门以及财政、科技等部门应当建立有利于促进科技成果转化的绩效考核评价体系，
同一记录办理事项核对
-/
def check_dffa907e08c8_55 : Rule :=
  ⟨"研究开发机构、高等学校等单位的主管部门以及财政、科技等部门应当", false, .actBuild, "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_dffa907e08c8_55 (e : Evidence) :
    review check_dffa907e08c8_55 e = .matched ↔ backed check_dffa907e08c8_55 e :=
  matched_iff check_dffa907e08c8_55 e
example : tests check_dffa907e08c8_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十七条（节选）　华侨投资者可以申报本省各类科技计划项目，
同一记录可选事项核对
-/
def check_1787c6279cac_17 : Rule :=
  ⟨"华侨投资者可以", true, .actDeclare, "本省各类科技计划项目"⟩
theorem rule_1787c6279cac_17 (e : Evidence) :
    review check_1787c6279cac_17 e = .matched ↔ backed check_1787c6279cac_17 e :=
  matched_iff check_1787c6279cac_17 e
example : tests check_1787c6279cac_17 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第三十条（节选）　各级侨务主管部门、侨联应当开展多种形式的法制宣传教育活动，
同一记录办理事项核对
-/
def check_1787c6279cac_30 : Rule :=
  ⟨"各级侨务主管部门、侨联应当", false, .actCarryOut, "多种形式的法制宣传教育活动"⟩
theorem rule_1787c6279cac_30 (e : Evidence) :
    review check_1787c6279cac_30 e = .matched ↔ backed check_1787c6279cac_30 e :=
  matched_iff check_1787c6279cac_30 e
example : tests check_1787c6279cac_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十三条（节选）　农业机械产品生产者、销售者、推广者必须遵守《中华人民共和国产品质量法》等有关法律、法规的规定，
同一记录办理事项核对
-/
def check_6b293e4f4efd_13 : Rule :=
  ⟨"农业机械产品生产者、销售者、推广者必须", false, .actObserve, "《中华人民共和国产品质量法》等有关法律、法规的规定"⟩
theorem rule_6b293e4f4efd_13 (e : Evidence) :
    review check_6b293e4f4efd_13 e = .matched ↔ backed check_6b293e4f4efd_13 e :=
  matched_iff check_6b293e4f4efd_13 e
example : tests check_6b293e4f4efd_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第三条（节选）　农业综合开发应当遵循统筹规划、因地制宜，
同一记录办理事项核对
-/
def check_10687ce7411d_3 : Rule :=
  ⟨"农业综合开发应当", false, .actFollow, "统筹规划、因地制宜"⟩
theorem rule_10687ce7411d_3 (e : Evidence) :
    review check_10687ce7411d_3 e = .matched ↔ backed check_10687ce7411d_3 e :=
  matched_iff check_10687ce7411d_3 e
example : tests check_10687ce7411d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第二十六条（节选）　农业综合开发项目建设单位应当接受农业综合开发主管部门的指导、检查、验收、举报核查和审计、监察等机关的监督，
同一记录办理事项核对
-/
def check_10687ce7411d_26 : Rule :=
  ⟨"农业综合开发项目建设单位应当", false, .actUndergo, "农业综合开发主管部门的指导、检查、验收、举报核查和审计、监察等机关的监督"⟩
theorem rule_10687ce7411d_26 (e : Evidence) :
    review check_10687ce7411d_26 e = .matched ↔ backed check_10687ce7411d_26 e :=
  matched_iff check_10687ce7411d_26 e
example : tests check_10687ce7411d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十五条（节选）　因自然灾害等突发事件造成农村公路交通中断或者严重损害的，县（市、区）人民政府应当组织有关部门和乡镇人民政府，
同一记录办理事项核对
-/
def check_d1053381eeca_35 : Rule :=
  ⟨"因自然灾害等突发事件造成农村公路交通中断或者严重损害的，县（市、区）人民政府应当", false, .actOrganize, "有关部门和乡镇人民政府"⟩
theorem rule_d1053381eeca_35 (e : Evidence) :
    review check_d1053381eeca_35 e = .matched ↔ backed check_d1053381eeca_35 e :=
  matched_iff check_d1053381eeca_35 e
example : tests check_d1053381eeca_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第三条（节选）　农村扶贫开发应当遵循政府主导、规划引领、产业支撑、社会参与、自力更生的原则，
同一记录办理事项核对
-/
def check_bd0e0ea9d2b9_3 : Rule :=
  ⟨"农村扶贫开发应当", false, .actFollow, "政府主导、规划引领、产业支撑、社会参与、自力更生的原则"⟩
theorem rule_bd0e0ea9d2b9_3 (e : Evidence) :
    review check_bd0e0ea9d2b9_3 e = .matched ↔ backed check_bd0e0ea9d2b9_3 e :=
  matched_iff check_bd0e0ea9d2b9_3 e
example : tests check_bd0e0ea9d2b9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十一条（节选）　在农田盐碱和渍害易发地区，县级以上地方人民政府应当组织有关部门，
同一记录办理事项核对
-/
def check_f9e081984c0b_31 : Rule :=
  ⟨"在农田盐碱和渍害易发地区，县级以上地方人民政府应当", false, .actOrganize, "有关部门"⟩
theorem rule_f9e081984c0b_31 (e : Evidence) :
    review check_f9e081984c0b_31 e = .matched ↔ backed check_f9e081984c0b_31 e :=
  matched_iff check_f9e081984c0b_31 e
example : tests check_f9e081984c0b_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十九条（节选）　被核定为文物保护单位的革命遗址、纪念建筑物、古墓葬、古建筑、石刻（包括建筑物的附属物）等，在进行修缮、保养和迁移时应当遵守不改变文物原状的原则，
同一记录办理事项核对
-/
def check_2890a8c09f0c_29 : Rule :=
  ⟨"被核定为文物保护单位的革命遗址、纪念建筑物、古墓葬、古建筑、石刻（包括建筑物的附属物）等，在进行修缮、保养和迁移时应当", false, .actObserve, "不改变文物原状的原则"⟩
theorem rule_2890a8c09f0c_29 (e : Evidence) :
    review check_2890a8c09f0c_29 e = .matched ↔ backed check_2890a8c09f0c_29 e :=
  matched_iff check_2890a8c09f0c_29 e
example : tests check_2890a8c09f0c_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十二条（节选）　编制发展规划以及专项规划、区域规划，应当开展基础调查、信息搜集、课题研究、重大项目论证等前期准备工作，
同一记录办理事项核对
-/
def check_e55bd150b552_12 : Rule :=
  ⟨"编制发展规划以及专项规划、区域规划，应当", false, .actCarryOut, "基础调查、信息搜集、课题研究、重大项目论证等前期准备工作"⟩
theorem rule_e55bd150b552_12 (e : Evidence) :
    review check_e55bd150b552_12 e = .matched ↔ backed check_e55bd150b552_12 e :=
  matched_iff check_e55bd150b552_12 e
example : tests check_e55bd150b552_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十一条（节选）　人大常委会会议审议人事任命事项，应当安排被提请任命人员作拟任职发言。
同一记录办理事项核对
-/
def check_b945cfbd49e3_21 : Rule :=
  ⟨"人大常委会会议审议人事任命事项，应当", false, .actArrange, "被提请任命人员作拟任职发言"⟩
theorem rule_b945cfbd49e3_21 (e : Evidence) :
    review check_b945cfbd49e3_21 e = .matched ↔ backed check_b945cfbd49e3_21 e :=
  matched_iff check_b945cfbd49e3_21 e
example : tests check_b945cfbd49e3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十条（节选）　各选区应当设立选民登记站进行选民登记，
同一记录办理事项核对
-/
def check_85a0262c198f_30 : Rule :=
  ⟨"各选区应当", false, .actCreate, "选民登记站进行选民登记"⟩
theorem rule_85a0262c198f_30 (e : Evidence) :
    review check_85a0262c198f_30 e = .matched ↔ backed check_85a0262c198f_30 e :=
  matched_iff check_85a0262c198f_30 e
example : tests check_85a0262c198f_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五十五条（节选）　在选举县、乡两级人民代表大会代表时，如果本选区所有代表候选人均未获得参加投票的选民过半数的选票，应当征求选民意见，
同一记录办理事项核对
-/
def check_85a0262c198f_55 : Rule :=
  ⟨"在选举县、乡两级人民代表大会代表时，如果本选区所有代表候选人均未获得参加投票的选民过半数的选票，应当", false, .actSeek, "选民意见"⟩
theorem rule_85a0262c198f_55 (e : Evidence) :
    review check_85a0262c198f_55 e = .matched ↔ backed check_85a0262c198f_55 e :=
  matched_iff check_85a0262c198f_55 e
example : tests check_85a0262c198f_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十七条（节选）　电器电子、机动车、铅蓄电池、动力电池等产品的生产者应当落实国家生产者责任延伸制度，
同一记录办理事项核对
-/
def check_b3896a6eb331_57 : Rule :=
  ⟨"电器电子、机动车、铅蓄电池、动力电池等产品的生产者应当", false, .actImplement, "国家生产者责任延伸制度"⟩
theorem rule_b3896a6eb331_57 (e : Evidence) :
    review check_b3896a6eb331_57 e = .matched ↔ backed check_b3896a6eb331_57 e :=
  matched_iff check_b3896a6eb331_57 e
example : tests check_b3896a6eb331_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十八条（节选）　从事废旧电器、电子产品、电池、轮胎、塑料等回收利用以及废旧车船拆解的单位和个人，应当采取预防土壤污染的措施，
同一记录办理事项核对
-/
def check_0a2b1f5bf235_28 : Rule :=
  ⟨"从事废旧电器、电子产品、电池、轮胎、塑料等回收利用以及废旧车船拆解的单位和个人，应当", false, .actTake, "预防土壤污染的措施"⟩
theorem rule_0a2b1f5bf235_28 (e : Evidence) :
    review check_0a2b1f5bf235_28 e = .matched ↔ backed check_0a2b1f5bf235_28 e :=
  matched_iff check_0a2b1f5bf235_28 e
example : tests check_0a2b1f5bf235_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五十六条（节选）　设区的市、县（市、区）城市管理主管部门应当明确城市管理行政执法岗位职责、事项清单、执法流程、行为规范，
同一记录办理事项核对
-/
def check_1761c1f1f33c_56 : Rule :=
  ⟨"设区的市、县（市、区）城市管理主管部门应当", false, .actSpecify, "城市管理行政执法岗位职责、事项清单、执法流程、行为规范"⟩
theorem rule_1761c1f1f33c_56 (e : Evidence) :
    review check_1761c1f1f33c_56 e = .matched ↔ backed check_1761c1f1f33c_56 e :=
  matched_iff check_1761c1f1f33c_56 e
example : tests check_1761c1f1f33c_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第六条（节选）　县级以上地方人民政府及其有关部门办理房地产交易手续，应当公开条件，
同一记录办理事项核对
-/
def check_6f9de4c4238f_6 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门办理房地产交易手续，应当", false, .actDisclose, "条件"⟩
theorem rule_6f9de4c4238f_6 (e : Evidence) :
    review check_6f9de4c4238f_6 e = .matched ↔ backed check_6f9de4c4238f_6 e :=
  matched_iff check_6f9de4c4238f_6 e
example : tests check_6f9de4c4238f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第十四条（节选）　宗教院校招生，应当明确招生条件，
同一记录办理事项核对
-/
def check_35d9f85b351c_14 : Rule :=
  ⟨"宗教院校招生，应当", false, .actSpecify, "招生条件"⟩
theorem rule_35d9f85b351c_14 (e : Evidence) :
    review check_35d9f85b351c_14 e = .matched ↔ backed check_35d9f85b351c_14 e :=
  matched_iff check_35d9f85b351c_14 e
example : tests check_35d9f85b351c_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十四条（节选）　外国人在宗教活动场所内进行宗教活动，应当遵守中国的法律、法规，
同一记录办理事项核对
-/
def check_35d9f85b351c_54 : Rule :=
  ⟨"外国人在宗教活动场所内进行宗教活动，应当", false, .actObserve, "中国的法律、法规"⟩
theorem rule_35d9f85b351c_54 (e : Evidence) :
    review check_35d9f85b351c_54 e = .matched ↔ backed check_35d9f85b351c_54 e :=
  matched_iff check_35d9f85b351c_54 e
example : tests check_35d9f85b351c_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第二十一条（节选）　教师应当履行教育教学职责，
同一记录办理事项核对
-/
def check_d8eb20f487d2_21 : Rule :=
  ⟨"教师应当", false, .actFulfill, "教育教学职责"⟩
theorem rule_d8eb20f487d2_21 (e : Evidence) :
    review check_d8eb20f487d2_21 e = .matched ↔ backed check_d8eb20f487d2_21 e :=
  matched_iff check_d8eb20f487d2_21 e
example : tests check_d8eb20f487d2_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第五条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_082aca1a2496_5 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_082aca1a2496_5 (e : Evidence) :
    review check_082aca1a2496_5 e = .matched ↔ backed check_082aca1a2496_5 e :=
  matched_iff check_082aca1a2496_5 e
example : tests check_082aca1a2496_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十三条（节选）　县级以上的地方各级人民代表大会常务委员会应当建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，
同一记录办理事项核对
-/
def check_082aca1a2496_33 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会应当", false, .actBuildAndImprove, "常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制"⟩
theorem rule_082aca1a2496_33 (e : Evidence) :
    review check_082aca1a2496_33 e = .matched ↔ backed check_082aca1a2496_33 e :=
  matched_iff check_082aca1a2496_33 e
example : tests check_082aca1a2496_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十七条（节选）　县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团应当建立本级人民代表大会代表履职档案，
同一记录办理事项核对
-/
def check_082aca1a2496_47 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡级人民代表大会主席团应当", false, .actBuild, "本级人民代表大会代表履职档案"⟩
theorem rule_082aca1a2496_47 (e : Evidence) :
    review check_082aca1a2496_47 e = .matched ↔ backed check_082aca1a2496_47 e :=
  matched_iff check_082aca1a2496_47 e
example : tests check_082aca1a2496_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十三条（节选）　地方总工会有权对用人单位拨缴工会经费的情况进行检查，用人单位应当提供有关资料，
同一记录办理事项核对
-/
def check_7c677d2a6b44_33 : Rule :=
  ⟨"地方总工会有权对用人单位拨缴工会经费的情况进行检查，用人单位应当", false, .actSupply, "有关资料"⟩
theorem rule_7c677d2a6b44_33 (e : Evidence) :
    review check_7c677d2a6b44_33 e = .matched ↔ backed check_7c677d2a6b44_33 e :=
  matched_iff check_7c677d2a6b44_33 e
example : tests check_7c677d2a6b44_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第四条（节选）　公民行使集会、游行、示威的权利，必须遵守宪法、法律和法规，
同一记录办理事项核对
-/
def check_222e627e9f62_4 : Rule :=
  ⟨"公民行使集会、游行、示威的权利，必须", false, .actObserve, "宪法、法律和法规"⟩
theorem rule_222e627e9f62_4 (e : Evidence) :
    review check_222e627e9f62_4 e = .matched ↔ backed check_222e627e9f62_4 e :=
  matched_iff check_222e627e9f62_4 e
example : tests check_222e627e9f62_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十五条（节选）　养父母、与继子女形成抚养关系的继父母，应当履行对未成年养子女、继子女的家庭教育义务。
同一记录办理事项核对
-/
def check_fe8beeab724c_15 : Rule :=
  ⟨"养父母、与继子女形成抚养关系的继父母，应当", false, .actFulfill, "对未成年养子女、继子女的家庭教育义务"⟩
theorem rule_fe8beeab724c_15 (e : Evidence) :
    review check_fe8beeab724c_15 e = .matched ↔ backed check_fe8beeab724c_15 e :=
  matched_iff check_fe8beeab724c_15 e
example : tests check_fe8beeab724c_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十六条（节选）　履行监护责任的助养机构或者寄养家庭，应当履行家庭教育义务。
同一记录办理事项核对
-/
def check_fe8beeab724c_36 : Rule :=
  ⟨"履行监护责任的助养机构或者寄养家庭，应当", false, .actFulfill, "家庭教育义务"⟩
theorem rule_fe8beeab724c_36 (e : Evidence) :
    review check_fe8beeab724c_36 e = .matched ↔ backed check_fe8beeab724c_36 e :=
  matched_iff check_fe8beeab724c_36 e
example : tests check_fe8beeab724c_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十三条（节选）　实行轮班工作制，劳动者在法定休假日遇轮班的，用人单位应当执行本条例第二十条第一款第三项的规定。
同一记录办理事项核对
-/
def check_3a48a7636af6_23 : Rule :=
  ⟨"实行轮班工作制，劳动者在法定休假日遇轮班的，用人单位应当", false, .actExecute, "本条例第二十条第一款第三项的规定"⟩
theorem rule_3a48a7636af6_23 (e : Evidence) :
    review check_3a48a7636af6_23 e = .matched ↔ backed check_3a48a7636af6_23 e :=
  matched_iff check_3a48a7636af6_23 e
example : tests check_3a48a7636af6_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十八条（节选）　企业无力支付或者合伙人逃匿的，其他合伙人应当支付劳动者的工资。
同一记录办理事项核对
-/
def check_3a48a7636af6_38 : Rule :=
  ⟨"企业无力支付或者合伙人逃匿的，其他合伙人应当", false, .actRemit, "劳动者的工资"⟩
theorem rule_3a48a7636af6_38 (e : Evidence) :
    review check_3a48a7636af6_38 e = .matched ↔ backed check_3a48a7636af6_38 e :=
  matched_iff check_3a48a7636af6_38 e
example : tests check_3a48a7636af6_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十条（节选）　人大街道工委举行会议时，根据会议议题和工作需要，可以通知街道办事处和有关单位的负责人列席会议，
同一记录可选事项核对
-/
def check_123c48696ff8_10 : Rule :=
  ⟨"人大街道工委举行会议时，根据会议议题和工作需要，可以", true, .actNotify, "街道办事处和有关单位的负责人列席会议"⟩
theorem rule_123c48696ff8_10 (e : Evidence) :
    review check_123c48696ff8_10 e = .matched ↔ backed check_123c48696ff8_10 e :=
  matched_iff check_123c48696ff8_10 e
example : tests check_123c48696ff8_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四十一条（节选）　建设工程交易中心必须制定章程和规则，
同一记录办理事项核对
-/
def check_1c8035c2d78a_41 : Rule :=
  ⟨"建设工程交易中心必须", false, .actMake, "章程和规则"⟩
theorem rule_1c8035c2d78a_41 (e : Evidence) :
    review check_1c8035c2d78a_41 e = .matched ↔ backed check_1c8035c2d78a_41 e :=
  matched_iff check_1c8035c2d78a_41 e
example : tests check_1c8035c2d78a_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_1baaeea07f40_4 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_1baaeea07f40_4 (e : Evidence) :
    review check_1baaeea07f40_4 e = .matched ↔ backed check_1baaeea07f40_4 e :=
  matched_iff check_1baaeea07f40_4 e
example : tests check_1baaeea07f40_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三条（节选）　数字经济发展应当遵循创新引领、融合发展，
同一记录办理事项核对
-/
def check_fbaa91550a49_3 : Rule :=
  ⟨"数字经济发展应当", false, .actFollow, "创新引领、融合发展"⟩
theorem rule_fbaa91550a49_3 (e : Evidence) :
    review check_fbaa91550a49_3 e = .matched ↔ backed check_fbaa91550a49_3 e :=
  matched_iff check_fbaa91550a49_3 e
example : tests check_fbaa91550a49_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十七条（节选）　个人信息相关数据的流通使用应当遵守《中华人民共和国个人信息保护法》等法律、法规的规定，
同一记录办理事项核对
-/
def check_6b8312be9606_37 : Rule :=
  ⟨"个人信息相关数据的流通使用应当", false, .actObserve, "《中华人民共和国个人信息保护法》等法律、法规的规定"⟩
theorem rule_6b8312be9606_37 (e : Evidence) :
    review check_6b8312be9606_37 e = .matched ↔ backed check_6b8312be9606_37 e :=
  matched_iff check_6b8312be9606_37 e
example : tests check_6b8312be9606_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第三条（节选）　本省旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，
同一记录办理事项核对
-/
def check_744ed1c0d3b9_3 : Rule :=
  ⟨"本省旅游业发展应当", false, .actFollow, "社会效益、经济效益和生态效益相统一的原则"⟩
theorem rule_744ed1c0d3b9_3 (e : Evidence) :
    review check_744ed1c0d3b9_3 e = .matched ↔ backed check_744ed1c0d3b9_3 e :=
  matched_iff check_744ed1c0d3b9_3 e
example : tests check_744ed1c0d3b9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十五条（节选）　集体或者个人所有的档案，档案所有者有权公布，但必须遵守国家有关规定。
同一记录办理事项核对
-/
def check_65364a9ef3d4_25 : Rule :=
  ⟨"集体或者个人所有的档案，档案所有者有权公布，但必须", false, .actObserve, "国家有关规定"⟩
theorem rule_65364a9ef3d4_25 (e : Evidence) :
    review check_65364a9ef3d4_25 e = .matched ↔ backed check_65364a9ef3d4_25 e :=
  matched_iff check_65364a9ef3d4_25 e
example : tests check_65364a9ef3d4_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十三条（节选）　殡仪馆应当建立健全遗体处理工作制度，
同一记录办理事项核对
-/
def check_13b1277af2ef_23 : Rule :=
  ⟨"殡仪馆应当", false, .actBuildAndImprove, "遗体处理工作制度"⟩
theorem rule_13b1277af2ef_23 (e : Evidence) :
    review check_13b1277af2ef_23 e = .matched ↔ backed check_13b1277af2ef_23 e :=
  matched_iff check_13b1277af2ef_23 e
example : tests check_13b1277af2ef_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三十三条（节选）　水库集水区域内的城镇、旅游度假区、宾馆、饭店、房地产开发、居民小区以及其他设施排放的生活污水，应当处理达标后排放。
同一记录办理事项核对
-/
def check_d62f180aa3a4_33 : Rule :=
  ⟨"水库集水区域内的城镇、旅游度假区、宾馆、饭店、房地产开发、居民小区以及其他设施排放的生活污水，应当", false, .actHandle, "达标后排放"⟩
theorem rule_d62f180aa3a4_33 (e : Evidence) :
    review check_d62f180aa3a4_33 e = .matched ↔ backed check_d62f180aa3a4_33 e :=
  matched_iff check_d62f180aa3a4_33 e
example : tests check_d62f180aa3a4_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第四条（节选）　从事水文活动的其他单位，应当接受水文机构的行业管理。
同一记录办理事项核对
-/
def check_ea3356327426_4 : Rule :=
  ⟨"从事水文活动的其他单位，应当", false, .actUndergo, "水文机构的行业管理"⟩
theorem rule_ea3356327426_4 (e : Evidence) :
    review check_ea3356327426_4 e = .matched ↔ backed check_ea3356327426_4 e :=
  matched_iff check_ea3356327426_4 e
example : tests check_ea3356327426_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十九条（节选）　从事船舶水上修造、水上拆解、打捞等作业的单位应当配备相应的防污染设备和器材，
同一记录办理事项核对
-/
def check_68c7c935e7ba_49 : Rule :=
  ⟨"从事船舶水上修造、水上拆解、打捞等作业的单位应当", false, .actEquip, "相应的防污染设备和器材"⟩
theorem rule_68c7c935e7ba_49 (e : Evidence) :
    review check_68c7c935e7ba_49 e = .matched ↔ backed check_68c7c935e7ba_49 e :=
  matched_iff check_68c7c935e7ba_49 e
example : tests check_68c7c935e7ba_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十一条（节选）　设置和维护专设标志，应当接受交通运输主管部门的业务指导和交通运输综合执法机构的监督管理。
同一记录办理事项核对
-/
def check_cea0c0e1bcaa_21 : Rule :=
  ⟨"设置和维护专设标志，应当", false, .actUndergo, "交通运输主管部门的业务指导和交通运输综合执法机构的监督管理"⟩
theorem rule_cea0c0e1bcaa_21 (e : Evidence) :
    review check_cea0c0e1bcaa_21 e = .matched ↔ backed check_cea0c0e1bcaa_21 e :=
  matched_iff check_cea0c0e1bcaa_21 e
example : tests check_cea0c0e1bcaa_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五十九条（节选）　因雨、雪、雾、冰冻等恶劣天气或者发生重特大交通事故等造成船舶大量滞留的，所在地县级以上地方人民政府应当组织交通运输、应急管理等有关部门和单位开展应急救援和处置工作，
同一记录办理事项核对
-/
def check_cea0c0e1bcaa_59 : Rule :=
  ⟨"因雨、雪、雾、冰冻等恶劣天气或者发生重特大交通事故等造成船舶大量滞留的，所在地县级以上地方人民政府应当", false, .actOrganize, "交通运输、应急管理等有关部门和单位开展应急救援和处置工作"⟩
theorem rule_cea0c0e1bcaa_59 (e : Evidence) :
    review check_cea0c0e1bcaa_59 e = .matched ↔ backed check_cea0c0e1bcaa_59 e :=
  matched_iff check_cea0c0e1bcaa_59 e
example : tests check_cea0c0e1bcaa_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十七条（节选）　能够确定有权处理部门的，应当告知申请人向有权处理部门申请处理。
同一记录办理事项核对
-/
def check_32614bfcebe5_27 : Rule :=
  ⟨"能够确定有权处理部门的，应当", false, .actInform, "申请人向有权处理部门申请处理"⟩
theorem rule_32614bfcebe5_27 (e : Evidence) :
    review check_32614bfcebe5_27 e = .matched ↔ backed check_32614bfcebe5_27 e :=
  matched_iff check_32614bfcebe5_27 e
example : tests check_32614bfcebe5_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第十五条（节选）　沿海县级以上地方人民政府可以组织生态环境、自然资源、渔业渔政主管部门和海事管理机构建立联合执法制度，
同一记录可选事项核对
-/
def check_aed9ba28e3b9_15 : Rule :=
  ⟨"沿海县级以上地方人民政府可以", true, .actOrganize, "生态环境、自然资源、渔业渔政主管部门和海事管理机构建立联合执法制度"⟩
theorem rule_aed9ba28e3b9_15 (e : Evidence) :
    review check_aed9ba28e3b9_15 e = .matched ↔ backed check_aed9ba28e3b9_15 e :=
  matched_iff check_aed9ba28e3b9_15 e
example : tests check_aed9ba28e3b9_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三十二条（节选）　网络交易平台、电视购物平台、有柜台或者场地出租的商场、超市等经营者应当设立消费者投诉受理机构，
同一记录办理事项核对
-/
def check_5105daa0642a_32 : Rule :=
  ⟨"网络交易平台、电视购物平台、有柜台或者场地出租的商场、超市等经营者应当", false, .actCreate, "消费者投诉受理机构"⟩
theorem rule_5105daa0642a_32 (e : Evidence) :
    review check_5105daa0642a_32 e = .matched ↔ backed check_5105daa0642a_32 e :=
  matched_iff check_5105daa0642a_32 e
example : tests check_5105daa0642a_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第二十三条（节选）　依法应当建立专职消防队的单位，
同一记录办理事项核对
-/
def check_01a9c73ee46d_23 : Rule :=
  ⟨"依法应当", false, .actBuild, "专职消防队的单位"⟩
theorem rule_01a9c73ee46d_23 (e : Evidence) :
    review check_01a9c73ee46d_23 e = .matched ↔ backed check_01a9c73ee46d_23 e :=
  matched_iff check_01a9c73ee46d_23 e
example : tests check_01a9c73ee46d_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十二条（节选）　船舶进出渔业港口，应当遵守渔业港口管理章程和避碰规则，
同一记录办理事项核对
-/
def check_8b440ac3f355_22 : Rule :=
  ⟨"船舶进出渔业港口，应当", false, .actObserve, "渔业港口管理章程和避碰规则"⟩
theorem rule_8b440ac3f355_22 (e : Evidence) :
    review check_8b440ac3f355_22 e = .matched ↔ backed check_8b440ac3f355_22 e :=
  matched_iff check_8b440ac3f355_22 e
example : tests check_8b440ac3f355_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十四条（节选）　建设桥梁、水底隧道、水电站等可能影响渔业港口功能或者导致渔业港口水文条件变化的工程项目，项目审批部门在审批前应当征求渔业港口所在地的县级人民政府渔业渔政主管部门的意见。
同一记录办理事项核对
-/
def check_8b440ac3f355_24 : Rule :=
  ⟨"建设桥梁、水底隧道、水电站等可能影响渔业港口功能或者导致渔业港口水文条件变化的工程项目，项目审批部门在审批前应当", false, .actSeek, "渔业港口所在地的县级人民政府渔业渔政主管部门的意见"⟩
theorem rule_8b440ac3f355_24 (e : Evidence) :
    review check_8b440ac3f355_24 e = .matched ↔ backed check_8b440ac3f355_24 e :=
  matched_iff check_8b440ac3f355_24 e
example : tests check_8b440ac3f355_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十一条（节选）　业主、物业使用人对物业的使用与维护，应当遵守法律、法规、管理规约的规定及业主大会的决定，
同一记录办理事项核对
-/
def check_4ba1afce5484_61 : Rule :=
  ⟨"业主、物业使用人对物业的使用与维护，应当", false, .actObserve, "法律、法规、管理规约的规定及业主大会的决定"⟩
theorem rule_4ba1afce5484_61 (e : Evidence) :
    review check_4ba1afce5484_61 e = .matched ↔ backed check_4ba1afce5484_61 e :=
  matched_iff check_4ba1afce5484_61 e
example : tests check_4ba1afce5484_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三十三条（节选）　特种设备生产、使用单位在机场、车站、码头、商场、学校、幼儿园、体育场馆、娱乐场所、旅游景区等人员密集场所进行作业，可能危及公共安全的，应当配备专职人员进行现场安全管理，
同一记录办理事项核对
-/
def check_0f7841316b79_33 : Rule :=
  ⟨"特种设备生产、使用单位在机场、车站、码头、商场、学校、幼儿园、体育场馆、娱乐场所、旅游景区等人员密集场所进行作业，可能危及公共安全的，应当", false, .actEquip, "专职人员进行现场安全管理"⟩
theorem rule_0f7841316b79_33 (e : Evidence) :
    review check_0f7841316b79_33 e = .matched ↔ backed check_0f7841316b79_33 e :=
  matched_iff check_0f7841316b79_33 e
example : tests check_0f7841316b79_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第四条（节选）　生态公益林的建设和保护应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_d0f5e6a79d4f_4 : Rule :=
  ⟨"生态公益林的建设和保护应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_d0f5e6a79d4f_4 (e : Evidence) :
    review check_d0f5e6a79d4f_4 e = .matched ↔ backed check_d0f5e6a79d4f_4 e :=
  matched_iff check_d0f5e6a79d4f_4 e
example : tests check_d0f5e6a79d4f_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十四条（节选）　社会保险行政部门、财政部门、审计机关、税务机关发现被检查对象存在社会保险基金违法违规问题时，应当提出整改建议，
同一记录办理事项核对
-/
def check_c4ffbea6240c_34 : Rule :=
  ⟨"社会保险行政部门、财政部门、审计机关、税务机关发现被检查对象存在社会保险基金违法违规问题时，应当", false, .actPropose, "整改建议"⟩
theorem rule_c4ffbea6240c_34 (e : Evidence) :
    review check_c4ffbea6240c_34 e = .matched ↔ backed check_c4ffbea6240c_34 e :=
  matched_iff check_c4ffbea6240c_34 e
example : tests check_c4ffbea6240c_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三条（节选）　粮食流通应当遵循市场调节与政府调控相结合的原则，
同一记录办理事项核对
-/
def check_41ab8e815aa6_3 : Rule :=
  ⟨"粮食流通应当", false, .actFollow, "市场调节与政府调控相结合的原则"⟩
theorem rule_41ab8e815aa6_3 (e : Evidence) :
    review check_41ab8e815aa6_3 e = .matched ↔ backed check_41ab8e815aa6_3 e :=
  matched_iff check_41ab8e815aa6_3 e
example : tests check_41ab8e815aa6_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十一条（节选）　县级以上地方红十字会应当开展多种形式的群众性宣传活动，
同一记录办理事项核对
-/
def check_b65dfe32da79_21 : Rule :=
  ⟨"县级以上地方红十字会应当", false, .actCarryOut, "多种形式的群众性宣传活动"⟩
theorem rule_b65dfe32da79_21 (e : Evidence) :
    review check_b65dfe32da79_21 e = .matched ↔ backed check_b65dfe32da79_21 e :=
  matched_iff check_b65dfe32da79_21 e
example : tests check_b65dfe32da79_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十二条（节选）　老年人子女已经死亡的，其有负担能力的孙子女、外孙子女应当履行赡养义务。
同一记录办理事项核对
-/
def check_a0eebf2a4b94_12 : Rule :=
  ⟨"老年人子女已经死亡的，其有负担能力的孙子女、外孙子女应当", false, .actFulfill, "赡养义务"⟩
theorem rule_a0eebf2a4b94_12 (e : Evidence) :
    review check_a0eebf2a4b94_12 e = .matched ↔ backed check_a0eebf2a4b94_12 e :=
  matched_iff check_a0eebf2a4b94_12 e
example : tests check_a0eebf2a4b94_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十条（节选）　候车室、候船室、候机室和公共汽车、地铁等不实行对号入座的公共交通工具应当设置老年人席位。
同一记录办理事项核对
-/
def check_a0eebf2a4b94_30 : Rule :=
  ⟨"候车室、候船室、候机室和公共汽车、地铁等不实行对号入座的公共交通工具应当", false, .actSetUp, "老年人席位"⟩
theorem rule_a0eebf2a4b94_30 (e : Evidence) :
    review check_a0eebf2a4b94_30 e = .matched ↔ backed check_a0eebf2a4b94_30 e :=
  matched_iff check_a0eebf2a4b94_30 e
example : tests check_a0eebf2a4b94_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第十九条（节选）　企业接纳学生实习，应当执行安全生产、劳动保护、职业卫生以及未成年职工、女职工劳动保护等有关法律法规规定，
同一记录办理事项核对
-/
def check_0b90049f13c7_19 : Rule :=
  ⟨"企业接纳学生实习，应当", false, .actExecute, "安全生产、劳动保护、职业卫生以及未成年职工、女职工劳动保护等有关法律法规规定"⟩
theorem rule_0b90049f13c7_19 (e : Evidence) :
    review check_0b90049f13c7_19 e = .matched ↔ backed check_0b90049f13c7_19 e :=
  matched_iff check_0b90049f13c7_19 e
example : tests check_0b90049f13c7_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第三条（节选）　节约能源（以下简称节能）工作应当遵循政府引导、市场调节、结构优化、技术推动、公众参与的原则。
同一记录办理事项核对
-/
def check_aab5993d91c1_3 : Rule :=
  ⟨"节约能源（以下简称节能）工作应当", false, .actFollow, "政府引导、市场调节、结构优化、技术推动、公众参与的原则"⟩
theorem rule_aab5993d91c1_3 (e : Evidence) :
    review check_aab5993d91c1_3 e = .matched ↔ backed check_aab5993d91c1_3 e :=
  matched_iff check_aab5993d91c1_3 e
example : tests check_aab5993d91c1_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十一条（节选）　当事人和其他参与人参与行政程序，应当履行提供真实信息、遵守法定程序、服从行政管理、协助执行公务、维护国家利益和社会公共利益等义务。
同一记录办理事项核对
-/
def check_9058c6e11002_21 : Rule :=
  ⟨"当事人和其他参与人参与行政程序，应当", false, .actFulfill, "提供真实信息、遵守法定程序、服从行政管理、协助执行公务、维护国家利益和社会公共利益等义务"⟩
theorem rule_9058c6e11002_21 (e : Evidence) :
    review check_9058c6e11002_21 e = .matched ↔ backed check_9058c6e11002_21 e :=
  matched_iff check_9058c6e11002_21 e
example : tests check_9058c6e11002_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十八条（节选）　行政给付应当遵循有利于保护公民、法人和其他组织合法权益，
同一记录办理事项核对
-/
def check_9058c6e11002_88 : Rule :=
  ⟨"行政给付应当", false, .actFollow, "有利于保护公民、法人和其他组织合法权益"⟩
theorem rule_9058c6e11002_88 (e : Evidence) :
    review check_9058c6e11002_88 e = .matched ↔ backed check_9058c6e11002_88 e :=
  matched_iff check_9058c6e11002_88 e
example : tests check_9058c6e11002_88 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十五条（节选）　国家机关、企业事业单位和其他组织应当落实主体责任，
同一记录办理事项核对
-/
def check_4f7a9ca15ba2_15 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织应当", false, .actImplement, "主体责任"⟩
theorem rule_4f7a9ca15ba2_15 (e : Evidence) :
    review check_4f7a9ca15ba2_15 e = .matched ↔ backed check_4f7a9ca15ba2_15 e :=
  matched_iff check_4f7a9ca15ba2_15 e
example : tests check_4f7a9ca15ba2_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第三十八条（节选）　监督对象应当执行财政部门、有关部门作出的行政处理、行政处罚决定，
同一记录办理事项核对
-/
def check_4f7a9ca15ba2_38 : Rule :=
  ⟨"监督对象应当", false, .actExecute, "财政部门、有关部门作出的行政处理、行政处罚决定"⟩
theorem rule_4f7a9ca15ba2_38 (e : Evidence) :
    review check_4f7a9ca15ba2_38 e = .matched ↔ backed check_4f7a9ca15ba2_38 e :=
  matched_iff check_4f7a9ca15ba2_38 e
example : tests check_4f7a9ca15ba2_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三条（节选）　经营者应当遵循公平和诚实信用的原则，
同一记录办理事项核对
-/
def check_cd12087beec2_3 : Rule :=
  ⟨"经营者应当", false, .actFollow, "公平和诚实信用的原则"⟩
theorem rule_cd12087beec2_3 (e : Evidence) :
    review check_cd12087beec2_3 e = .matched ↔ backed check_cd12087beec2_3 e :=
  matched_iff check_cd12087beec2_3 e
example : tests check_cd12087beec2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二十四条（节选）　计量行政部门依法实施计量监督检查时，被检查的经营者应当接受检查，
同一记录办理事项核对
-/
def check_cd12087beec2_24 : Rule :=
  ⟨"计量行政部门依法实施计量监督检查时，被检查的经营者应当", false, .actUndergo, "检查"⟩
theorem rule_cd12087beec2_24 (e : Evidence) :
    review check_cd12087beec2_24 e = .matched ↔ backed check_cd12087beec2_24 e :=
  matched_iff check_cd12087beec2_24 e
example : tests check_cd12087beec2_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十九条（节选）　高等院校应当设立用于存放、保管快件的场所，
同一记录办理事项核对
-/
def check_9bfbcb0f3f29_39 : Rule :=
  ⟨"高等院校应当", false, .actCreate, "用于存放、保管快件的场所"⟩
theorem rule_9bfbcb0f3f29_39 (e : Evidence) :
    review check_9bfbcb0f3f29_39 e = .matched ↔ backed check_9bfbcb0f3f29_39 e :=
  matched_iff check_9bfbcb0f3f29_39 e
example : tests check_9bfbcb0f3f29_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十一条（节选）　开展观看野生动物的旅游活动或者进行野生动物的摄影、摄像等，应当遵循警示要求，
同一记录办理事项核对
-/
def check_cb938474e9d3_21 : Rule :=
  ⟨"开展观看野生动物的旅游活动或者进行野生动物的摄影、摄像等，应当", false, .actFollow, "警示要求"⟩
theorem rule_cb938474e9d3_21 (e : Evidence) :
    review check_cb938474e9d3_21 e = .matched ↔ backed check_cb938474e9d3_21 e :=
  matched_iff check_cb938474e9d3_21 e
example : tests check_cb938474e9d3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十四条（节选）　港口、码头、船舶的所有者或者经营者应当遵守水污染防治和船舶污染防治法律、法规的规定，
同一记录办理事项核对
-/
def check_d9f6219c5c9a_34 : Rule :=
  ⟨"港口、码头、船舶的所有者或者经营者应当", false, .actObserve, "水污染防治和船舶污染防治法律、法规的规定"⟩
theorem rule_d9f6219c5c9a_34 (e : Evidence) :
    review check_d9f6219c5c9a_34 e = .matched ↔ backed check_d9f6219c5c9a_34 e :=
  matched_iff check_d9f6219c5c9a_34 e
example : tests check_d9f6219c5c9a_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第八条（节选）　船舶所有人、经营人或者管理人以及有关作业单位，应当建立健全船舶污染防治责任制和相应的管理制度，
同一记录办理事项核对
-/
def check_f7c43b52ef60_8 : Rule :=
  ⟨"船舶所有人、经营人或者管理人以及有关作业单位，应当", false, .actBuildAndImprove, "船舶污染防治责任制和相应的管理制度"⟩
theorem rule_f7c43b52ef60_8 (e : Evidence) :
    review check_f7c43b52ef60_8 e = .matched ↔ backed check_f7c43b52ef60_8 e :=
  matched_iff check_f7c43b52ef60_8 e
example : tests check_f7c43b52ef60_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第九条（节选）　船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、装卸、打捞等作业活动，应当遵守污染防治、饮用水水源保护等有关法律、法规，
同一记录办理事项核对
-/
def check_f7c43b52ef60_9 : Rule :=
  ⟨"船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、装卸、打捞等作业活动，应当", false, .actObserve, "污染防治、饮用水水源保护等有关法律、法规"⟩
theorem rule_f7c43b52ef60_9 (e : Evidence) :
    review check_f7c43b52ef60_9 e = .matched ↔ backed check_f7c43b52ef60_9 e :=
  matched_iff check_f7c43b52ef60_9 e
example : tests check_f7c43b52ef60_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十一条（节选）　码头、装卸站、水上服务区和船舶所有人、经营人或者管理人，应当制定本单位岸电设施、船舶受电设施建设和改造计划并组织实施。
同一记录办理事项核对
-/
def check_f7c43b52ef60_31 : Rule :=
  ⟨"码头、装卸站、水上服务区和船舶所有人、经营人或者管理人，应当", false, .actMake, "本单位岸电设施、船舶受电设施建设和改造计划并组织实施"⟩
theorem rule_f7c43b52ef60_31 (e : Evidence) :
    review check_f7c43b52ef60_31 e = .matched ↔ backed check_f7c43b52ef60_31 e :=
  matched_iff check_f7c43b52ef60_31 e
example : tests check_f7c43b52ef60_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十四条（节选）　在水上以通过抬升船舶尾部等方式开展更换或者检修螺旋桨、尾轴等部件的作业，应当采取污染防治措施，
同一记录办理事项核对
-/
def check_f7c43b52ef60_44 : Rule :=
  ⟨"在水上以通过抬升船舶尾部等方式开展更换或者检修螺旋桨、尾轴等部件的作业，应当", false, .actTake, "污染防治措施"⟩
theorem rule_f7c43b52ef60_44 (e : Evidence) :
    review check_f7c43b52ef60_44 e = .matched ↔ backed check_f7c43b52ef60_44 e :=
  matched_iff check_f7c43b52ef60_44 e
example : tests check_f7c43b52ef60_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十三条（节选）　发生洪涝灾害后，受灾地区的人民政府应当组织有关部门和单位，
同一记录办理事项核对
-/
def check_3744af96fb70_33 : Rule :=
  ⟨"发生洪涝灾害后，受灾地区的人民政府应当", false, .actOrganize, "有关部门和单位"⟩
theorem rule_3744af96fb70_33 (e : Evidence) :
    review check_3744af96fb70_33 e = .matched ↔ backed check_3744af96fb70_33 e :=
  matched_iff check_3744af96fb70_33 e
example : tests check_3744af96fb70_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四条（节选）　开展集体协商，应当遵循合法、公平、平等、诚信的原则，
同一记录办理事项核对
-/
def check_7456336c1af2_4 : Rule :=
  ⟨"开展集体协商，应当", false, .actFollow, "合法、公平、平等、诚信的原则"⟩
theorem rule_7456336c1af2_4 (e : Evidence) :
    review check_7456336c1af2_4 e = .matched ↔ backed check_7456336c1af2_4 e :=
  matched_iff check_7456336c1af2_4 e
example : tests check_7456336c1af2_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三条（节选）　开展预防未成年人犯罪工作，应当遵循未成年人成长规律，
同一记录办理事项核对
-/
def check_e484e80ff537_3 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", false, .actFollow, "未成年人成长规律"⟩
theorem rule_e484e80ff537_3 (e : Evidence) :
    review check_e484e80ff537_3 e = .matched ↔ backed check_e484e80ff537_3 e :=
  matched_iff check_e484e80ff537_3 e
example : tests check_e484e80ff537_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十八条（节选）　在风景名胜区内应当开展健康、有益的游览和文化娱乐活动，
同一记录办理事项核对
-/
def check_2f536304f663_28 : Rule :=
  ⟨"在风景名胜区内应当", false, .actCarryOut, "健康、有益的游览和文化娱乐活动"⟩
theorem rule_2f536304f663_28 (e : Evidence) :
    review check_2f536304f663_28 e = .matched ↔ backed check_2f536304f663_28 e :=
  matched_iff check_2f536304f663_28 e
example : tests check_2f536304f663_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十五条（节选）　食品安全监督管理、农业农村等部门应当制定本行政区域食品、食用农产品安全年度抽样检验计划，
同一记录办理事项核对
-/
def check_62d68ff1a1b0_55 : Rule :=
  ⟨"食品安全监督管理、农业农村等部门应当", false, .actMake, "本行政区域食品、食用农产品安全年度抽样检验计划"⟩
theorem rule_62d68ff1a1b0_55 (e : Evidence) :
    review check_62d68ff1a1b0_55 e = .matched ↔ backed check_62d68ff1a1b0_55 e :=
  matched_iff check_62d68ff1a1b0_55 e
example : tests check_62d68ff1a1b0_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十条（节选）　进入高速公路的车辆应当配备故障车警告标志牌和灭火器。
同一记录办理事项核对
-/
def check_c88e4faede7c_30 : Rule :=
  ⟨"进入高速公路的车辆应当", false, .actEquip, "故障车警告标志牌和灭火器"⟩
theorem rule_c88e4faede7c_30 (e : Evidence) :
    review check_c88e4faede7c_30 e = .matched ↔ backed check_c88e4faede7c_30 e :=
  matched_iff check_c88e4faede7c_30 e
example : tests check_c88e4faede7c_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
