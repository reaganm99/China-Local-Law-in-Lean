import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十条（节选）　公民、法人或者其他组织认为其没有侵犯他人专利权的,可以请求市专利管理部门予以确认。
可选申请及提议
-/
def check_46af0c27b3cf_10 : Rule := ⟨"公民、法人或者其他组织认为其没有侵犯他人专利权的,", none, none, .request, "请求", "市专利管理部门予以确认"⟩
theorem rule_46af0c27b3cf_10 (e : Evidence) (c : Claim) :
    review check_46af0c27b3cf_10 e c = .supported ↔ supported check_46af0c27b3cf_10 e c :=
  supported_iff check_46af0c27b3cf_10 e c
example : tests check_46af0c27b3cf_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十四条（节选）　农村集体经济组织可以依法使用国土空间规划确定的建设用地创办中小企业，
可选办理方式
-/
def check_a7b60cb15b17_14 : Rule := ⟨"农村集体经济组织", none, some "依法", .method, "使用", "国土空间规划确定的建设用地创办中小企业"⟩
theorem rule_a7b60cb15b17_14 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_14 e c = .supported ↔ supported check_a7b60cb15b17_14 e c :=
  supported_iff check_a7b60cb15b17_14 e c
example : tests check_a7b60cb15b17_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十四条（节选）　市中小企业发展等部门可以组织举办全行业或者分行业的创新创业大赛，
可选组织及规划
-/
def check_a7b60cb15b17_24 : Rule := ⟨"市中小企业发展等部门", none, none, .organization, "组织", "举办全行业或者分行业的创新创业大赛"⟩
theorem rule_a7b60cb15b17_24 (e : Evidence) (c : Claim) :
    review check_a7b60cb15b17_24 e c = .supported ↔ supported check_a7b60cb15b17_24 e c :=
  supported_iff check_a7b60cb15b17_24 e c
example : tests check_a7b60cb15b17_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第六条（节选）　实行政府指导价、政府定价的商品和服务，根据民生保障、资源节约、环境保护、技术创新、产业结构调整等的需要，可以实行差别价格政策。
可选办理方式
-/
def check_236e3f1c5b66_6 : Rule := ⟨"实行政府指导价、政府定价的商品和服务，根据民生保障、资源节约、环境保护、技术创新、产业结构调整等的需要，", none, none, .method, "实行", "差别价格政策"⟩
theorem rule_236e3f1c5b66_6 (e : Evidence) (c : Claim) :
    review check_236e3f1c5b66_6 e c = .supported ↔ supported check_236e3f1c5b66_6 e c :=
  supported_iff check_236e3f1c5b66_6 e c
example : tests check_236e3f1c5b66_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十四条（节选）　供用热双方发生供热争议的，可以申请供热行政主管部门调解，
可选申请及提议
-/
def check_9ebeece0cf03_54 : Rule := ⟨"供用热双方发生供热争议的，", none, none, .request, "申请", "供热行政主管部门调解"⟩
theorem rule_9ebeece0cf03_54 (e : Evidence) (c : Claim) :
    review check_9ebeece0cf03_54 e c = .supported ↔ supported check_9ebeece0cf03_54 e c :=
  supported_iff check_9ebeece0cf03_54 e c
example : tests check_9ebeece0cf03_54 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十三条（节选）　住宅小区内既有停车场不能满足业主停车需求的，经业主共同决定，可以利用建筑区划内业主共有的道路或者其他场地设置停车泊位；
可选办理方式
-/
def check_709e18a77cb9_23 : Rule := ⟨"住宅小区内既有停车场不能满足业主停车需求的，经业主共同决定，", some "经业主共同决定", none, .method, "利用", "建筑区划内业主共有的道路或者其他场地设置停车泊位"⟩
theorem rule_709e18a77cb9_23 (e : Evidence) (c : Claim) :
    review check_709e18a77cb9_23 e c = .supported ↔ supported check_709e18a77cb9_23 e c :=
  supported_iff check_709e18a77cb9_23 e c
example : tests check_709e18a77cb9_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第四十条（节选）　老旧住宅小区在居民委员会、村民委员会的指导下，可以成立停车自治组织，
可选组织及规划
-/
def check_709e18a77cb9_40 : Rule := ⟨"老旧住宅小区在居民委员会、村民委员会的指导下，", none, none, .organization, "成立", "停车自治组织"⟩
theorem rule_709e18a77cb9_40 (e : Evidence) (c : Claim) :
    review check_709e18a77cb9_40 e c = .supported ↔ supported check_709e18a77cb9_40 e c :=
  supported_iff check_709e18a77cb9_40 e c
example : tests check_709e18a77cb9_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十九条（节选）　有条件的可以举办职工运动会，
可选组织及规划
-/
def check_ee8c890a4a03_29 : Rule := ⟨"有条件的", none, none, .organization, "举办", "职工运动会"⟩
theorem rule_ee8c890a4a03_29 (e : Evidence) (c : Claim) :
    review check_ee8c890a4a03_29 e c = .supported ↔ supported check_ee8c890a4a03_29 e c :=
  supported_iff check_ee8c890a4a03_29 e c
example : tests check_ee8c890a4a03_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十一条（节选）　以划拨方式用地的其他社区养老服务设施，区（市）人民政府可以委托建设单位代为配建或者建成后回购，
可选委托、授权及邀请
-/
def check_ad080f2d3d6f_11 : Rule := ⟨"以划拨方式用地的其他社区养老服务设施，区（市）人民政府", none, none, .entrust, "委托", "建设单位代为配建或者建成后回购"⟩
theorem rule_ad080f2d3d6f_11 (e : Evidence) (c : Claim) :
    review check_ad080f2d3d6f_11 e c = .supported ↔ supported check_ad080f2d3d6f_11 e c :=
  supported_iff check_ad080f2d3d6f_11 e c
example : tests check_ad080f2d3d6f_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_031b63057dbd_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_031b63057dbd_13 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_13 e c = .supported ↔ supported check_031b63057dbd_13 e c :=
  supported_iff check_031b63057dbd_13 e c
example : tests check_031b63057dbd_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_031b63057dbd_16 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_031b63057dbd_16 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_16 e c = .supported ↔ supported check_031b63057dbd_16 e c :=
  supported_iff check_031b63057dbd_16 e c
example : tests check_031b63057dbd_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十七条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_031b63057dbd_27 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_031b63057dbd_27 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_27 e c = .supported ↔ supported check_031b63057dbd_27 e c :=
  supported_iff check_031b63057dbd_27 e c
example : tests check_031b63057dbd_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十一条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会法制工作机构可以采取座谈会、论证会、听证会等多种形式听取意见；
可选办理方式
-/
def check_031b63057dbd_31 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会法制工作机构", none, none, .method, "采取", "座谈会、论证会、听证会等多种形式听取意见"⟩
theorem rule_031b63057dbd_31 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_31 e c = .supported ↔ supported check_031b63057dbd_31 e c :=
  supported_iff check_031b63057dbd_31 e c
example : tests check_031b63057dbd_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十七条（节选）　区（市）人力资源和社会保障行政部门认为情况复杂或者影响重大的案件，可以提请市人力资源和社会保障行政部门查处。
可选议事与提交程序
-/
def check_fd76a97fb452_17 : Rule := ⟨"区（市）人力资源和社会保障行政部门认为情况复杂或者影响重大的案件，", none, none, .convene, "提请", "市人力资源和社会保障行政部门查处"⟩
theorem rule_fd76a97fb452_17 (e : Evidence) (c : Claim) :
    review check_fd76a97fb452_17 e c = .supported ↔ supported check_fd76a97fb452_17 e c :=
  supported_iff check_fd76a97fb452_17 e c
example : tests check_fd76a97fb452_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十四条（节选）　对整车合法装载鲜活农产品的车辆，经营者可以按照规定办理手续，
可选组织及规划
-/
def check_6334d38d8d0a_24 : Rule := ⟨"对整车合法装载鲜活农产品的车辆，经营者", none, some "按照规定", .organization, "办理", "手续"⟩
theorem rule_6334d38d8d0a_24 (e : Evidence) (c : Claim) :
    review check_6334d38d8d0a_24 e c = .supported ↔ supported check_6334d38d8d0a_24 e c :=
  supported_iff check_6334d38d8d0a_24 e c
example : tests check_6334d38d8d0a_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四十七条（节选）　排水主管部门可以组织相关部门和单位对工业废水排放情况开展评估，
可选组织及规划
-/
def check_4b3429cc2146_47 : Rule := ⟨"排水主管部门", none, none, .organization, "组织", "相关部门和单位对工业废水排放情况开展评估"⟩
theorem rule_4b3429cc2146_47 (e : Evidence) (c : Claim) :
    review check_4b3429cc2146_47 e c = .supported ↔ supported check_4b3429cc2146_47 e c :=
  supported_iff check_4b3429cc2146_47 e c
example : tests check_4b3429cc2146_47 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十条（节选）　以妇女结婚、离婚、丧偶等为由，侵害妇女在农村集体经济组织中权益的，受害妇女可以要求镇人民政府或者街道办事处依法调解；
可选申请及提议
-/
def check_aecad8dee743_40 : Rule := ⟨"以妇女结婚、离婚、丧偶等为由，侵害妇女在农村集体经济组织中权益的，受害妇女", none, none, .request, "要求", "镇人民政府或者街道办事处依法调解"⟩
theorem rule_aecad8dee743_40 (e : Evidence) (c : Claim) :
    review check_aecad8dee743_40 e c = .supported ↔ supported check_aecad8dee743_40 e c :=
  supported_iff check_aecad8dee743_40 e c
example : tests check_aecad8dee743_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第二条（节选）　既往无献血反应且符合健康检查要求的多次献血者，本人要求继续献血的，年龄可以延长至六十周岁。
可选决策程序
-/
def check_64e46ae96f62_2 : Rule := ⟨"既往无献血反应且符合健康检查要求的多次献血者，本人要求继续献血的，年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_64e46ae96f62_2 (e : Evidence) (c : Claim) :
    review check_64e46ae96f62_2 e c = .supported ↔ supported check_64e46ae96f62_2 e c :=
  supported_iff check_64e46ae96f62_2 e c
example : tests check_64e46ae96f62_2 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十条（节选）　人民代表大会常务委员会对本级预算执行中认为有必要进行专项审计的问题，可以要求本级人民政府开展专项审计并报告审计结果。
可选申请及提议
-/
def check_f4da8b1917eb_10 : Rule := ⟨"人民代表大会常务委员会对本级预算执行中认为有必要进行专项审计的问题，", none, none, .request, "要求", "本级人民政府开展专项审计并报告审计结果"⟩
theorem rule_f4da8b1917eb_10 (e : Evidence) (c : Claim) :
    review check_f4da8b1917eb_10 e c = .supported ↔ supported check_f4da8b1917eb_10 e c :=
  supported_iff check_f4da8b1917eb_10 e c
example : tests check_f4da8b1917eb_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十五条（节选）　房屋安全鉴定费用可以按照规定使用房屋专项维修资金。
可选办理方式
-/
def check_967f3f687f43_25 : Rule := ⟨"房屋安全鉴定费用", none, some "按照规定", .method, "使用", "房屋专项维修资金"⟩
theorem rule_967f3f687f43_25 (e : Evidence) (c : Claim) :
    review check_967f3f687f43_25 e c = .supported ↔ supported check_967f3f687f43_25 e c :=
  supported_iff check_967f3f687f43_25 e c
example : tests check_967f3f687f43_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十五条（节选）　单位和个人持介绍信或身份证、工作证等合法证明,可以利用已开放的档案。
可选办理方式
-/
def check_51c366a4ef51_35 : Rule := ⟨"单位和个人持介绍信或身份证、工作证等合法证明,", none, none, .method, "利用", "已开放的档案"⟩
theorem rule_51c366a4ef51_35 (e : Evidence) (c : Claim) :
    review check_51c366a4ef51_35 e c = .supported ↔ supported check_51c366a4ef51_35 e c :=
  supported_iff check_51c366a4ef51_35 e c
example : tests check_51c366a4ef51_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十七条（节选）　市、区（市）红十字会可以依法设立专项公益基金。
可选组织及规划
-/
def check_f178e0000861_27 : Rule := ⟨"市、区（市）红十字会", none, some "依法", .organization, "设立", "专项公益基金"⟩
theorem rule_f178e0000861_27 (e : Evidence) (c : Claim) :
    review check_f178e0000861_27 e c = .supported ↔ supported check_f178e0000861_27 e c :=
  supported_iff check_f178e0000861_27 e c
example : tests check_f178e0000861_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第十六条（节选）　市人民政府可以根据本条例的规定，制定具体的表彰和奖励办法。
可选组织及规划
-/
def check_e96743a807c9_16 : Rule := ⟨"市人民政府", none, some "根据本条例的规定", .organization, "制定", "具体的表彰和奖励办法"⟩
theorem rule_e96743a807c9_16 (e : Evidence) (c : Claim) :
    review check_e96743a807c9_16 e c = .supported ↔ supported check_e96743a807c9_16 e c :=
  supported_iff check_e96743a807c9_16 e c
example : tests check_e96743a807c9_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十八条（节选）　市人民代表大会常务委员会主任会议认为必要时，可以提请市人民代表大会常务委员会会议对预算调整方案中的调整事项进行单独表决。
可选议事与提交程序
-/
def check_b6efe121ab1a_38 : Rule := ⟨"市人民代表大会常务委员会主任会议认为必要时，", none, none, .convene, "提请", "市人民代表大会常务委员会会议对预算调整方案中的调整事项进行单独表决"⟩
theorem rule_b6efe121ab1a_38 (e : Evidence) (c : Claim) :
    review check_b6efe121ab1a_38 e c = .supported ↔ supported check_b6efe121ab1a_38 e c :=
  supported_iff check_b6efe121ab1a_38 e c
example : tests check_b6efe121ab1a_38 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
