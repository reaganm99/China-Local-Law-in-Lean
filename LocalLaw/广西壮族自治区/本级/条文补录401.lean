import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十八条（节选）　自治区人民代表大会常务委员会决定接受其辞职请求的，应当报自治区人民代表大会下次会议备案。
条件义务
-/
def check_b0c84ee8f95e_48 : Clause := .duty "自治区人民代表大会常务委员会决定接受其辞职请求的" "" "报自治区人民代表大会下次会议备案"
theorem rule_b0c84ee8f95e_48 (f : Key → Fact) :
    evaluate check_b0c84ee8f95e_48 f = .opposed ↔ Opposed check_b0c84ee8f95e_48 f :=
  opposed_iff _ _
example : probes check_b0c84ee8f95e_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十四条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_b0c84ee8f95e_54 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_b0c84ee8f95e_54 (f : Key → Fact) :
    evaluate check_b0c84ee8f95e_54 f = .opposed ↔ Opposed check_b0c84ee8f95e_54 f :=
  opposed_iff _ _
example : probes check_b0c84ee8f95e_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_b0c84ee8f95e_60 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_b0c84ee8f95e_60 (f : Key → Fact) :
    evaluate check_b0c84ee8f95e_60 f = .opposed ↔ Opposed check_b0c84ee8f95e_60 f :=
  opposed_iff _ _
example : probes check_b0c84ee8f95e_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十六条（节选）　需作调整的，应当按照原程序办理。
条件义务
-/
def check_f953ef1d4022_16 : Clause := .duty "需作调整的" "" "按照原程序办理"
theorem rule_f953ef1d4022_16 (f : Key → Fact) :
    evaluate check_f953ef1d4022_16 f = .opposed ↔ Opposed check_f953ef1d4022_16 f :=
  opposed_iff _ _
example : probes check_f953ef1d4022_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十七条（节选）　不满足安全过闸要求的，不得过闸。
条件禁止
-/
def check_f953ef1d4022_17 : Clause := .ban "不满足安全过闸要求的" "" "过闸"
theorem rule_f953ef1d4022_17 (f : Key → Fact) :
    evaluate check_f953ef1d4022_17 f = .opposed ↔ Opposed check_f953ef1d4022_17 f :=
  opposed_iff _ _
example : probes check_f953ef1d4022_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十四条（节选）　环境影响评价文件未经批准的，不得开工建设。
条件禁止
-/
def check_3d2ad24e5d8b_14 : Clause := .ban "环境影响评价文件未经批准的" "" "开工建设"
theorem rule_3d2ad24e5d8b_14 (f : Key → Fact) :
    evaluate check_3d2ad24e5d8b_14 f = .opposed ↔ Opposed check_3d2ad24e5d8b_14 f :=
  opposed_iff _ _
example : probes check_3d2ad24e5d8b_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第七十一条（节选）　造成生态环境损害的，自治区、设区的市人民政府或者其指定的部门应当按照有关规定启动生态环境损害赔偿程序。
条件义务
-/
def check_3d2ad24e5d8b_71 : Clause := .duty "造成生态环境损害的" "自治区、设区的市人民政府或者其指定的部门" "按照有关规定启动生态环境损害赔偿程序"
theorem rule_3d2ad24e5d8b_71 (f : Key → Fact) :
    evaluate check_3d2ad24e5d8b_71 f = .opposed ↔ Opposed check_3d2ad24e5d8b_71 f :=
  opposed_iff _ _
example : probes check_3d2ad24e5d8b_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0c4bde179be1_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0c4bde179be1_32 (f : Key → Fact) :
    evaluate check_0c4bde179be1_32 f = .opposed ↔ Opposed check_0c4bde179be1_32 f :=
  opposed_iff _ _
example : probes check_0c4bde179be1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十二条（节选）　地方性法规、自治条例、单行条例部分条文被修改或者废止的，必须公布新的文本。
条件义务
-/
def check_0c4bde179be1_82 : Clause := .duty "地方性法规、自治条例、单行条例部分条文被修改或者废止的" "" "公布新的文本"
theorem rule_0c4bde179be1_82 (f : Key → Fact) :
    evaluate check_0c4bde179be1_82 f = .opposed ↔ Opposed check_0c4bde179be1_82 f :=
  opposed_iff _ _
example : probes check_0c4bde179be1_82 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向地方性法规制定机关说明情况。
条件义务
-/
def check_0c4bde179be1_85 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向地方性法规制定机关说明情况"
theorem rule_0c4bde179be1_85 (f : Key → Fact) :
    evaluate check_0c4bde179be1_85 f = .opposed ↔ Opposed check_0c4bde179be1_85 f :=
  opposed_iff _ _
example : probes check_0c4bde179be1_85 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二十八条（节选）　食品生产企业停产后复产的，应当符合食品生产许可条件。
条件义务
-/
def check_17b6ffb4d880_28 : Clause := .duty "食品生产企业停产后复产的" "" "符合食品生产许可条件"
theorem rule_17b6ffb4d880_28 (f : Key → Fact) :
    evaluate check_17b6ffb4d880_28 f = .opposed ↔ Opposed check_17b6ffb4d880_28 f :=
  opposed_iff _ _
example : probes check_17b6ffb4d880_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第三十条（节选）　利用电视购物销售食品的，应当以便于消费者识别的方式标明生产经营者名称、地址、联系方式、营业执照、食品生产经营许可证件等信息。
条件义务
-/
def check_17b6ffb4d880_30 : Clause := .duty "利用电视购物销售食品的" "" "以便于消费者识别的方式标明生产经营者名称、地址、联系方式、营业执照、食品生产经营许可证件等信息"
theorem rule_17b6ffb4d880_30 (f : Key → Fact) :
    evaluate check_17b6ffb4d880_30 f = .opposed ↔ Opposed check_17b6ffb4d880_30 f :=
  opposed_iff _ _
example : probes check_17b6ffb4d880_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第四十一条（节选）　博览会、美食节、食品展销会等活动的举办者发现入场食品生产经营者违反食品安全管理规定的，应当及时制止并立即报告举办地县级以上人民政府食品安全监督管理部门。
条件义务
-/
def check_17b6ffb4d880_41 : Clause := .duty "博览会、美食节、食品展销会等活动的举办者发现入场食品生产经营者违反食品安全管理规定的" "" "及时制止并立即报告举办地县级以上人民政府食品安全监督管理部门"
theorem rule_17b6ffb4d880_41 (f : Key → Fact) :
    evaluate check_17b6ffb4d880_41 f = .opposed ↔ Opposed check_17b6ffb4d880_41 f :=
  opposed_iff _ _
example : probes check_17b6ffb4d880_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第三十条（节选）　任何单位和个人发现地下水饮用水水源有异常情况的，应当及时向所在地乡镇人民政府或者县级以上人民政府水行政、环境保护和国土资源等主管部门报告。
条件义务
-/
def check_7196138b4e4e_30 : Clause := .duty "任何单位和个人发现地下水饮用水水源有异常情况的" "" "及时向所在地乡镇人民政府或者县级以上人民政府水行政、环境保护和国土资源等主管部门报告"
theorem rule_7196138b4e4e_30 (f : Key → Fact) :
    evaluate check_7196138b4e4e_30 f = .opposed ↔ Opposed check_7196138b4e4e_30 f :=
  opposed_iff _ _
example : probes check_7196138b4e4e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四十三条（节选）　县级以上人民政府应当建立饮用水水源水质监测预警预报系统和饮用水水源水量、水质信息管理数据库，并实现各相关部门、公共供水企业的信息数据共享。
并列义务
-/
def check_7196138b4e4e_43 : Clause := .both "县级以上人民政府" "建立饮用水水源水质监测预警预报系统和饮用水水源水量、水质信息管理数据库" "实现各相关部门、公共供水企业的信息数据共享"
theorem rule_7196138b4e4e_43 (f : Key → Fact) :
    evaluate check_7196138b4e4e_43 f = .opposed ↔ Opposed check_7196138b4e4e_43 f :=
  opposed_iff _ _
example : probes check_7196138b4e4e_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第四十九条（节选）　饮用水水源污染事故跨行政区域的，应当及时将有关情况通报下游人民政府并报告上级人民政府。
条件义务
-/
def check_7196138b4e4e_49 : Clause := .duty "饮用水水源污染事故跨行政区域的" "" "及时将有关情况通报下游人民政府并报告上级人民政府"
theorem rule_7196138b4e4e_49 (f : Key → Fact) :
    evaluate check_7196138b4e4e_49 f = .opposed ↔ Opposed check_7196138b4e4e_49 f :=
  opposed_iff _ _
example : probes check_7196138b4e4e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
