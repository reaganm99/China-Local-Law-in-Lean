import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十八条（节选）　教师应当取得国家规定的相应教师资格。学校不得聘用未取得教师资格的人员从事教育教学工作。
先义务后禁止分句核对
-/
def check_98ff8c4e68c3_38 : Rule :=
  ⟨⟨"教师", .must, "取得国家规定的相应教师资格"⟩, ⟨"学校", .mustNot, "聘用未取得教师资格的人员从事教育教学工作"⟩⟩
theorem rule_98ff8c4e68c3_38 (e : Evidence) :
    review check_98ff8c4e68c3_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_98ff8c4e68c3_38.first = .yes ∧ e.happened true check_98ff8c4e68c3_38.first = desired .must) ∧
      (e.applies false check_98ff8c4e68c3_38.second = .yes ∧ e.happened false check_98ff8c4e68c3_38.second = desired .mustNot) :=
  both_iff check_98ff8c4e68c3_38 e
example : tests check_98ff8c4e68c3_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二十三条（节选）　台儿庄古城内的单位和个人应当采用清洁燃料、能源，对排烟装置采取消烟除尘措施，不得直接燃烧煤炭。
先义务后禁止分句核对
-/
def check_8da92f8a6530_23 : Rule :=
  ⟨⟨"台儿庄古城内的单位和个人", .must, "采用清洁燃料、能源，对排烟装置采取消烟除尘措施"⟩, ⟨"台儿庄古城内的单位和个人", .mustNot, "直接燃烧煤炭"⟩⟩
theorem rule_8da92f8a6530_23 (e : Evidence) :
    review check_8da92f8a6530_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8da92f8a6530_23.first = .yes ∧ e.happened true check_8da92f8a6530_23.first = desired .must) ∧
      (e.applies false check_8da92f8a6530_23.second = .yes ∧ e.happened false check_8da92f8a6530_23.second = desired .mustNot) :=
  both_iff check_8da92f8a6530_23 e
example : tests check_8da92f8a6530_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强固体废物污染防治宣传教育和科学普及，推行绿色发展方式，倡导无废理念和简约适度、绿色低碳、文明健康的生活方式、消费模式。公民应当增强生态环境保护意识，自觉履行固体废物污染防治义务。
两项义务分句核对
-/
def check_0655d78b77ae_7 : Rule :=
  ⟨⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体", .must, "加强固体废物污染防治宣传教育和科学普及，推行绿色发展方式，倡导无废理念和简约适度、绿色低碳、文明健康的生活方式、消费模式"⟩, ⟨"公民", .must, "增强生态环境保护意识，自觉履行固体废物污染防治义务"⟩⟩
theorem rule_0655d78b77ae_7 (e : Evidence) :
    review check_0655d78b77ae_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0655d78b77ae_7.first = .yes ∧ e.happened true check_0655d78b77ae_7.first = desired .must) ∧
      (e.applies false check_0655d78b77ae_7.second = .yes ∧ e.happened false check_0655d78b77ae_7.second = desired .must) :=
  both_iff check_0655d78b77ae_7 e
example : tests check_0655d78b77ae_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第六条（节选）　地方金融组织应当合法经营，诚实守信，自担风险，自我约束，不得损害社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_071ecaa0feff_6 : Rule :=
  ⟨⟨"地方金融组织", .must, "合法经营，诚实守信，自担风险，自我约束"⟩, ⟨"地方金融组织", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_071ecaa0feff_6 (e : Evidence) :
    review check_071ecaa0feff_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_071ecaa0feff_6.first = .yes ∧ e.happened true check_071ecaa0feff_6.first = desired .must) ∧
      (e.applies false check_071ecaa0feff_6.second = .yes ∧ e.happened false check_071ecaa0feff_6.second = desired .mustNot) :=
  both_iff check_071ecaa0feff_6 e
example : tests check_071ecaa0feff_6 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第十一条（节选）　民间资本管理机构、民间融资登记服务机构等民间融资机构应当按照核准的经营范围和区域开展业务，促进民间资金供需规范有序对接。民间资本管理机构应当针对实体经济项目开展股权投资、债权投资、短期财务性投资、资本投资咨询等服务。
两项义务分句核对
-/
def check_071ecaa0feff_11 : Rule :=
  ⟨⟨"民间资本管理机构、民间融资登记服务机构等民间融资机构", .must, "按照核准的经营范围和区域开展业务，促进民间资金供需规范有序对接"⟩, ⟨"民间资本管理机构", .must, "针对实体经济项目开展股权投资、债权投资、短期财务性投资、资本投资咨询等服务"⟩⟩
theorem rule_071ecaa0feff_11 (e : Evidence) :
    review check_071ecaa0feff_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_071ecaa0feff_11.first = .yes ∧ e.happened true check_071ecaa0feff_11.first = desired .must) ∧
      (e.applies false check_071ecaa0feff_11.second = .yes ∧ e.happened false check_071ecaa0feff_11.second = desired .must) :=
  both_iff check_071ecaa0feff_11 e
example : tests check_071ecaa0feff_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十七条（节选）　企业事业单位和其他生产经营者应当严格执行国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定，建立科学有效的回收利用和安全处置制度，不得随意排放、抛洒或者丢弃。
先义务后禁止分句核对
-/
def check_3a96df763123_37 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "严格执行国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定，建立科学有效的回收利用和安全处置制度"⟩, ⟨"企业事业单位和其他生产经营者", .mustNot, "随意排放、抛洒或者丢弃"⟩⟩
theorem rule_3a96df763123_37 (e : Evidence) :
    review check_3a96df763123_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3a96df763123_37.first = .yes ∧ e.happened true check_3a96df763123_37.first = desired .must) ∧
      (e.applies false check_3a96df763123_37.second = .yes ∧ e.happened false check_3a96df763123_37.second = desired .mustNot) :=
  both_iff check_3a96df763123_37 e
example : tests check_3a96df763123_37 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十五条（节选）　生产经营单位应当明确本单位从业人员配备劳动防护用品的种类和型号，为从业人员无偿提供符合标准的劳动防护用品，督促、检查、教育从业人员正确佩戴和使用，不得以货币形式或者其他物品替代。
先义务后禁止分句核对
-/
def check_f2944509df6c_25 : Rule :=
  ⟨⟨"生产经营单位", .must, "明确本单位从业人员配备劳动防护用品的种类和型号，为从业人员无偿提供符合标准的劳动防护用品，督促、检查、教育从业人员正确佩戴和使用"⟩, ⟨"生产经营单位", .mustNot, "以货币形式或者其他物品替代"⟩⟩
theorem rule_f2944509df6c_25 (e : Evidence) :
    review check_f2944509df6c_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f2944509df6c_25.first = .yes ∧ e.happened true check_f2944509df6c_25.first = desired .must) ∧
      (e.applies false check_f2944509df6c_25.second = .yes ∧ e.happened false check_f2944509df6c_25.second = desired .mustNot) :=
  both_iff check_f2944509df6c_25 e
example : tests check_f2944509df6c_25 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十条（节选）　中学和中等职业学校应当重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力。特殊教育学校应当重点指导父母或者其他监护人帮助未成年人树立自尊、自信、自强、自立的精神和维护自身合法权益的意识，掌握适合未成年人的生活技能和学习方法，形成适应社会的基本能力。
两项义务分句核对
-/
def check_472da91e071c_30 : Rule :=
  ⟨⟨"中学和中等职业学校", .must, "重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力"⟩, ⟨"特殊教育学校", .must, "重点指导父母或者其他监护人帮助未成年人树立自尊、自信、自强、自立的精神和维护自身合法权益的意识，掌握适合未成年人的生活技能和学习方法，形成适应社会的基本能力"⟩⟩
theorem rule_472da91e071c_30 (e : Evidence) :
    review check_472da91e071c_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_472da91e071c_30.first = .yes ∧ e.happened true check_472da91e071c_30.first = desired .must) ∧
      (e.applies false check_472da91e071c_30.second = .yes ∧ e.happened false check_472da91e071c_30.second = desired .must) :=
  both_iff check_472da91e071c_30 e
example : tests check_472da91e071c_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三十一条（节选）　公共就业服务机构应当不断提高服务质量和效率，积极拓展服务功能，不得从事经营性活动。
先义务后禁止分句核对
-/
def check_b44000a27e24_31 : Rule :=
  ⟨⟨"公共就业服务机构", .must, "不断提高服务质量和效率，积极拓展服务功能"⟩, ⟨"公共就业服务机构", .mustNot, "从事经营性活动"⟩⟩
theorem rule_b44000a27e24_31 (e : Evidence) :
    review check_b44000a27e24_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b44000a27e24_31.first = .yes ∧ e.happened true check_b44000a27e24_31.first = desired .must) ∧
      (e.applies false check_b44000a27e24_31.second = .yes ∧ e.happened false check_b44000a27e24_31.second = desired .mustNot) :=
  both_iff check_b44000a27e24_31 e
example : tests check_b44000a27e24_31 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十七条（节选）　各级科学技术行政部门应当依照《中华人民共和国统计法》和有关技术市场统计的规定，向有关部门如实提供技术市场统计资料和情况，不得拒报、迟报、虚报和瞒报。
先义务后禁止分句核对
-/
def check_65ecae6791f3_17 : Rule :=
  ⟨⟨"各级科学技术行政部门", .must, "依照《中华人民共和国统计法》和有关技术市场统计的规定，向有关部门如实提供技术市场统计资料和情况"⟩, ⟨"各级科学技术行政部门", .mustNot, "拒报、迟报、虚报和瞒报"⟩⟩
theorem rule_65ecae6791f3_17 (e : Evidence) :
    review check_65ecae6791f3_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_65ecae6791f3_17.first = .yes ∧ e.happened true check_65ecae6791f3_17.first = desired .must) ∧
      (e.applies false check_65ecae6791f3_17.second = .yes ∧ e.happened false check_65ecae6791f3_17.second = desired .mustNot) :=
  both_iff check_65ecae6791f3_17 e
example : tests check_65ecae6791f3_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十五条（节选）　设置、使用无线电台（站）的单位和个人应当严格执行国家和省环境保护法律、法规以及相关技术规范，建立健全电磁辐射污染防治责任制度，采取辐射安全与防护措施，防止造成电磁辐射污染。设置、使用无线电台（站）的单位和个人应当在无线电台（站）周边设置标识，并对天线、馈线和铁塔、支架等附属物进行美化或者隐蔽，使其与周围环境相协调。
两项义务分句核对
-/
def check_64bbfdf49564_25 : Rule :=
  ⟨⟨"设置、使用无线电台（站）的单位和个人", .must, "严格执行国家和省环境保护法律、法规以及相关技术规范，建立健全电磁辐射污染防治责任制度，采取辐射安全与防护措施，防止造成电磁辐射污染"⟩, ⟨"设置、使用无线电台（站）的单位和个人", .must, "在无线电台（站）周边设置标识，并对天线、馈线和铁塔、支架等附属物进行美化或者隐蔽，使其与周围环境相协调"⟩⟩
theorem rule_64bbfdf49564_25 (e : Evidence) :
    review check_64bbfdf49564_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_64bbfdf49564_25.first = .yes ∧ e.happened true check_64bbfdf49564_25.first = desired .must) ∧
      (e.applies false check_64bbfdf49564_25.second = .yes ∧ e.happened false check_64bbfdf49564_25.second = desired .must) :=
  both_iff check_64bbfdf49564_25 e
example : tests check_64bbfdf49564_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十九条（节选）　水路运输和水路运输辅助业务经营者应当按照国家和省有关水路旅客、货物运输的规定、质量标准以及合同的约定，为旅客、货主提供安全、便捷、优质的服务，不得垄断货源、强行提供服务或者采用其他不正当手段妨碍公平竞争。
先义务后禁止分句核对
-/
def check_be691cf34257_29 : Rule :=
  ⟨⟨"水路运输和水路运输辅助业务经营者", .must, "按照国家和省有关水路旅客、货物运输的规定、质量标准以及合同的约定，为旅客、货主提供安全、便捷、优质的服务"⟩, ⟨"水路运输和水路运输辅助业务经营者", .mustNot, "垄断货源、强行提供服务或者采用其他不正当手段妨碍公平竞争"⟩⟩
theorem rule_be691cf34257_29 (e : Evidence) :
    review check_be691cf34257_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_be691cf34257_29.first = .yes ∧ e.happened true check_be691cf34257_29.first = desired .must) ∧
      (e.applies false check_be691cf34257_29.second = .yes ∧ e.happened false check_be691cf34257_29.second = desired .mustNot) :=
  both_iff check_be691cf34257_29 e
example : tests check_be691cf34257_29 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十一条（节选）　单位、家庭和个人应当将废旧家具等大件垃圾投放至指定收集点或者预约大件垃圾收集企业上门收集。生活垃圾主管部门应当合理布局大件垃圾收集点，建立大件垃圾预约收集机制，公开垃圾收集点信息以及预约服务信息。
两项义务分句核对
-/
def check_199caf521fb5_21 : Rule :=
  ⟨⟨"单位、家庭和个人", .must, "将废旧家具等大件垃圾投放至指定收集点或者预约大件垃圾收集企业上门收集"⟩, ⟨"生活垃圾主管部门", .must, "合理布局大件垃圾收集点，建立大件垃圾预约收集机制，公开垃圾收集点信息以及预约服务信息"⟩⟩
theorem rule_199caf521fb5_21 (e : Evidence) :
    review check_199caf521fb5_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_199caf521fb5_21.first = .yes ∧ e.happened true check_199caf521fb5_21.first = desired .must) ∧
      (e.applies false check_199caf521fb5_21.second = .yes ∧ e.happened false check_199caf521fb5_21.second = desired .must) :=
  both_iff check_199caf521fb5_21 e
example : tests check_199caf521fb5_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十条（节选）　县级以上人民政府及其有关部门应当遵循节约集约利用资源的原则，按照国土空间规划，合理安排相应的电力设施用地、架空电力线路走廊和地下电缆通道，不得在架空电力线路走廊和地下电缆通道内批准其他妨碍电力设施安全的建设项目。
先义务后禁止分句核对
-/
def check_eb386d22c9e8_20 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .must, "遵循节约集约利用资源的原则，按照国土空间规划，合理安排相应的电力设施用地、架空电力线路走廊和地下电缆通道"⟩, ⟨"县级以上人民政府及其有关部门", .mustNot, "在架空电力线路走廊和地下电缆通道内批准其他妨碍电力设施安全的建设项目"⟩⟩
theorem rule_eb386d22c9e8_20 (e : Evidence) :
    review check_eb386d22c9e8_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eb386d22c9e8_20.first = .yes ∧ e.happened true check_eb386d22c9e8_20.first = desired .must) ∧
      (e.applies false check_eb386d22c9e8_20.second = .yes ∧ e.happened false check_eb386d22c9e8_20.second = desired .mustNot) :=
  both_iff check_eb386d22c9e8_20 e
example : tests check_eb386d22c9e8_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十五条（节选）　包车客运经营者应当持有包车票或者包车合同，凭车籍所在地县级以上人民政府交通运输主管部门核发的包车客运标志牌，按照约定的时间、起讫地和线路运营，不得招揽包车合同外的旅客乘车。
先义务后禁止分句核对
-/
def check_9086c9792e3b_15 : Rule :=
  ⟨⟨"包车客运经营者", .must, "持有包车票或者包车合同，凭车籍所在地县级以上人民政府交通运输主管部门核发的包车客运标志牌，按照约定的时间、起讫地和线路运营"⟩, ⟨"包车客运经营者", .mustNot, "招揽包车合同外的旅客乘车"⟩⟩
theorem rule_9086c9792e3b_15 (e : Evidence) :
    review check_9086c9792e3b_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9086c9792e3b_15.first = .yes ∧ e.happened true check_9086c9792e3b_15.first = desired .must) ∧
      (e.applies false check_9086c9792e3b_15.second = .yes ∧ e.happened false check_9086c9792e3b_15.second = desired .mustNot) :=
  both_iff check_9086c9792e3b_15 e
example : tests check_9086c9792e3b_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十八条（节选）　机动车维修经营者应当实行配件采购登记制度，建立配件登记档案，实行重要配件入库制度，不得使用假冒伪劣配件维修机动车。
先义务后禁止分句核对
-/
def check_9086c9792e3b_38 : Rule :=
  ⟨⟨"机动车维修经营者", .must, "实行配件采购登记制度，建立配件登记档案，实行重要配件入库制度"⟩, ⟨"机动车维修经营者", .mustNot, "使用假冒伪劣配件维修机动车"⟩⟩
theorem rule_9086c9792e3b_38 (e : Evidence) :
    review check_9086c9792e3b_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9086c9792e3b_38.first = .yes ∧ e.happened true check_9086c9792e3b_38.first = desired .must) ∧
      (e.applies false check_9086c9792e3b_38.second = .yes ∧ e.happened false check_9086c9792e3b_38.second = desired .mustNot) :=
  both_iff check_9086c9792e3b_38 e
example : tests check_9086c9792e3b_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十九条（节选）　教育、妇女联合会、人民检察院、人民法院等部门和单位应当按照职责采取针对性措施，为留守未成年人家庭、困境未成年人家庭、遭受家庭暴力或者违法犯罪侵害的未成年人家庭、离异或者单亲的未成年人家庭等，提供家庭教育指导和服务。学校应当健全与未成年学生的父母或者其他监护人的联系制度，通过成立家长委员会、召开家长会、开展家访等方式，及时反映和了解未成年学生的情况，指导、帮助未成年学生的父母或者其他监护人学习科学的家庭教育方法和预防未成年人犯罪教育的相关知识。
两项义务分句核对
-/
def check_0384efc776c0_19 : Rule :=
  ⟨⟨"教育、妇女联合会、人民检察院、人民法院等部门和单位", .must, "按照职责采取针对性措施，为留守未成年人家庭、困境未成年人家庭、遭受家庭暴力或者违法犯罪侵害的未成年人家庭、离异或者单亲的未成年人家庭等，提供家庭教育指导和服务"⟩, ⟨"学校", .must, "健全与未成年学生的父母或者其他监护人的联系制度，通过成立家长委员会、召开家长会、开展家访等方式，及时反映和了解未成年学生的情况，指导、帮助未成年学生的父母或者其他监护人学习科学的家庭教育方法和预防未成年人犯罪教育的相关知识"⟩⟩
theorem rule_0384efc776c0_19 (e : Evidence) :
    review check_0384efc776c0_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0384efc776c0_19.first = .yes ∧ e.happened true check_0384efc776c0_19.first = desired .must) ∧
      (e.applies false check_0384efc776c0_19.second = .yes ∧ e.happened false check_0384efc776c0_19.second = desired .must) :=
  both_iff check_0384efc776c0_19 e
example : tests check_0384efc776c0_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
