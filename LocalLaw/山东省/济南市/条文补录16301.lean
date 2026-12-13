import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十四条（节选）　对市热线工作机构转交办理的热线事项，承办单位应当依照其职责和热线工作要求,按照下列规定办理，并将办理情况在五个工作日内回复来电人（要求不回复的除外）、反馈市热线工作机构：（一）能够在五个工作日内办理完毕的，应当及时办理；（二）因法律、法规、规章对办理时限规定超过五个工作日的，应当向来电人告知办理进度、法定期限；
按引导语核对前两项的归属
-/
def check_55188a4fd589_24 : Rule :=
  ⟨"对市热线工作机构转交办理的热线事项，承办单位应当依照其职责和热线工作要求,按照下列规定办理，并将办理情况在五个工作日内回复来电人（要求不回复的除外）、反馈市热线工作机构", .member, "能够在五个工作日内办理完毕的，应当及时办理", "因法律、法规、规章对办理时限规定超过五个工作日的，应当向来电人告知办理进度、法定期限"⟩
theorem rule_55188a4fd589_24 (e : Evidence) (i : Position) :
    review check_55188a4fd589_24 e i = .listed ↔
    e.applies check_55188a4fd589_24 i (words check_55188a4fd589_24 i) = .yes ∧
    e.fact check_55188a4fd589_24 i (words check_55188a4fd589_24 i) = .yes :=
  positive_iff check_55188a4fd589_24 e i
example : tests check_55188a4fd589_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十六条（节选）　市、区县人民政府及其有关部门不履行优化营商环境工作职责，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任：（一）违反规定干预市场主体经营自主权的；（二）在市场准入等领域设置不合理的限制或者排斥条件的；
按引导语核对前两项的归属
-/
def check_3f81740941e3_66 : Rule :=
  ⟨"市、区县人民政府及其有关部门不履行优化营商环境工作职责，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任", .member, "违反规定干预市场主体经营自主权的", "在市场准入等领域设置不合理的限制或者排斥条件的"⟩
theorem rule_3f81740941e3_66 (e : Evidence) (i : Position) :
    review check_3f81740941e3_66 e i = .listed ↔
    e.applies check_3f81740941e3_66 i (words check_3f81740941e3_66 i) = .yes ∧
    e.fact check_3f81740941e3_66 i (words check_3f81740941e3_66 i) = .yes :=
  positive_iff check_3f81740941e3_66 e i
example : tests check_3f81740941e3_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十五条（节选）　在历史文化名城、名镇、名村和历史文化街区保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的林地绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_bf198918c95b_25 : Rule :=
  ⟨"在历史文化名城、名镇、名村和历史文化街区保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的林地绿地、河湖水系、道路等"⟩
theorem rule_bf198918c95b_25 (e : Evidence) (i : Position) :
    review check_bf198918c95b_25 e i = .prohibited ↔
    e.applies check_bf198918c95b_25 i (words check_bf198918c95b_25 i) = .yes ∧
    e.fact check_bf198918c95b_25 i (words check_bf198918c95b_25 i) = .yes :=
  positive_iff check_bf198918c95b_25 e i
example : tests check_bf198918c95b_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十六条（节选）　在历史文化名城、名镇、名村和历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物和历史建筑；制订保护方案，依照有关法律、法规的规定办理相关手续：（一）改变林地绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；
按引导语核对前两项的归属
-/
def check_bf198918c95b_26 : Rule :=
  ⟨"在历史文化名城、名镇、名村和历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物和历史建筑；制订保护方案，依照有关法律、法规的规定办理相关手续", .member, "改变林地绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动"⟩
theorem rule_bf198918c95b_26 (e : Evidence) (i : Position) :
    review check_bf198918c95b_26 e i = .listed ↔
    e.applies check_bf198918c95b_26 i (words check_bf198918c95b_26 i) = .yes ∧
    e.fact check_bf198918c95b_26 i (words check_bf198918c95b_26 i) = .yes :=
  positive_iff check_bf198918c95b_26 e i
example : tests check_bf198918c95b_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第五十二条（节选）　本条例下列用语的含义是：（一）直接补给区是指岩溶地下水能够直接接受大气降水及地表水渗漏补给，且岩溶地下水与泉水为同一含水岩组，有直接水力联系，对出露区地下水汇集产生的直接水源补给的地区。（二）间接补给区是指泉域上游靠大气降水补给形成的地表水、地下水，均以地表径流、地下径流形式汇入直接补给区的地区。
按引导语核对前两项的归属
-/
def check_c423a8a4710f_52 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "直接补给区是指岩溶地下水能够直接接受大气降水及地表水渗漏补给，且岩溶地下水与泉水为同一含水岩组，有直接水力联系，对出露区地下水汇集产生的直接水源补给的地区", "间接补给区是指泉域上游靠大气降水补给形成的地表水、地下水，均以地表径流、地下径流形式汇入直接补给区的地区"⟩
theorem rule_c423a8a4710f_52 (e : Evidence) (i : Position) :
    review check_c423a8a4710f_52 e i = .listed ↔
    e.applies check_c423a8a4710f_52 i (words check_c423a8a4710f_52 i) = .yes ∧
    e.fact check_c423a8a4710f_52 i (words check_c423a8a4710f_52 i) = .yes :=
  positive_iff check_c423a8a4710f_52 e i
example : tests check_c423a8a4710f_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第九十条（节选）　未取得建设工程规划许可证建设或者未按照建设工程规划许可证的规定进行建设的，由城市管理行政执法部门按照下列规定处理：（一）尚可采取改正措施消除对规划实施的影响的，由城市管理行政执法部门责令停止建设，限期改正，并处建设工程造价百分之五以上百分之十以下的罚款；对需要补办建设工程规划许可证的，责令建设单位或者个人改正合格后限期补办；（二）无法采取改正措施消除对规划实施的影响的，由城市管理行政执法部门责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十的罚款；没收实物的，由市、县人民政府依法处置。
按引导语核对前两项的归属
-/
def check_e171b07aa5df_90 : Rule :=
  ⟨"未取得建设工程规划许可证建设或者未按照建设工程规划许可证的规定进行建设的，由城市管理行政执法部门按照下列规定处理", .member, "尚可采取改正措施消除对规划实施的影响的，由城市管理行政执法部门责令停止建设，限期改正，并处建设工程造价百分之五以上百分之十以下的罚款；对需要补办建设工程规划许可证的，责令建设单位或者个人改正合格后限期补办", "无法采取改正措施消除对规划实施的影响的，由城市管理行政执法部门责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十的罚款；没收实物的，由市、县人民政府依法处置"⟩
theorem rule_e171b07aa5df_90 (e : Evidence) (i : Position) :
    review check_e171b07aa5df_90 e i = .listed ↔
    e.applies check_e171b07aa5df_90 i (words check_e171b07aa5df_90 i) = .yes ∧
    e.fact check_e171b07aa5df_90 i (words check_e171b07aa5df_90 i) = .yes :=
  positive_iff check_e171b07aa5df_90 e i
example : tests check_e171b07aa5df_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十八条（节选）　城市轨道交通经营单位应当履行以下职责，为乘客提供运营服务：（一）合理编制运行计划，保障客流运送畅通和安全；（二）遇节假日、大型活动适当增加运力；
按引导语核对前两项义务
-/
def check_43b306a64e48_38 : Rule :=
  ⟨"城市轨道交通经营单位应当履行以下职责，为乘客提供运营服务", .must, "合理编制运行计划，保障客流运送畅通和安全", "遇节假日、大型活动适当增加运力"⟩
theorem rule_43b306a64e48_38 (e : Evidence) (i : Position) :
    review check_43b306a64e48_38 e i = .fulfilled ↔
    e.applies check_43b306a64e48_38 i (words check_43b306a64e48_38 i) = .yes ∧
    e.fact check_43b306a64e48_38 i (words check_43b306a64e48_38 i) = .yes :=
  positive_iff check_43b306a64e48_38 e i
example : tests check_43b306a64e48_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十条（节选）　城市热网及其附属设施外缘安全距离范围内，禁止下列行为:（一）修建建（构）筑物；（二）挖坑、掘土、打桩、埋设线杆；
按引导语核对前两项禁止事项
-/
def check_85792f03d51e_40 : Rule :=
  ⟨"城市热网及其附属设施外缘安全距离范围内，禁止下列行为", .ban, "修建建（构）筑物", "挖坑、掘土、打桩、埋设线杆"⟩
theorem rule_85792f03d51e_40 (e : Evidence) (i : Position) :
    review check_85792f03d51e_40 e i = .prohibited ↔
    e.applies check_85792f03d51e_40 i (words check_85792f03d51e_40 i) = .yes ∧
    e.fact check_85792f03d51e_40 i (words check_85792f03d51e_40 i) = .yes :=
  positive_iff check_85792f03d51e_40 e i
example : tests check_85792f03d51e_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二十条（节选）　除依法获得互联网宗教信息服务行政许可的宗教团体、宗教院校和寺观教堂可以依法定情形开展相关活动外，任何组织或者个人不得在互联网上开展下列涉及宗教的活动：（一）利用互联网平台、自媒体、新技术应用等途径进行网络传教；（二）成立宗教组织、设立宗教院校和宗教活动场所、发展教徒；
按引导语核对前两项的归属
-/
def check_4ffb1ac4cf33_20 : Rule :=
  ⟨"除依法获得互联网宗教信息服务行政许可的宗教团体、宗教院校和寺观教堂可以依法定情形开展相关活动外，任何组织或者个人不得在互联网上开展下列涉及宗教的活动", .member, "利用互联网平台、自媒体、新技术应用等途径进行网络传教", "成立宗教组织、设立宗教院校和宗教活动场所、发展教徒"⟩
theorem rule_4ffb1ac4cf33_20 (e : Evidence) (i : Position) :
    review check_4ffb1ac4cf33_20 e i = .listed ↔
    e.applies check_4ffb1ac4cf33_20 i (words check_4ffb1ac4cf33_20 i) = .yes ∧
    e.fact check_4ffb1ac4cf33_20 i (words check_4ffb1ac4cf33_20 i) = .yes :=
  positive_iff check_4ffb1ac4cf33_20 e i
example : tests check_4ffb1ac4cf33_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十一条（节选）　用人单位有下列侵犯职工合法权益情形之一的，工会应当代表职工与用人单位交涉，要求用人单位采取措施予以改正；用人单位应当立即研究处理，并向工会作出答复；用人单位拒不改正的，工会可以请求当地人民政府依法作出处理：（一）拖欠、克扣职工工资的；（二）不缴、少缴、欠缴职工社会保险金的；
按引导语核对前两项的归属
-/
def check_8565113714bb_21 : Rule :=
  ⟨"用人单位有下列侵犯职工合法权益情形之一的，工会应当代表职工与用人单位交涉，要求用人单位采取措施予以改正；用人单位应当立即研究处理，并向工会作出答复；用人单位拒不改正的，工会可以请求当地人民政府依法作出处理", .member, "拖欠、克扣职工工资的", "不缴、少缴、欠缴职工社会保险金的"⟩
theorem rule_8565113714bb_21 (e : Evidence) (i : Position) :
    review check_8565113714bb_21 e i = .listed ↔
    e.applies check_8565113714bb_21 i (words check_8565113714bb_21 i) = .yes ∧
    e.fact check_8565113714bb_21 i (words check_8565113714bb_21 i) = .yes :=
  positive_iff check_8565113714bb_21 e i
example : tests check_8565113714bb_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十五条（节选）　在下列区域和载体上，禁止设置户外广告：（一）国家机关、教育科研、医疗卫生、居住等特定功能区范围内；（二）文物保护单位及其保护范围、建设控制地带和历史建筑；
按引导语核对前两项禁止事项
-/
def check_3dd15d4afca7_15 : Rule :=
  ⟨"在下列区域和载体上，禁止设置户外广告", .ban, "国家机关、教育科研、医疗卫生、居住等特定功能区范围内", "文物保护单位及其保护范围、建设控制地带和历史建筑"⟩
theorem rule_3dd15d4afca7_15 (e : Evidence) (i : Position) :
    review check_3dd15d4afca7_15 e i = .prohibited ↔
    e.applies check_3dd15d4afca7_15 i (words check_3dd15d4afca7_15 i) = .yes ∧
    e.fact check_3dd15d4afca7_15 i (words check_3dd15d4afca7_15 i) = .yes :=
  positive_iff check_3dd15d4afca7_15 e i
example : tests check_3dd15d4afca7_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第八条（节选）　倡导下列文明行为：（一）爱国奉献，遵章守纪，勤勉敬业，诚信友善；（二）尊重公序良俗，遵守市民文明公约、村规民约、行业规范、业主公约、学生守则等行为准则；
按引导语核对前两项的归属
-/
def check_4a785150e67e_8 : Rule :=
  ⟨"倡导下列文明行为", .member, "爱国奉献，遵章守纪，勤勉敬业，诚信友善", "尊重公序良俗，遵守市民文明公约、村规民约、行业规范、业主公约、学生守则等行为准则"⟩
theorem rule_4a785150e67e_8 (e : Evidence) (i : Position) :
    review check_4a785150e67e_8 e i = .listed ↔
    e.applies check_4a785150e67e_8 i (words check_4a785150e67e_8 i) = .yes ∧
    e.fact check_4a785150e67e_8 i (words check_4a785150e67e_8 i) = .yes :=
  positive_iff check_4a785150e67e_8 e i
example : tests check_4a785150e67e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十一条（节选）　下列森林、林木、林地使用权可以依法转让，也可以依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件，但不得将林地改为非林地:（一）用材林、经济林、薪炭林；（二）用材林、经济林、薪炭林的林地使用权；
按引导语核对前两项的归属
-/
def check_600cb1eb0c98_11 : Rule :=
  ⟨"下列森林、林木、林地使用权可以依法转让，也可以依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件，但不得将林地改为非林地", .member, "用材林、经济林、薪炭林", "用材林、经济林、薪炭林的林地使用权"⟩
theorem rule_600cb1eb0c98_11 (e : Evidence) (i : Position) :
    review check_600cb1eb0c98_11 e i = .listed ↔
    e.applies check_600cb1eb0c98_11 i (words check_600cb1eb0c98_11 i) = .yes ∧
    e.fact check_600cb1eb0c98_11 i (words check_600cb1eb0c98_11 i) = .yes :=
  positive_iff check_600cb1eb0c98_11 e i
example : tests check_600cb1eb0c98_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第八条（节选）　水土保持专项资金的来源:（一）农田水利经费的百分之十至百分之十五；（二）水资源费的百分之五；
按引导语核对前两项的归属
-/
def check_6dd2040e348e_8 : Rule :=
  ⟨"水土保持专项资金的来源", .member, "农田水利经费的百分之十至百分之十五", "水资源费的百分之五"⟩
theorem rule_6dd2040e348e_8 (e : Evidence) (i : Position) :
    review check_6dd2040e348e_8 e i = .listed ↔
    e.applies check_6dd2040e348e_8 i (words check_6dd2040e348e_8 i) = .yes ∧
    e.fact check_6dd2040e348e_8 i (words check_6dd2040e348e_8 i) = .yes :=
  positive_iff check_6dd2040e348e_8 e i
example : tests check_6dd2040e348e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十二条（节选）　任何单位和个人不得在架空电力线路保护区内实施下列行为：（一）新建、改建、扩建可能危及电力设施安全的建（构）筑物；（二）种植可能危及电力设施安全的植物；
按引导语核对前两项的归属
-/
def check_65a54c721f6f_42 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区内实施下列行为", .member, "新建、改建、扩建可能危及电力设施安全的建（构）筑物", "种植可能危及电力设施安全的植物"⟩
theorem rule_65a54c721f6f_42 (e : Evidence) (i : Position) :
    review check_65a54c721f6f_42 e i = .listed ↔
    e.applies check_65a54c721f6f_42 i (words check_65a54c721f6f_42 i) = .yes ∧
    e.fact check_65a54c721f6f_42 i (words check_65a54c721f6f_42 i) = .yes :=
  positive_iff check_65a54c721f6f_42 e i
example : tests check_65a54c721f6f_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十四条（节选）　违反本条例规定，有下列情形之一的，由有关行政主管部门对单位主管负责人和直接责任人给予批评教育或者行政处分；违反治安管理法规的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）本单位内部治安秩序混乱的；（二）发生重大刑事案件、重大治安案件，或者重大责任事故，使国家利益和人民生命财产遭受重大损失的；
按引导语核对前两项的归属
-/
def check_fae13ab59e26_34 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由有关行政主管部门对单位主管负责人和直接责任人给予批评教育或者行政处分；违反治安管理法规的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "本单位内部治安秩序混乱的", "发生重大刑事案件、重大治安案件，或者重大责任事故，使国家利益和人民生命财产遭受重大损失的"⟩
theorem rule_fae13ab59e26_34 (e : Evidence) (i : Position) :
    review check_fae13ab59e26_34 e i = .listed ↔
    e.applies check_fae13ab59e26_34 i (words check_fae13ab59e26_34 i) = .yes ∧
    e.fact check_fae13ab59e26_34 i (words check_fae13ab59e26_34 i) = .yes :=
  positive_iff check_fae13ab59e26_34 e i
example : tests check_fae13ab59e26_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第八条（节选）　文件材料归档范围：（一）本村区划、村名、街名、历史沿革、村史等文件材料；（二）本村经济发展和建设规划及实施中形成的文件材料；
按引导语核对前两项的归属
-/
def check_3e43724c290b_8 : Rule :=
  ⟨"文件材料归档范围", .member, "本村区划、村名、街名、历史沿革、村史等文件材料", "本村经济发展和建设规划及实施中形成的文件材料"⟩
theorem rule_3e43724c290b_8 (e : Evidence) (i : Position) :
    review check_3e43724c290b_8 e i = .listed ↔
    e.applies check_3e43724c290b_8 i (words check_3e43724c290b_8 i) = .yes ∧
    e.fact check_3e43724c290b_8 i (words check_3e43724c290b_8 i) = .yes :=
  positive_iff check_3e43724c290b_8 e i
example : tests check_3e43724c290b_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第八条（节选）　钢结构建筑优先应用范围：（一）政府投资、主导的保障性住房、棚户区改造、医院、学校、危旧房改造，大跨度、大空间和单体面积超过5000平方米的公共建筑；（二）社会投资的文化体育、教育医疗、商业仓储等公共建筑，各类工业厂房（特殊功能需求的除外），多层及部分高层住宅建筑；
按引导语核对前两项的归属
-/
def check_f3f9f3acdb3d_8 : Rule :=
  ⟨"钢结构建筑优先应用范围", .member, "政府投资、主导的保障性住房、棚户区改造、医院、学校、危旧房改造，大跨度、大空间和单体面积超过5000平方米的公共建筑", "社会投资的文化体育、教育医疗、商业仓储等公共建筑，各类工业厂房（特殊功能需求的除外），多层及部分高层住宅建筑"⟩
theorem rule_f3f9f3acdb3d_8 (e : Evidence) (i : Position) :
    review check_f3f9f3acdb3d_8 e i = .listed ↔
    e.applies check_f3f9f3acdb3d_8 i (words check_f3f9f3acdb3d_8 i) = .yes ∧
    e.fact check_f3f9f3acdb3d_8 i (words check_f3f9f3acdb3d_8 i) = .yes :=
  positive_iff check_f3f9f3acdb3d_8 e i
example : tests check_f3f9f3acdb3d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十七条（节选）　下列单位必须制定地震应急预案：（一）供水、供电、供热、燃气、通信、公路、铁路等基础设施的经营管理单位；（二）学校、幼儿园、医院、商场、大型文体活动场馆、车站、机场等人员密集场所的经营管理单位；
按引导语核对前两项的归属
-/
def check_6130f85cc416_37 : Rule :=
  ⟨"下列单位必须制定地震应急预案", .member, "供水、供电、供热、燃气、通信、公路、铁路等基础设施的经营管理单位", "学校、幼儿园、医院、商场、大型文体活动场馆、车站、机场等人员密集场所的经营管理单位"⟩
theorem rule_6130f85cc416_37 (e : Evidence) (i : Position) :
    review check_6130f85cc416_37 e i = .listed ↔
    e.applies check_6130f85cc416_37 i (words check_6130f85cc416_37 i) = .yes ∧
    e.fact check_6130f85cc416_37 i (words check_6130f85cc416_37 i) = .yes :=
  positive_iff check_6130f85cc416_37 e i
example : tests check_6130f85cc416_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
