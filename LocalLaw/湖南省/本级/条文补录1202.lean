import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十二条（节选）　省人民政府社会信用主管部门应当会同相关部门制定守信联合激励政策，
会同办理
-/
def check_891491d45673_22 : Rule := ⟨.joint, "省人民政府社会信用主管部门", "会同相关部门", "制定守信联合激励政策"⟩
theorem rule_891491d45673_22 (e : Evidence) :
    review check_891491d45673_22 e = .complete ↔ fulfilled check_891491d45673_22 e :=
  complete_iff check_891491d45673_22 e
example : tests check_891491d45673_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十八条（节选）　国家机关在实施监管措施或者惩戒措施前，应当书面告知信用主体采取相关措施所依据的法律、法规和国家有关规定，
书面方式
-/
def check_891491d45673_28 : Rule := ⟨.written, "国家机关在实施监管措施或者惩戒措施前，", "书面", "告知信用主体采取相关措施所依据的法律、法规和国家有关规定"⟩
theorem rule_891491d45673_28 (e : Evidence) :
    review check_891491d45673_28 e = .complete ↔ fulfilled check_891491d45673_28 e :=
  complete_iff check_891491d45673_28 e
example : tests check_891491d45673_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十八条（节选）　信用服务机构应当按照法律、法规规定履行网络安全、数据安全、个人信息保护义务，
依指定依据办理
-/
def check_891491d45673_38 : Rule := ⟨.basis, "信用服务机构", "按照法律、法规规定", "履行网络安全、数据安全、个人信息保护义务"⟩
theorem rule_891491d45673_38 (e : Evidence) :
    review check_891491d45673_38 e = .complete ↔ fulfilled check_891491d45673_38 e :=
  complete_iff check_891491d45673_38 e
example : tests check_891491d45673_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十二条（节选）　人民法院对罪犯判处管制、缓刑，单独判处剥夺政治权利以及对服刑人员裁定假释后，应当及时通知其户口所在地的公安部门监管。
及时办理
-/
def check_786122e6c2d3_12 : Rule := ⟨.time, "人民法院对罪犯判处管制、缓刑，单独判处剥夺政治权利以及对服刑人员裁定假释后，", "及时", "通知其户口所在地的公安部门监管"⟩
theorem rule_786122e6c2d3_12 (e : Evidence) :
    review check_786122e6c2d3_12 e = .complete ↔ fulfilled check_786122e6c2d3_12 e :=
  complete_iff check_786122e6c2d3_12 e
example : tests check_786122e6c2d3_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第三十条（节选）　社会治安综合治理主管部门应当及时向有关部门通报社会治安综合治理工作有关情况，
及时办理
-/
def check_786122e6c2d3_30 : Rule := ⟨.time, "社会治安综合治理主管部门", "及时", "向有关部门通报社会治安综合治理工作有关情况"⟩
theorem rule_786122e6c2d3_30 (e : Evidence) :
    review check_786122e6c2d3_30 e = .complete ↔ fulfilled check_786122e6c2d3_30 e :=
  complete_iff check_786122e6c2d3_30 e
example : tests check_786122e6c2d3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十三条（节选）　政府投资或者财政资助的博物馆、图书馆、文化馆、展览馆、纪念馆等公共文化场馆应当定期面向社会举办社会科学讲座、报告会、展览会等,并提前公告举办的时间和地点。
周期办理
-/
def check_2944a0f4e6bb_13 : Rule := ⟨.period, "政府投资或者财政资助的博物馆、图书馆、文化馆、展览馆、纪念馆等公共文化场馆", "定期", "面向社会举办社会科学讲座、报告会、展览会等,并提前公告举办的时间和地点"⟩
theorem rule_2944a0f4e6bb_13 (e : Evidence) :
    review check_2944a0f4e6bb_13 e = .complete ↔ fulfilled check_2944a0f4e6bb_13 e :=
  complete_iff check_2944a0f4e6bb_13 e
example : tests check_2944a0f4e6bb_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十四条（节选）　图书、电子音像出版单位应当每年出版一定数量的社会科学普及作品。
逐年办理
-/
def check_2944a0f4e6bb_14 : Rule := ⟨.period, "图书、电子音像出版单位", "每年", "出版一定数量的社会科学普及作品"⟩
theorem rule_2944a0f4e6bb_14 (e : Evidence) :
    review check_2944a0f4e6bb_14 e = .complete ↔ fulfilled check_2944a0f4e6bb_14 e :=
  complete_iff check_2944a0f4e6bb_14 e
example : tests check_2944a0f4e6bb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十一条（节选）　省人民政府应当定期发布关键核心技术需求清单，
周期办理
-/
def check_93489db5f353_11 : Rule := ⟨.period, "省人民政府", "定期", "发布关键核心技术需求清单"⟩
theorem rule_93489db5f353_11 (e : Evidence) :
    review check_93489db5f353_11 e = .complete ↔ fulfilled check_93489db5f353_11 e :=
  complete_iff check_93489db5f353_11 e
example : tests check_93489db5f353_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第五十三条（节选）　省人民政府应当定期发布首批次科技创新产品方向指南，
周期办理
-/
def check_93489db5f353_53 : Rule := ⟨.period, "省人民政府", "定期", "发布首批次科技创新产品方向指南"⟩
theorem rule_93489db5f353_53 (e : Evidence) :
    review check_93489db5f353_53 e = .complete ↔ fulfilled check_93489db5f353_53 e :=
  complete_iff check_93489db5f353_53 e
example : tests check_93489db5f353_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十一条（节选）　省人民政府卫生健康部门应当会同相关部门制定相关政策，
会同办理
-/
def check_872ae7fb70a9_11 : Rule := ⟨.joint, "省人民政府卫生健康部门", "会同相关部门", "制定相关政策"⟩
theorem rule_872ae7fb70a9_11 (e : Evidence) :
    review check_872ae7fb70a9_11 e = .complete ↔ fulfilled check_872ae7fb70a9_11 e :=
  complete_iff check_872ae7fb70a9_11 e
example : tests check_872ae7fb70a9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十九条（节选）　伦理审查委员会应当按照国家和本省有关规定进行备案或者登记。
依指定依据办理
-/
def check_872ae7fb70a9_29 : Rule := ⟨.basis, "伦理审查委员会", "按照国家和本省有关规定", "进行备案或者登记"⟩
theorem rule_872ae7fb70a9_29 (e : Evidence) :
    review check_872ae7fb70a9_29 e = .complete ↔ fulfilled check_872ae7fb70a9_29 e :=
  complete_iff check_872ae7fb70a9_29 e
example : tests check_872ae7fb70a9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第二十五条（节选）　建设单位在工程竣工验收后应当及时向物业服务人移交绿色建筑相关技术资料。
及时办理
-/
def check_373c4c22b665_25 : Rule := ⟨.time, "建设单位在工程竣工验收后", "及时", "向物业服务人移交绿色建筑相关技术资料"⟩
theorem rule_373c4c22b665_25 (e : Evidence) :
    review check_373c4c22b665_25 e = .complete ↔ fulfilled check_373c4c22b665_25 e :=
  complete_iff check_373c4c22b665_25 e
example : tests check_373c4c22b665_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十一条（节选）　发生网络安全事件或者接到预警信息后，有关单位应当立即启动应急预案，
立即办理
-/
def check_b68416f482f4_21 : Rule := ⟨.time, "发生网络安全事件或者接到预警信息后，有关单位", "立即", "启动应急预案"⟩
theorem rule_b68416f482f4_21 (e : Evidence) :
    review check_b68416f482f4_21 e = .complete ↔ fulfilled check_b68416f482f4_21 e :=
  complete_iff check_b68416f482f4_21 e
example : tests check_b68416f482f4_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十六条（节选）　发生数据安全事件时，应当立即采取处置措施，
立即办理
-/
def check_b68416f482f4_26 : Rule := ⟨.time, "发生数据安全事件时，", "立即", "采取处置措施"⟩
theorem rule_b68416f482f4_26 (e : Evidence) :
    review check_b68416f482f4_26 e = .complete ↔ fulfilled check_b68416f482f4_26 e :=
  complete_iff check_b68416f482f4_26 e
example : tests check_b68416f482f4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第二十一条（节选）　收费单位应当按照有关规定建立健全财务管理制度，
依指定依据办理
-/
def check_0e36a742b807_21 : Rule := ⟨.basis, "收费单位", "按照有关规定", "建立健全财务管理制度"⟩
theorem rule_0e36a742b807_21 (e : Evidence) :
    review check_0e36a742b807_21 e = .complete ↔ fulfilled check_0e36a742b807_21 e :=
  complete_iff check_0e36a742b807_21 e
example : tests check_0e36a742b807_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第四条（节选）　文化、广播电视、新闻出版等行政管理部门和新闻媒体应当及时宣传见义勇为先进事迹。
及时办理
-/
def check_8e02ce192b2c_4 : Rule := ⟨.time, "文化、广播电视、新闻出版等行政管理部门和新闻媒体", "及时", "宣传见义勇为先进事迹"⟩
theorem rule_8e02ce192b2c_4 (e : Evidence) :
    review check_8e02ce192b2c_4 e = .complete ↔ fulfilled check_8e02ce192b2c_4 e :=
  complete_iff check_8e02ce192b2c_4 e
example : tests check_8e02ce192b2c_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十一条（节选）　备案审查工作机构应当及时将审查要求及有关规范性文件送有关专门委员会或者工作机构、办事机构审查。
及时办理
-/
def check_2c926628545b_11 : Rule := ⟨.time, "备案审查工作机构", "及时", "将审查要求及有关规范性文件送有关专门委员会或者工作机构、办事机构审查"⟩
theorem rule_2c926628545b_11 (e : Evidence) :
    review check_2c926628545b_11 e = .complete ↔ fulfilled check_2c926628545b_11 e :=
  complete_iff check_2c926628545b_11 e
example : tests check_2c926628545b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第十二条（节选）　审查要求、审查建议涉及的规范性文件不属于本级人大常委会备案审查范围的，备案审查工作机构应当及时移送有关机关处理，
及时办理
-/
def check_2c926628545b_12 : Rule := ⟨.time, "审查要求、审查建议涉及的规范性文件不属于本级人大常委会备案审查范围的，备案审查工作机构", "及时", "移送有关机关处理"⟩
theorem rule_2c926628545b_12 (e : Evidence) :
    review check_2c926628545b_12 e = .complete ↔ fulfilled check_2c926628545b_12 e :=
  complete_iff check_2c926628545b_12 e
example : tests check_2c926628545b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十五条（节选）　县级以上人大常委会应当每年听取和审议备案审查工作情况报告。
逐年办理
-/
def check_2c926628545b_25 : Rule := ⟨.period, "县级以上人大常委会", "每年", "听取和审议备案审查工作情况报告"⟩
theorem rule_2c926628545b_25 (e : Evidence) :
    review check_2c926628545b_25 e = .complete ↔ fulfilled check_2c926628545b_25 e :=
  complete_iff check_2c926628545b_25 e
example : tests check_2c926628545b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十七条（节选）　县级以上人民政府财政部门对监督检查中发现的重大财政违法行为，应当及时向本级人民政府和上级人民政府财政部门报告，
及时办理
-/
def check_08176057a61a_17 : Rule := ⟨.time, "县级以上人民政府财政部门对监督检查中发现的重大财政违法行为，", "及时", "向本级人民政府和上级人民政府财政部门报告"⟩
theorem rule_08176057a61a_17 (e : Evidence) :
    review check_08176057a61a_17 e = .complete ↔ fulfilled check_08176057a61a_17 e :=
  complete_iff check_08176057a61a_17 e
example : tests check_08176057a61a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第四十六条（节选）　城市、县人民政府自然资源行政主管部门应当会同通信管理机构加强通信基础设施专项规划执行情况的监督管理。
会同办理
-/
def check_7fc5fe70fe96_46 : Rule := ⟨.joint, "城市、县人民政府自然资源行政主管部门", "会同通信管理机构", "加强通信基础设施专项规划执行情况的监督管理"⟩
theorem rule_7fc5fe70fe96_46 (e : Evidence) :
    review check_7fc5fe70fe96_46 e = .complete ↔ fulfilled check_7fc5fe70fe96_46 e :=
  complete_iff check_7fc5fe70fe96_46 e
example : tests check_7fc5fe70fe96_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十六条（节选）　飞行服务站应当按照国家有关规定制定应急预案并组织演练。
依指定依据办理
-/
def check_32d2c9be3bea_26 : Rule := ⟨.basis, "飞行服务站", "按照国家有关规定", "制定应急预案并组织演练"⟩
theorem rule_32d2c9be3bea_26 (e : Evidence) :
    review check_32d2c9be3bea_26 e = .complete ↔ fulfilled check_32d2c9be3bea_26 e :=
  complete_iff check_32d2c9be3bea_26 e
example : tests check_32d2c9be3bea_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第十六条（节选）　网约车平台公司、网约车聚合平台应当按照国家、省有关规定落实核验责任。
依指定依据办理
-/
def check_64b038802951_16 : Rule := ⟨.basis, "网约车平台公司、网约车聚合平台", "按照国家、省有关规定", "落实核验责任"⟩
theorem rule_64b038802951_16 (e : Evidence) :
    review check_64b038802951_16 e = .complete ↔ fulfilled check_64b038802951_16 e :=
  complete_iff check_64b038802951_16 e
example : tests check_64b038802951_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第四条（节选）　铁路运输企业和县级以上人民政府应急管理部门应当向社会公开应急救援电话号码，
社会公开
-/
def check_ae299a7a036a_4 : Rule := ⟨.publicNotice, "铁路运输企业和县级以上人民政府应急管理部门", "向社会", "公开应急救援电话号码"⟩
theorem rule_ae299a7a036a_4 (e : Evidence) :
    review check_ae299a7a036a_4 e = .complete ↔ fulfilled check_ae299a7a036a_4 e :=
  complete_iff check_ae299a7a036a_4 e
example : tests check_ae299a7a036a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二十六条（节选）　省人民代表大会常务委员会和长沙市、株洲市、湘潭市人民代表大会常务委员会应当每年通过听取审议专项工作报告、执法检查、专题询问等方式，
逐年办理
-/
def check_a82c2c0dc2e1_26 : Rule := ⟨.period, "省人民代表大会常务委员会和长沙市、株洲市、湘潭市人民代表大会常务委员会", "每年", "通过听取审议专项工作报告、执法检查、专题询问等方式"⟩
theorem rule_a82c2c0dc2e1_26 (e : Evidence) :
    review check_a82c2c0dc2e1_26 e = .complete ↔ fulfilled check_a82c2c0dc2e1_26 e :=
  complete_iff check_a82c2c0dc2e1_26 e
example : tests check_a82c2c0dc2e1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第七条（节选）　取消、停征、缓征、减征或者免征非税收入，以及调整非税收入的征收对象、范围、标准和期限，应当按照规定的管理权限予以批准，
依指定依据办理
-/
def check_a3755dbfc8d0_7 : Rule := ⟨.basis, "取消、停征、缓征、减征或者免征非税收入，以及调整非税收入的征收对象、范围、标准和期限，", "按照规定的管理权限", "予以批准"⟩
theorem rule_a3755dbfc8d0_7 (e : Evidence) :
    review check_a3755dbfc8d0_7 e = .complete ↔ fulfilled check_a3755dbfc8d0_7 e :=
  complete_iff check_a3755dbfc8d0_7 e
example : tests check_a3755dbfc8d0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二十条（节选）　执收单位应当按照法律、法规或者按照管理权限确定的收入归属和缴库要求将非税收入及时缴入相应级次国库，
依指定依据办理
-/
def check_a3755dbfc8d0_20 : Rule := ⟨.basis, "执收单位", "按照法律、法规或者按照管理权限", "确定的收入归属和缴库要求将非税收入及时缴入相应级次国库"⟩
theorem rule_a3755dbfc8d0_20 (e : Evidence) :
    review check_a3755dbfc8d0_20 e = .complete ↔ fulfilled check_a3755dbfc8d0_20 e :=
  complete_iff check_a3755dbfc8d0_20 e
example : tests check_a3755dbfc8d0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十条（节选）　门票收入和风景名胜资源有偿使用费，实行收支两条线管理，审计部门应当定期进行审计。
周期办理
-/
def check_5c502569772d_40 : Rule := ⟨.period, "门票收入和风景名胜资源有偿使用费，实行收支两条线管理，审计部门", "定期", "进行审计"⟩
theorem rule_5c502569772d_40 (e : Evidence) :
    review check_5c502569772d_40 e = .complete ↔ fulfilled check_5c502569772d_40 e :=
  complete_iff check_5c502569772d_40 e
example : tests check_5c502569772d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十一条（节选）　发现问题应当及时采取措施并向有关主管部门报告。
及时办理
-/
def check_f37370784f9c_31 : Rule := ⟨.time, "发现问题", "及时", "采取措施并向有关主管部门报告"⟩
theorem rule_f37370784f9c_31 (e : Evidence) :
    review check_f37370784f9c_31 e = .complete ↔ fulfilled check_f37370784f9c_31 e :=
  complete_iff check_f37370784f9c_31 e
example : tests check_f37370784f9c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十二条（节选）　县级以上人民政府生态环境主管部门应当会同有关部门加强对饮用水水源保护区及有关流域、区域内污染物排放情况的监督检查，
会同办理
-/
def check_f37370784f9c_32 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同有关部门", "加强对饮用水水源保护区及有关流域、区域内污染物排放情况的监督检查"⟩
theorem rule_f37370784f9c_32 (e : Evidence) :
    review check_f37370784f9c_32 e = .complete ↔ fulfilled check_f37370784f9c_32 e :=
  complete_iff check_f37370784f9c_32 e
example : tests check_f37370784f9c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十九条（节选）　高速公路通信管网、广告资源应当按照国家和省规定实行统筹规划、合理开发利用。
依指定依据办理
-/
def check_d85874de50f2_39 : Rule := ⟨.basis, "高速公路通信管网、广告资源", "按照国家和省规定", "实行统筹规划、合理开发利用"⟩
theorem rule_d85874de50f2_39 (e : Evidence) :
    review check_d85874de50f2_39 e = .complete ↔ fulfilled check_d85874de50f2_39 e :=
  complete_iff check_d85874de50f2_39 e
example : tests check_d85874de50f2_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五十三条（节选）　高速公路发生雨、雪、雾、冰冻等恶劣天气影响道路通行时，高速公路经营者应当及时采取扫雪除冰等有效措施，
及时办理
-/
def check_d85874de50f2_53 : Rule := ⟨.time, "高速公路发生雨、雪、雾、冰冻等恶劣天气影响道路通行时，高速公路经营者", "及时", "采取扫雪除冰等有效措施"⟩
theorem rule_d85874de50f2_53 (e : Evidence) :
    review check_d85874de50f2_53 e = .complete ↔ fulfilled check_d85874de50f2_53 e :=
  complete_iff check_d85874de50f2_53 e
example : tests check_d85874de50f2_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
