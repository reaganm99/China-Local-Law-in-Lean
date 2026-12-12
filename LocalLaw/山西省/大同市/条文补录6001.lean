import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第十九条（节选）　发现安全隐患，应当采取控制措施，并及时向市人民政府和市文物主管部门报告。
同案两步履行核对
-/
def check_200a2db448db_19 : Rule :=
  ⟨"发现安全隐患，应当", "采取控制措施", "并", "及时向市人民政府和市文物主管部门报告", .must⟩
theorem rule_200a2db448db_19 (e : Evidence) :
    review check_200a2db448db_19 e = .met ↔ complete check_200a2db448db_19 e :=
  met_iff check_200a2db448db_19 e
example : tests check_200a2db448db_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第三十六条（节选）　从事经营活动，应当合法，不得误导、纠缠、诱骗或者胁迫旅游者消费。
同案履行及禁止核对
-/
def check_200a2db448db_36 : Rule :=
  ⟨"从事经营活动，应当", "合法", "不得", "误导、纠缠、诱骗或者胁迫旅游者消费", .mustNot⟩
theorem rule_200a2db448db_36 (e : Evidence) :
    review check_200a2db448db_36 e = .met ↔ complete check_200a2db448db_36 e :=
  met_iff check_200a2db448db_36 e
example : tests check_200a2db448db_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二十条（节选）　在大同土林景区进行经营活动，应当在管理机构指定的地点经营，不得强行兜售商品。
同案履行及禁止核对
-/
def check_441f4910760c_20 : Rule :=
  ⟨"在大同土林景区进行经营活动，应当", "在管理机构指定的地点经营", "不得", "强行兜售商品", .mustNot⟩
theorem rule_441f4910760c_20 (e : Evidence) :
    review check_441f4910760c_20 e = .met ↔ complete check_441f4910760c_20 e :=
  met_iff check_441f4910760c_20 e
example : tests check_441f4910760c_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二十四条（节选）　取得大同土林经营权的单位和个人，应当履行保护大同土林的义务，不得破坏土林地貌景观。
同案履行及禁止核对
-/
def check_441f4910760c_24 : Rule :=
  ⟨"取得大同土林经营权的单位和个人，应当", "履行保护大同土林的义务", "不得", "破坏土林地貌景观", .mustNot⟩
theorem rule_441f4910760c_24 (e : Evidence) :
    review check_441f4910760c_24 e = .met ↔ complete check_441f4910760c_24 e :=
  met_iff check_441f4910760c_24 e
example : tests check_441f4910760c_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第十三条（节选）　一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
并列行动分别核对
-/
def check_342ec474b78a_13 : Rule :=
  ⟨"一切组织和个人都必须", "尊重代表的权利", "", "支持代表执行代表职务", .must⟩
theorem rule_342ec474b78a_13 (e : Evidence) :
    review check_342ec474b78a_13 e = .met ↔ complete check_342ec474b78a_13 e :=
  met_iff check_342ec474b78a_13 e
example : tests check_342ec474b78a_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第九条（节选）　市人民政府、市中级人民法院、市人民检察院向市人大常委会提请审议的重大事项议案应当在常委会举行十日前正式报送市人大常委会办公室，并同时提交有关资料。
同案两步履行核对
-/
def check_3a216cf20964_9 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院向市人大常委会提请审议的重大事项议案应当", "在常委会举行十日前正式报送市人大常委会办公室", "并", "同时提交有关资料", .must⟩
theorem rule_3a216cf20964_9 (e : Evidence) :
    review check_3a216cf20964_9 e = .met ↔ complete check_3a216cf20964_9 e :=
  met_iff check_3a216cf20964_9 e
example : tests check_3a216cf20964_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十条（节选）　市人大常委会会议审议重大事项议案时，议案的提出人应当到会，并就有关询问作出答复。
同案两步履行核对
-/
def check_3a216cf20964_10 : Rule :=
  ⟨"市人大常委会会议审议重大事项议案时，议案的提出人应当", "到会", "并", "就有关询问作出答复", .must⟩
theorem rule_3a216cf20964_10 (e : Evidence) :
    review check_3a216cf20964_10 e = .met ↔ complete check_3a216cf20964_10 e :=
  met_iff check_3a216cf20964_10 e
example : tests check_3a216cf20964_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十一条（节选）　需要临时使用城市供水的用户，应当与城市供水企业签订临时供用水合同，并按照约定使用。
同案两步履行核对
-/
def check_5134dad0058b_31 : Rule :=
  ⟨"需要临时使用城市供水的用户，应当", "与城市供水企业签订临时供用水合同", "并", "按照约定使用", .must⟩
theorem rule_5134dad0058b_31 (e : Evidence) :
    review check_5134dad0058b_31 e = .met ↔ complete check_5134dad0058b_31 e :=
  met_iff check_5134dad0058b_31 e
example : tests check_5134dad0058b_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第七条（节选）　任何单位和个人都应当尊重城市市容和环境卫生工作人员的劳动，不得妨碍、阻挠其工作。
同案履行及禁止核对
-/
def check_c4f271ab3711_7 : Rule :=
  ⟨"任何单位和个人都应当", "尊重城市市容和环境卫生工作人员的劳动", "不得", "妨碍、阻挠其工作", .mustNot⟩
theorem rule_c4f271ab3711_7 (e : Evidence) :
    review check_c4f271ab3711_7 e = .met ↔ complete check_c4f271ab3711_7 e :=
  met_iff check_c4f271ab3711_7 e
example : tests check_c4f271ab3711_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二十九条（节选）　再生资源回收站（点）、中转站应当与环境卫生设施统一规划布局，不得影响城市市容和环境卫生。
同案履行及禁止核对
-/
def check_c4f271ab3711_29 : Rule :=
  ⟨"再生资源回收站（点）、中转站应当", "与环境卫生设施统一规划布局", "不得", "影响城市市容和环境卫生", .mustNot⟩
theorem rule_c4f271ab3711_29 (e : Evidence) :
    review check_c4f271ab3711_29 e = .met ↔ complete check_c4f271ab3711_29 e :=
  met_iff check_c4f271ab3711_29 e
example : tests check_c4f271ab3711_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十二条（节选）　有关单位或个人对城市节约用水监督检查工作人员依法进行的监督检查工作应当给予配合，不得拒绝或者阻碍城市节约用水监督检查人员依法执行职务。
同案履行及禁止核对
-/
def check_f0669015943f_32 : Rule :=
  ⟨"有关单位或个人对城市节约用水监督检查工作人员依法进行的监督检查工作应当", "给予配合", "不得", "拒绝或者阻碍城市节约用水监督检查人员依法执行职务", .mustNot⟩
theorem rule_f0669015943f_32 (e : Evidence) :
    review check_f0669015943f_32 e = .met ↔ complete check_f0669015943f_32 e :=
  met_iff check_f0669015943f_32 e
example : tests check_f0669015943f_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十二条（节选）　从事工程建设、餐饮、机动车清洗和修理、加油、畜禽养殖、垃圾收集处理、洗涤、农贸、美容美发等活动的排水户，应当依法建设相应的沉淀、油水分离、隔油、毛发收集等污水预处理设施或者具备相应功能且符合相关技术标准的其他设施，并保障设施正常运行。
同案两步履行核对
-/
def check_81893798a640_12 : Rule :=
  ⟨"从事工程建设、餐饮、机动车清洗和修理、加油、畜禽养殖、垃圾收集处理、洗涤、农贸、美容美发等活动的排水户，应当", "依法建设相应的沉淀、油水分离、隔油、毛发收集等污水预处理设施或者具备相应功能且符合相关技术标准的其他设施", "并", "保障设施正常运行", .must⟩
theorem rule_81893798a640_12 (e : Evidence) :
    review check_81893798a640_12 e = .met ↔ complete check_81893798a640_12 e :=
  met_iff check_81893798a640_12 e
example : tests check_81893798a640_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十九条（节选）　旅行社组织旅游活动，应当租用具有营业执照和客运经营许可证，并符合保障旅游者人身和财物安全要求的客运工具。
同案两步履行核对
-/
def check_6749ea80942f_19 : Rule :=
  ⟨"旅行社组织旅游活动，应当", "租用具有营业执照和客运经营许可证", "并", "符合保障旅游者人身和财物安全要求的客运工具", .must⟩
theorem rule_6749ea80942f_19 (e : Evidence) :
    review check_6749ea80942f_19 e = .met ↔ complete check_6749ea80942f_19 e :=
  met_iff check_6749ea80942f_19 e
example : tests check_6749ea80942f_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第二十三条（节选）　导游和领队为旅游者提供服务应当接受旅行社委派，不得私自承揽导游和领队业务。
同案履行及禁止核对
-/
def check_6749ea80942f_23 : Rule :=
  ⟨"导游和领队为旅游者提供服务应当", "接受旅行社委派", "不得", "私自承揽导游和领队业务", .mustNot⟩
theorem rule_6749ea80942f_23 (e : Evidence) :
    review check_6749ea80942f_23 e = .met ↔ complete check_6749ea80942f_23 e :=
  met_iff check_6749ea80942f_23 e
example : tests check_6749ea80942f_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第二条（节选）　村民讨论决定的重大事项，应当符合法律、法规和国家的政策，不得损害国家利益和侵犯村民人身权利、民主权利和合法财产权利。
同案履行及禁止核对
-/
def check_4fa1d4f2493f_2 : Rule :=
  ⟨"村民讨论决定的重大事项，应当", "符合法律、法规和国家的政策", "不得", "损害国家利益和侵犯村民人身权利、民主权利和合法财产权利", .mustNot⟩
theorem rule_4fa1d4f2493f_2 (e : Evidence) :
    review check_4fa1d4f2493f_2 e = .met ↔ complete check_4fa1d4f2493f_2 e :=
  met_iff check_4fa1d4f2493f_2 e
example : tests check_4fa1d4f2493f_2 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十七条（节选）　基本建设和生产过程中产生的水、土、石、废渣和尾矿、尾渣，应当堆放在水土保持方案确定的或者经依法批准的专门存放地，并采取拦挡、坡面防护、防洪排导和植树种草等水土保持措施。
同案两步履行核对
-/
def check_361576ddd06d_17 : Rule :=
  ⟨"基本建设和生产过程中产生的水、土、石、废渣和尾矿、尾渣，应当", "堆放在水土保持方案确定的或者经依法批准的专门存放地", "并", "采取拦挡、坡面防护、防洪排导和植树种草等水土保持措施", .must⟩
theorem rule_361576ddd06d_17 (e : Evidence) :
    review check_361576ddd06d_17 e = .met ↔ complete check_361576ddd06d_17 e :=
  met_iff check_361576ddd06d_17 e
example : tests check_361576ddd06d_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十八条（节选）　对水环境造成污染的企业事业单位和其他生产经营者应当承担事故处置和水生态修复责任，并对受到污染损害的单位或者个人依法予以赔偿。
同案两步履行核对
-/
def check_e3b261dde8e6_18 : Rule :=
  ⟨"对水环境造成污染的企业事业单位和其他生产经营者应当", "承担事故处置和水生态修复责任", "并", "对受到污染损害的单位或者个人依法予以赔偿", .must⟩
theorem rule_e3b261dde8e6_18 (e : Evidence) :
    review check_e3b261dde8e6_18 e = .met ↔ complete check_e3b261dde8e6_18 e :=
  met_iff check_e3b261dde8e6_18 e
example : tests check_e3b261dde8e6_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十九条（节选）　勘探活动结束后应当及时封孔，不得将勘探孔变更为水源井。
同案履行及禁止核对
-/
def check_0d75c8bb2881_19 : Rule :=
  ⟨"勘探活动结束后应当", "及时封孔", "不得", "将勘探孔变更为水源井", .mustNot⟩
theorem rule_0d75c8bb2881_19 (e : Evidence) :
    review check_0d75c8bb2881_19 e = .met ↔ complete check_0d75c8bb2881_19 e :=
  met_iff check_0d75c8bb2881_19 e
example : tests check_0d75c8bb2881_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十二条（节选）　对家庭暴力受害人的投诉、求助或者报警，有关部门和组织应当及时受理，不得拒绝、推诿。
同案履行及禁止核对
-/
def check_2efcf87bd8c9_12 : Rule :=
  ⟨"对家庭暴力受害人的投诉、求助或者报警，有关部门和组织应当", "及时受理", "不得", "拒绝、推诿", .mustNot⟩
theorem rule_2efcf87bd8c9_12 (e : Evidence) :
    review check_2efcf87bd8c9_12 e = .met ↔ complete check_2efcf87bd8c9_12 e :=
  met_iff check_2efcf87bd8c9_12 e
example : tests check_2efcf87bd8c9_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
