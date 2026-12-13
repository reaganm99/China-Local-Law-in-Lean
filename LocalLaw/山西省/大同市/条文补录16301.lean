import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第十五条（节选）　建设控制地带内，除遵循本条例第十三条、第十四条的规定之外，还禁止下列活动：（一）建设工矿企业、扩张工矿用地和居民用地、新增居民区；（二）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
按引导语核对前两项的归属
-/
def check_200a2db448db_15 : Rule :=
  ⟨"建设控制地带内，除遵循本条例第十三条、第十四条的规定之外，还禁止下列活动", .member, "建设工矿企业、扩张工矿用地和居民用地、新增居民区", "开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动"⟩
theorem rule_200a2db448db_15 (e : Evidence) (i : Position) :
    review check_200a2db448db_15 e i = .listed ↔
    e.applies check_200a2db448db_15 i (words check_200a2db448db_15 i) = .yes ∧
    e.fact check_200a2db448db_15 i (words check_200a2db448db_15 i) = .yes :=
  positive_iff check_200a2db448db_15 e i
example : tests check_200a2db448db_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第十六条（节选）　云冈石窟保护区内，除遵循本条例第十三条、第十四条、第十五条的规定之外，还禁止下列活动：（一）翻拓云冈石窟雕刻品；（二）触摸、刻划、涂污、攀爬文物及其保护设施；
按引导语核对前两项的归属
-/
def check_200a2db448db_16 : Rule :=
  ⟨"云冈石窟保护区内，除遵循本条例第十三条、第十四条、第十五条的规定之外，还禁止下列活动", .member, "翻拓云冈石窟雕刻品", "触摸、刻划、涂污、攀爬文物及其保护设施"⟩
theorem rule_200a2db448db_16 (e : Evidence) (i : Position) :
    review check_200a2db448db_16 e i = .listed ↔
    e.applies check_200a2db448db_16 i (words check_200a2db448db_16 i) = .yes ∧
    e.fact check_200a2db448db_16 i (words check_200a2db448db_16 i) = .yes :=
  positive_iff check_200a2db448db_16 e i
example : tests check_200a2db448db_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十二条（节选）　市人民代表大会常务委员会对市人民政府发布的规章、决定、命令和县、区人民代表大会及其常务委员会作出的决议、决定，经审查，认为有下列不适当的情形之一的，应当予以撤销：（一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利的；（二）超越法定权限，增加公民、法人和其他组织的义务的；
按引导语核对前两项的归属
-/
def check_d204bd00ac2f_42 : Rule :=
  ⟨"市人民代表大会常务委员会对市人民政府发布的规章、决定、命令和县、区人民代表大会及其常务委员会作出的决议、决定，经审查，认为有下列不适当的情形之一的，应当予以撤销", .member, "超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利的", "超越法定权限，增加公民、法人和其他组织的义务的"⟩
theorem rule_d204bd00ac2f_42 (e : Evidence) (i : Position) :
    review check_d204bd00ac2f_42 e i = .listed ↔
    e.applies check_d204bd00ac2f_42 i (words check_d204bd00ac2f_42 i) = .yes ∧
    e.fact check_d204bd00ac2f_42 i (words check_d204bd00ac2f_42 i) = .yes :=
  positive_iff check_d204bd00ac2f_42 e i
example : tests check_d204bd00ac2f_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第四条（节选）　本行政区域内下列重大事项须向市人大常委会报告，由市人大常委会审议，必要时依法作出相应的决议、决定：（一）本市经济建设与社会发展的战略和重大改革方案；（二）贯彻实施法律、法规和民主法制建设方面的重大事项；
按引导语核对前两项的归属
-/
def check_3a216cf20964_4 : Rule :=
  ⟨"本行政区域内下列重大事项须向市人大常委会报告，由市人大常委会审议，必要时依法作出相应的决议、决定", .member, "本市经济建设与社会发展的战略和重大改革方案", "贯彻实施法律、法规和民主法制建设方面的重大事项"⟩
theorem rule_3a216cf20964_4 (e : Evidence) (i : Position) :
    review check_3a216cf20964_4 e i = .listed ↔
    e.applies check_3a216cf20964_4 i (words check_3a216cf20964_4 i) = .yes ∧
    e.fact check_3a216cf20964_4 i (words check_3a216cf20964_4 i) = .yes :=
  positive_iff check_3a216cf20964_4 e i
example : tests check_3a216cf20964_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十七条（节选）　市人大常委会对有本规定第十六条所列行为之一的，根据情节作如下处理：（一）责成有关机关或人员作出书面检查；（二）对有关机关或人员给予通报批评；
按引导语核对前两项的归属
-/
def check_3a216cf20964_17 : Rule :=
  ⟨"市人大常委会对有本规定第十六条所列行为之一的，根据情节作如下处理", .member, "责成有关机关或人员作出书面检查", "对有关机关或人员给予通报批评"⟩
theorem rule_3a216cf20964_17 (e : Evidence) (i : Position) :
    review check_3a216cf20964_17 e i = .listed ↔
    e.applies check_3a216cf20964_17 i (words check_3a216cf20964_17 i) = .yes ∧
    e.fact check_3a216cf20964_17 i (words check_3a216cf20964_17 i) = .yes :=
  positive_iff check_3a216cf20964_17 e i
example : tests check_3a216cf20964_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十三条（节选）　禁止在下列区域和地点设立再生资源回收站点：（一）城市建成区内的主干道两侧一百米范围内；（二）城市建成区内的国道、省道、高速公路及河道两侧二百米范围内；
按引导语核对前两项禁止事项
-/
def check_b32ac3500a45_13 : Rule :=
  ⟨"禁止在下列区域和地点设立再生资源回收站点", .ban, "城市建成区内的主干道两侧一百米范围内", "城市建成区内的国道、省道、高速公路及河道两侧二百米范围内"⟩
theorem rule_b32ac3500a45_13 (e : Evidence) (i : Position) :
    review check_b32ac3500a45_13 e i = .prohibited ↔
    e.applies check_b32ac3500a45_13 i (words check_b32ac3500a45_13 i) = .yes ∧
    e.fact check_b32ac3500a45_13 i (words check_b32ac3500a45_13 i) = .yes :=
  positive_iff check_b32ac3500a45_13 e i
example : tests check_b32ac3500a45_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十四条（节选）　农村公路的养护权，应当按照公平竞争的原则，通过公开招标方式取得：（一）县道养护在市人民政府交通运输主管部门监督下，由县（区）人民政府交通运输主管部门组织公开招标，择优确定有相应资质的专业养护作业单位投标承包；（二）乡、村道养护在县（区）人民政府交通运输主管部门监督下，由乡（镇）人民政府组织公开招标，日常养护可由当地农民采用分段承包、日养到户、责任到人的方式投标承包，养护大、中修和改善工程，应当由有相应资质的专业养护作业单位投标承包。
按引导语核对前两项的归属
-/
def check_fdc9dd0261d6_24 : Rule :=
  ⟨"农村公路的养护权，应当按照公平竞争的原则，通过公开招标方式取得", .member, "县道养护在市人民政府交通运输主管部门监督下，由县（区）人民政府交通运输主管部门组织公开招标，择优确定有相应资质的专业养护作业单位投标承包", "乡、村道养护在县（区）人民政府交通运输主管部门监督下，由乡（镇）人民政府组织公开招标，日常养护可由当地农民采用分段承包、日养到户、责任到人的方式投标承包，养护大、中修和改善工程，应当由有相应资质的专业养护作业单位投标承包"⟩
theorem rule_fdc9dd0261d6_24 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_24 e i = .listed ↔
    e.applies check_fdc9dd0261d6_24 i (words check_fdc9dd0261d6_24 i) = .yes ∧
    e.fact check_fdc9dd0261d6_24 i (words check_fdc9dd0261d6_24 i) = .yes :=
  positive_iff check_fdc9dd0261d6_24 e i
example : tests check_fdc9dd0261d6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四十三条（节选）　违反本条例规定，有下列扰乱公共秩序、妨害社会管理等违反治安管理行为之一的，由公安机关予以处罚：（一）携带犬只外出未佩戴犬牌、未使用符合要求的犬绳牵领，或者将犬只交由无民事行为能力人、限制民事行为能力人单独牵领的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款。（二）携带犬只乘坐除出租车、网约车以外的公共交通工具的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款。
按引导语核对前两项的归属
-/
def check_5432534a8641_43 : Rule :=
  ⟨"违反本条例规定，有下列扰乱公共秩序、妨害社会管理等违反治安管理行为之一的，由公安机关予以处罚", .member, "携带犬只外出未佩戴犬牌、未使用符合要求的犬绳牵领，或者将犬只交由无民事行为能力人、限制民事行为能力人单独牵领的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款", "携带犬只乘坐除出租车、网约车以外的公共交通工具的，予以警告；警告后拒不改正的，处五十元以上二百元以下罚款"⟩
theorem rule_5432534a8641_43 (e : Evidence) (i : Position) :
    review check_5432534a8641_43 e i = .listed ↔
    e.applies check_5432534a8641_43 i (words check_5432534a8641_43 i) = .yes ∧
    e.fact check_5432534a8641_43 i (words check_5432534a8641_43 i) = .yes :=
  positive_iff check_5432534a8641_43 e i
example : tests check_5432534a8641_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第二十九条（节选）　禁止从事下列危及排水与污水处理设施安全的活动：（一）损毁、盗窃排水与污水处理设施；（二）穿凿、堵塞排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_81893798a640_29 : Rule :=
  ⟨"禁止从事下列危及排水与污水处理设施安全的活动", .ban, "损毁、盗窃排水与污水处理设施", "穿凿、堵塞排水与污水处理设施"⟩
theorem rule_81893798a640_29 (e : Evidence) (i : Position) :
    review check_81893798a640_29 e i = .prohibited ↔
    e.applies check_81893798a640_29 i (words check_81893798a640_29 i) = .yes ∧
    e.fact check_81893798a640_29 i (words check_81893798a640_29 i) = .yes :=
  positive_iff check_81893798a640_29 e i
example : tests check_81893798a640_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十一条（节选）　违反本条例规定，有下列行为之一的，由所在学校予以制止；违反治安管理规定的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任：（一）侵占、破坏学校的校舍、场地、设备及其他财产的行为；（二）冲击、扰乱、破坏学校的教学秩序和教育环境的行为；
按引导语核对前两项的归属
-/
def check_ad8cd816021b_31 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由所在学校予以制止；违反治安管理规定的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任", .member, "侵占、破坏学校的校舍、场地、设备及其他财产的行为", "冲击、扰乱、破坏学校的教学秩序和教育环境的行为"⟩
theorem rule_ad8cd816021b_31 (e : Evidence) (i : Position) :
    review check_ad8cd816021b_31 e i = .listed ↔
    e.applies check_ad8cd816021b_31 i (words check_ad8cd816021b_31 i) = .yes ∧
    e.fact check_ad8cd816021b_31 i (words check_ad8cd816021b_31 i) = .yes :=
  positive_iff check_ad8cd816021b_31 e i
example : tests check_ad8cd816021b_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第七条（节选）　公民应当维护公共秩序，遵守下列规定：（一）举止得体，语言文明，不大声喧哗；（二）等候服务时，遵守秩序，依次排队；
按引导语核对前两项义务
-/
def check_bfb042dda410_7 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列规定", .must, "举止得体，语言文明，不大声喧哗", "等候服务时，遵守秩序，依次排队"⟩
theorem rule_bfb042dda410_7 (e : Evidence) (i : Position) :
    review check_bfb042dda410_7 e i = .fulfilled ↔
    e.applies check_bfb042dda410_7 i (words check_bfb042dda410_7 i) = .yes ∧
    e.fact check_bfb042dda410_7 i (words check_bfb042dda410_7 i) = .yes :=
  positive_iff check_bfb042dda410_7 e i
example : tests check_bfb042dda410_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十三条（节选）　倡导助人为乐，鼓励下列行为：（一）为行动不便利或者有其他特殊困难的人士提供帮助和扶持；（二）采取合法、适当的方式实施见义勇为；
按引导语核对前两项的归属
-/
def check_bfb042dda410_13 : Rule :=
  ⟨"倡导助人为乐，鼓励下列行为", .member, "为行动不便利或者有其他特殊困难的人士提供帮助和扶持", "采取合法、适当的方式实施见义勇为"⟩
theorem rule_bfb042dda410_13 (e : Evidence) (i : Position) :
    review check_bfb042dda410_13 e i = .listed ↔
    e.applies check_bfb042dda410_13 i (words check_bfb042dda410_13 i) = .yes ∧
    e.fact check_bfb042dda410_13 i (words check_bfb042dda410_13 i) = .yes :=
  positive_iff check_bfb042dda410_13 e i
example : tests check_bfb042dda410_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十五条（节选）　生态环境、水务等有关部门应当通过政府和本部门的网站或者其他便于公众查阅方式，定期公开下列信息：（一）水环境质量；（二）各级河长名单；
按引导语核对前两项的归属
-/
def check_e3b261dde8e6_15 : Rule :=
  ⟨"生态环境、水务等有关部门应当通过政府和本部门的网站或者其他便于公众查阅方式，定期公开下列信息", .member, "水环境质量", "各级河长名单"⟩
theorem rule_e3b261dde8e6_15 (e : Evidence) (i : Position) :
    review check_e3b261dde8e6_15 e i = .listed ↔
    e.applies check_e3b261dde8e6_15 i (words check_e3b261dde8e6_15 i) = .yes ∧
    e.fact check_e3b261dde8e6_15 i (words check_e3b261dde8e6_15 i) = .yes :=
  positive_iff check_e3b261dde8e6_15 e i
example : tests check_e3b261dde8e6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十二条（节选）　有下列情形之一的属于无证采矿：（一）无采矿许可证开采煤炭资源的；（二）采矿许可证有效期满，未办理延续登记，自行废止的；
按引导语核对前两项的归属
-/
def check_a58592d3c24a_42 : Rule :=
  ⟨"有下列情形之一的属于无证采矿", .member, "无采矿许可证开采煤炭资源的", "采矿许可证有效期满，未办理延续登记，自行废止的"⟩
theorem rule_a58592d3c24a_42 (e : Evidence) (i : Position) :
    review check_a58592d3c24a_42 e i = .listed ↔
    e.applies check_a58592d3c24a_42 i (words check_a58592d3c24a_42 i) = .yes ∧
    e.fact check_a58592d3c24a_42 i (words check_a58592d3c24a_42 i) = .yes :=
  positive_iff check_a58592d3c24a_42 e i
example : tests check_a58592d3c24a_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三十三条（节选）　物业管理服务应当保持物业管理区域物业共用部分、共用设施设备完好，环境整洁舒适、公共秩序良好，保障物业使用方便、安全，并按照下列要求提供服务：（一）履行物业服务合同，按照国家规定的技术标准和规范实施管理服务；（二）在业主、使用人使用物业前，将物业共用部分和共用设施设备使用、维护的方法、注意事项以及法律、法规、规章的有关规定书面告知业主、使用人；
按引导语核对前两项的归属
-/
def check_e3545483c009_33 : Rule :=
  ⟨"物业管理服务应当保持物业管理区域物业共用部分、共用设施设备完好，环境整洁舒适、公共秩序良好，保障物业使用方便、安全，并按照下列要求提供服务", .member, "履行物业服务合同，按照国家规定的技术标准和规范实施管理服务", "在业主、使用人使用物业前，将物业共用部分和共用设施设备使用、维护的方法、注意事项以及法律、法规、规章的有关规定书面告知业主、使用人"⟩
theorem rule_e3545483c009_33 (e : Evidence) (i : Position) :
    review check_e3545483c009_33 e i = .listed ↔
    e.applies check_e3545483c009_33 i (words check_e3545483c009_33 i) = .yes ∧
    e.fact check_e3545483c009_33 i (words check_e3545483c009_33 i) = .yes :=
  positive_iff check_e3545483c009_33 e i
example : tests check_e3545483c009_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第三十六条（节选）　本条例下列用语的含义：（一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等。（二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾。
按引导语核对前两项的归属
-/
def check_08e395906c66_36 : Rule :=
  ⟨"本条例下列用语的含义", .member, "可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等", "厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾"⟩
theorem rule_08e395906c66_36 (e : Evidence) (i : Position) :
    review check_08e395906c66_36 e i = .listed ↔
    e.applies check_08e395906c66_36 i (words check_08e395906c66_36 i) = .yes ∧
    e.fact check_08e395906c66_36 i (words check_08e395906c66_36 i) = .yes :=
  positive_iff check_08e395906c66_36 e i
example : tests check_08e395906c66_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十七条（节选）　行政执法机关违反本条例规定，市、县（区）人民代表大会常务委员会视情节轻重可以作如下处理：（一）责成有关机关自行复查、纠正违法执法行为；（二）责成有关机关自行改正或者撤销不适当的规范性文件；
按引导语核对前两项的归属
-/
def check_5fe93e8bc769_37 : Rule :=
  ⟨"行政执法机关违反本条例规定，市、县（区）人民代表大会常务委员会视情节轻重可以作如下处理", .member, "责成有关机关自行复查、纠正违法执法行为", "责成有关机关自行改正或者撤销不适当的规范性文件"⟩
theorem rule_5fe93e8bc769_37 (e : Evidence) (i : Position) :
    review check_5fe93e8bc769_37 e i = .listed ↔
    e.applies check_5fe93e8bc769_37 i (words check_5fe93e8bc769_37 i) = .yes ∧
    e.fact check_5fe93e8bc769_37 i (words check_5fe93e8bc769_37 i) = .yes :=
  positive_iff check_5fe93e8bc769_37 e i
example : tests check_5fe93e8bc769_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第十九条（节选）　从事餐厨废弃物处置的企业，应当遵守下列规定：（一）按相关规定和技术标准，处置餐厨废弃物；（二）生产的产品应当符合相关质量标准，产生的废水、废气、废渣应当符合环保标准，防止二次污染；
按引导语核对前两项义务
-/
def check_484ceb686cc5_19 : Rule :=
  ⟨"从事餐厨废弃物处置的企业，应当遵守下列规定", .must, "按相关规定和技术标准，处置餐厨废弃物", "生产的产品应当符合相关质量标准，产生的废水、废气、废渣应当符合环保标准，防止二次污染"⟩
theorem rule_484ceb686cc5_19 (e : Evidence) (i : Position) :
    review check_484ceb686cc5_19 e i = .fulfilled ↔
    e.applies check_484ceb686cc5_19 i (words check_484ceb686cc5_19 i) = .yes ∧
    e.fact check_484ceb686cc5_19 i (words check_484ceb686cc5_19 i) = .yes :=
  positive_iff check_484ceb686cc5_19 e i
example : tests check_484ceb686cc5_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
