import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第二十一条（节选）　专利管理部门应当建立对假冒专利行为的举报制度，
首项明确行为的履行义务
-/
def check_c68baed0e66b_21 : Rule :=
  ⟨"本条适用范围与共同条件", "专利管理部门", "", "建立对假冒专利行为的举报制度", .duty⟩
theorem rule_c68baed0e66b_21 (e : Evidence) :
    review check_c68baed0e66b_21 e = outcome check_c68baed0e66b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c68baed0e66b_21.context = .yes ∧ e.party check_c68baed0e66b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c68baed0e66b_21.action = .yes ∧ qualification check_c68baed0e66b_21 e = .yes :=
  review_iff check_c68baed0e66b_21 e
example : tests check_c68baed0e66b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十八条（节选）　一百人以下企业的工资集体协商以其所在行业工资集体协商为主，也可以单独进行企业工资集体协商，
首项明确行为的选择办理
-/
def check_872e9c994410_38 : Rule :=
  ⟨"一百人以下企业的工资集体协商以其所在行业工资集体协商为主，也", "本分句依上下文确定的适用主体", "", "单独进行企业工资集体协商", .choice⟩
theorem rule_872e9c994410_38 (e : Evidence) :
    review check_872e9c994410_38 e = outcome check_872e9c994410_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_872e9c994410_38.context = .yes ∧ e.party check_872e9c994410_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872e9c994410_38.action = .yes ∧ qualification check_872e9c994410_38 e = .yes :=
  review_iff check_872e9c994410_38 e
example : tests check_872e9c994410_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十九条（节选）　人民法院应当依法加大“执行难”解决力度，
首项明确行为的履行义务
-/
def check_40647c718fb4_39 : Rule :=
  ⟨"本条适用范围与共同条件", "人民法院", "依法", "加大“执行难”解决力度", .duty⟩
theorem rule_40647c718fb4_39 (e : Evidence) :
    review check_40647c718fb4_39 e = outcome check_40647c718fb4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_40647c718fb4_39.context = .yes ∧ e.party check_40647c718fb4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40647c718fb4_39.action = .yes ∧ qualification check_40647c718fb4_39 e = .yes :=
  review_iff check_40647c718fb4_39 e
example : tests check_40647c718fb4_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第七条（节选）　有关行业组织应当依法推动行业自律，
首项明确行为的履行义务
-/
def check_e126017d3aba_7 : Rule :=
  ⟨"本条适用范围与共同条件", "有关行业组织", "依法", "推动行业自律", .duty⟩
theorem rule_e126017d3aba_7 (e : Evidence) :
    review check_e126017d3aba_7 e = outcome check_e126017d3aba_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e126017d3aba_7.context = .yes ∧ e.party check_e126017d3aba_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e126017d3aba_7.action = .yes ∧ qualification check_e126017d3aba_7 e = .yes :=
  review_iff check_e126017d3aba_7 e
example : tests check_e126017d3aba_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十三条（节选）　在共用供热设施保护范围内，任何单位和个人不得从事建设建筑物、构筑物或者堆放物料，
首项明确行为的禁止行为
-/
def check_0020b69fd860_33 : Rule :=
  ⟨"在共用供热设施保护范围内", "任何单位和个人", "", "从事建设建筑物、构筑物或者堆放物料", .ban⟩
theorem rule_0020b69fd860_33 (e : Evidence) :
    review check_0020b69fd860_33 e = outcome check_0020b69fd860_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0020b69fd860_33.context = .yes ∧ e.party check_0020b69fd860_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0020b69fd860_33.action = .yes ∧ qualification check_0020b69fd860_33 e = .yes :=
  review_iff check_0020b69fd860_33 e
example : tests check_0020b69fd860_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十三条（节选）　市、县人民政府及其有关部门应当加强和创新社会治理，
首项明确行为的履行义务
-/
def check_5989b6e871b5_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县人民政府及其有关部门", "", "加强和创新社会治理", .duty⟩
theorem rule_5989b6e871b5_23 (e : Evidence) :
    review check_5989b6e871b5_23 e = outcome check_5989b6e871b5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5989b6e871b5_23.context = .yes ∧ e.party check_5989b6e871b5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5989b6e871b5_23.action = .yes ∧ qualification check_5989b6e871b5_23 e = .yes :=
  review_iff check_5989b6e871b5_23 e
example : tests check_5989b6e871b5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第七条（节选）　信息基础设施建设应当加快实施演进升级，
首项明确行为的履行义务
-/
def check_7cf02a14d973_7 : Rule :=
  ⟨"本条适用范围与共同条件", "信息基础设施建设", "", "加快实施演进升级", .duty⟩
theorem rule_7cf02a14d973_7 (e : Evidence) :
    review check_7cf02a14d973_7 e = outcome check_7cf02a14d973_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf02a14d973_7.context = .yes ∧ e.party check_7cf02a14d973_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf02a14d973_7.action = .yes ∧ qualification check_7cf02a14d973_7 e = .yes :=
  review_iff check_7cf02a14d973_7 e
example : tests check_7cf02a14d973_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第八条（节选）　融合基础设施建设应当利用新一代信息技术推动传统产业转型升级，
首项明确行为的履行义务
-/
def check_7cf02a14d973_8 : Rule :=
  ⟨"本条适用范围与共同条件", "融合基础设施建设", "", "利用新一代信息技术推动传统产业转型升级", .duty⟩
theorem rule_7cf02a14d973_8 (e : Evidence) :
    review check_7cf02a14d973_8 e = outcome check_7cf02a14d973_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf02a14d973_8.context = .yes ∧ e.party check_7cf02a14d973_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf02a14d973_8.action = .yes ∧ qualification check_7cf02a14d973_8 e = .yes :=
  review_iff check_7cf02a14d973_8 e
example : tests check_7cf02a14d973_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十八条（节选）　幼儿园应当健全各项安全管理制度，
首项明确行为的履行义务
-/
def check_c9f258317277_28 : Rule :=
  ⟨"幼儿园", "本分句依上下文确定的适用主体", "", "健全各项安全管理制度", .duty⟩
theorem rule_c9f258317277_28 (e : Evidence) :
    review check_c9f258317277_28 e = outcome check_c9f258317277_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9f258317277_28.context = .yes ∧ e.party check_c9f258317277_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9f258317277_28.action = .yes ∧ qualification check_c9f258317277_28 e = .yes :=
  review_iff check_c9f258317277_28 e
example : tests check_c9f258317277_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十六条（节选）　工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，
首项明确行为的行使权利
-/
def check_d70e081f13f4_26 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查", .right⟩
theorem rule_d70e081f13f4_26 (e : Evidence) :
    review check_d70e081f13f4_26 e = outcome check_d70e081f13f4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d70e081f13f4_26.context = .yes ∧ e.party check_d70e081f13f4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d70e081f13f4_26.action = .yes ∧ qualification check_d70e081f13f4_26 e = .yes :=
  review_iff check_d70e081f13f4_26 e
example : tests check_d70e081f13f4_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第三十一条（节选）　公安机关、人民检察院讯问未成年违法、犯罪嫌疑人，询问未成年证人、被害人，应当通知其监护人到场，
首项明确行为的履行义务
-/
def check_af323d6bc0c2_31 : Rule :=
  ⟨"公安机关、人民检察院讯问未成年违法、犯罪嫌疑人，询问未成年证人、被害人，", "本分句依上下文确定的适用主体", "", "通知其监护人到场", .duty⟩
theorem rule_af323d6bc0c2_31 (e : Evidence) :
    review check_af323d6bc0c2_31 e = outcome check_af323d6bc0c2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_af323d6bc0c2_31.context = .yes ∧ e.party check_af323d6bc0c2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af323d6bc0c2_31.action = .yes ∧ qualification check_af323d6bc0c2_31 e = .yes :=
  review_iff check_af323d6bc0c2_31 e
example : tests check_af323d6bc0c2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十四条（节选）　开发区应当发挥规划、环境影响评价在优化空间开发布局、推进区域环境质量改善、推动产业升级转型中的作用，
首项明确行为的履行义务
-/
def check_520b224087ac_14 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "发挥规划、环境影响评价在优化空间开发布局、推进区域环境质量改善、推动产业升级转型中的作用", .duty⟩
theorem rule_520b224087ac_14 (e : Evidence) :
    review check_520b224087ac_14 e = outcome check_520b224087ac_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_520b224087ac_14.context = .yes ∧ e.party check_520b224087ac_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_520b224087ac_14.action = .yes ∧ qualification check_520b224087ac_14 e = .yes :=
  review_iff check_520b224087ac_14 e
example : tests check_520b224087ac_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十八条（节选）　不可移动文物、历史建筑的管理人或者使用人，应当按照消防技术标准建立健全消防安全管理制度，
首项明确行为的履行义务
-/
def check_7de84bb45287_18 : Rule :=
  ⟨"不可移动文物、历史建筑的管理人或者使用人，", "本分句依上下文确定的适用主体", "", "按照消防技术标准建立健全消防安全管理制度", .duty⟩
theorem rule_7de84bb45287_18 (e : Evidence) :
    review check_7de84bb45287_18 e = outcome check_7de84bb45287_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_18.context = .yes ∧ e.party check_7de84bb45287_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_18.action = .yes ∧ qualification check_7de84bb45287_18 e = .yes :=
  review_iff check_7de84bb45287_18 e
example : tests check_7de84bb45287_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十三条（节选）　进出渔港的渔船必须向渔港监督机构办理进出港签证手续，
首项明确行为的履行义务
-/
def check_4b4d8eff6f11_23 : Rule :=
  ⟨"进出渔港的渔船", "本分句依上下文确定的适用主体", "", "向渔港监督机构办理进出港签证手续", .duty⟩
theorem rule_4b4d8eff6f11_23 (e : Evidence) :
    review check_4b4d8eff6f11_23 e = outcome check_4b4d8eff6f11_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_23.context = .yes ∧ e.party check_4b4d8eff6f11_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_23.action = .yes ∧ qualification check_4b4d8eff6f11_23 e = .yes :=
  review_iff check_4b4d8eff6f11_23 e
example : tests check_4b4d8eff6f11_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十五条（节选）　省和辽河口湿地所在地市、县、乡人民政府及相关部门、自然保护地管理机构应当加强辽河口湿地保护，
首项明确行为的履行义务
-/
def check_bf7631348d3d_25 : Rule :=
  ⟨"本条适用范围与共同条件", "省和辽河口湿地所在地市、县、乡人民政府及相关部门、自然保护地管理机构", "", "加强辽河口湿地保护", .duty⟩
theorem rule_bf7631348d3d_25 (e : Evidence) :
    review check_bf7631348d3d_25 e = outcome check_bf7631348d3d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf7631348d3d_25.context = .yes ∧ e.party check_bf7631348d3d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf7631348d3d_25.action = .yes ∧ qualification check_bf7631348d3d_25 e = .yes :=
  review_iff check_bf7631348d3d_25 e
example : tests check_bf7631348d3d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十三条（节选）　在其外围30米内，不得设置生活居住区和修建禽畜饲养场、渗水厕所和渗水坑，
首项明确行为的禁止行为
-/
def check_cbdfd8f27e8b_13 : Rule :=
  ⟨"在其外围30米内，", "本分句依上下文确定的适用主体", "", "设置生活居住区和修建禽畜饲养场、渗水厕所和渗水坑", .ban⟩
theorem rule_cbdfd8f27e8b_13 (e : Evidence) :
    review check_cbdfd8f27e8b_13 e = outcome check_cbdfd8f27e8b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbdfd8f27e8b_13.context = .yes ∧ e.party check_cbdfd8f27e8b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbdfd8f27e8b_13.action = .yes ∧ qualification check_cbdfd8f27e8b_13 e = .yes :=
  review_iff check_cbdfd8f27e8b_13 e
example : tests check_cbdfd8f27e8b_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十九条（节选）　互联网上网服务营业场所经营者和上网用户不得利用互联网上网服务营业场所制作、复制、查阅、发布、传播危害国家安全，
首项明确行为的禁止行为
-/
def check_d7c453eee350_19 : Rule :=
  ⟨"互联网上网服务营业场所经营者和上网用户", "本分句依上下文确定的适用主体", "", "利用互联网上网服务营业场所制作、复制、查阅、发布、传播危害国家安全", .ban⟩
theorem rule_d7c453eee350_19 (e : Evidence) :
    review check_d7c453eee350_19 e = outcome check_d7c453eee350_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7c453eee350_19.context = .yes ∧ e.party check_d7c453eee350_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7c453eee350_19.action = .yes ∧ qualification check_d7c453eee350_19 e = .yes :=
  review_iff check_d7c453eee350_19 e
example : tests check_d7c453eee350_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十二条（节选）　公安机关、林业和草原等部门以及乡镇人民政府、街道办事处应当通过巡查等方式开展禁种铲毒工作，
首项明确行为的履行义务
-/
def check_cb6b65fc9be5_12 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、林业和草原等部门以及乡镇人民政府、街道办事处", "", "通过巡查等方式开展禁种铲毒工作", .duty⟩
theorem rule_cb6b65fc9be5_12 (e : Evidence) :
    review check_cb6b65fc9be5_12 e = outcome check_cb6b65fc9be5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6b65fc9be5_12.context = .yes ∧ e.party check_cb6b65fc9be5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6b65fc9be5_12.action = .yes ∧ qualification check_cb6b65fc9be5_12 e = .yes :=
  review_iff check_cb6b65fc9be5_12 e
example : tests check_cb6b65fc9be5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十八条（节选）　海关、出入境边防检查机关应当依法对进出口岸的人员、物品、货物和运输工具进行检查，
首项明确行为的履行义务
-/
def check_cb6b65fc9be5_18 : Rule :=
  ⟨"本条适用范围与共同条件", "海关、出入境边防检查机关", "依法", "对进出口岸的人员、物品、货物和运输工具进行检查", .duty⟩
theorem rule_cb6b65fc9be5_18 (e : Evidence) :
    review check_cb6b65fc9be5_18 e = outcome check_cb6b65fc9be5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6b65fc9be5_18.context = .yes ∧ e.party check_cb6b65fc9be5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6b65fc9be5_18.action = .yes ∧ qualification check_cb6b65fc9be5_18 e = .yes :=
  review_iff check_cb6b65fc9be5_18 e
example : tests check_cb6b65fc9be5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四十条（节选）　突发事件的威胁和危害得到控制或者消除后，组织处置突发事件的人民政府应当停止执行应急措施，
首项明确行为的履行义务
-/
def check_d8ce8b1f2201_40 : Rule :=
  ⟨"突发事件的威胁和危害得到控制或者消除后", "组织处置突发事件的人民政府", "", "停止执行应急措施", .duty⟩
theorem rule_d8ce8b1f2201_40 (e : Evidence) :
    review check_d8ce8b1f2201_40 e = outcome check_d8ce8b1f2201_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8ce8b1f2201_40.context = .yes ∧ e.party check_d8ce8b1f2201_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8ce8b1f2201_40.action = .yes ∧ qualification check_d8ce8b1f2201_40 e = .yes :=
  review_iff check_d8ce8b1f2201_40 e
example : tests check_d8ce8b1f2201_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十二条（节选）　铁路运输企业应当加强巡查，
首项明确行为的履行义务
-/
def check_6c13638bc8ac_22 : Rule :=
  ⟨"本条适用范围与共同条件", "铁路运输企业", "", "加强巡查", .duty⟩
theorem rule_6c13638bc8ac_22 (e : Evidence) :
    review check_6c13638bc8ac_22 e = outcome check_6c13638bc8ac_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c13638bc8ac_22.context = .yes ∧ e.party check_6c13638bc8ac_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c13638bc8ac_22.action = .yes ∧ qualification check_6c13638bc8ac_22 e = .yes :=
  review_iff check_6c13638bc8ac_22 e
example : tests check_6c13638bc8ac_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第十七条（节选）　学校、托幼机构、养老机构食堂应当建立严格的食品安全岗位责任制度，
首项明确行为的履行义务
-/
def check_7eb974fe22eb_17 : Rule :=
  ⟨"学校、托幼机构、养老机构食堂", "本分句依上下文确定的适用主体", "", "建立严格的食品安全岗位责任制度", .duty⟩
theorem rule_7eb974fe22eb_17 (e : Evidence) :
    review check_7eb974fe22eb_17 e = outcome check_7eb974fe22eb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb974fe22eb_17.context = .yes ∧ e.party check_7eb974fe22eb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb974fe22eb_17.action = .yes ∧ qualification check_7eb974fe22eb_17 e = .yes :=
  review_iff check_7eb974fe22eb_17 e
example : tests check_7eb974fe22eb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
