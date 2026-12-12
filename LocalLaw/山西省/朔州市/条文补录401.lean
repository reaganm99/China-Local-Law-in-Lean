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

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第十条（节选）　代表或者代表团要求撤回提出的建议、批评和意见的，应当以书面形式提出。
条件义务
-/
def check_880eefcdc7c9_10 : Clause := .duty "代表或者代表团要求撤回提出的建议、批评和意见的" "" "以书面形式提出"
theorem rule_880eefcdc7c9_10 (f : Key → Fact) :
    evaluate check_880eefcdc7c9_10 f = .opposed ↔ Opposed check_880eefcdc7c9_10 f :=
  opposed_iff _ _
example : probes check_880eefcdc7c9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十条（节选）　代表建议、批评和意见及其办理情况涉及国家秘密的，交办机关、承办单位和代表应当依法做好保密工作。
条件义务
-/
def check_880eefcdc7c9_20 : Clause := .duty "代表建议、批评和意见及其办理情况涉及国家秘密的" "交办机关、承办单位和代表" "依法做好保密工作"
theorem rule_880eefcdc7c9_20 (f : Key → Fact) :
    evaluate check_880eefcdc7c9_20 f = .opposed ↔ Opposed check_880eefcdc7c9_20 f :=
  opposed_iff _ _
example : probes check_880eefcdc7c9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十九条（节选）　提供材料的国家机关、社会团体、企事业单位和公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_6dfd6f3d15ff_69 : Clause := .duty "提供材料的国家机关、社会团体、企事业单位和公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_6dfd6f3d15ff_69 (f : Key → Fact) :
    evaluate check_6dfd6f3d15ff_69 f = .opposed ↔ Opposed check_6dfd6f3d15ff_69 f :=
  opposed_iff _ _
example : probes check_6dfd6f3d15ff_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十五条（节选）　采用互联网方式表决的，应当通过物业管理主管部门建立的电子投票系统进行。
条件义务
-/
def check_038f39fadb8d_25 : Clause := .duty "采用互联网方式表决的" "" "通过物业管理主管部门建立的电子投票系统进行"
theorem rule_038f39fadb8d_25 (f : Key → Fact) :
    evaluate check_038f39fadb8d_25 f = .opposed ↔ Opposed check_038f39fadb8d_25 f :=
  opposed_iff _ _
example : probes check_038f39fadb8d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十七条（节选）　对不属于其职责范围的，应当及时告知投诉人向有关部门投诉。
条件义务
-/
def check_038f39fadb8d_47 : Clause := .duty "对不属于其职责范围的" "" "及时告知投诉人向有关部门投诉"
theorem rule_038f39fadb8d_47 (f : Key → Fact) :
    evaluate check_038f39fadb8d_47 f = .opposed ↔ Opposed check_038f39fadb8d_47 f :=
  opposed_iff _ _
example : probes check_038f39fadb8d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十五条（节选）　业主转让、出租专有部分、设立居住权或者依法改变共有部分用途的，应当及时将有关情况告知物业服务人。
条件义务
-/
def check_038f39fadb8d_55 : Clause := .duty "业主转让、出租专有部分、设立居住权或者依法改变共有部分用途的" "" "及时将有关情况告知物业服务人"
theorem rule_038f39fadb8d_55 (f : Key → Fact) :
    evaluate check_038f39fadb8d_55 f = .opposed ↔ Opposed check_038f39fadb8d_55 f :=
  opposed_iff _ _
example : probes check_038f39fadb8d_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十八条（节选）　需要使用住宅专项维修资金的，应当按照《住宅专项维修资金管理办法》办理。
条件义务
-/
def check_038f39fadb8d_58 : Clause := .duty "需要使用住宅专项维修资金的" "" "按照《住宅专项维修资金管理办法》办理"
theorem rule_038f39fadb8d_58 (f : Key → Fact) :
    evaluate check_038f39fadb8d_58 f = .opposed ↔ Opposed check_038f39fadb8d_58 f :=
  opposed_iff _ _
example : probes check_038f39fadb8d_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十六条（节选）　犬只影响他人正常生活的，养犬人或者管理人应当采取措施予以制止。
条件义务
-/
def check_764cad82d8c7_26 : Clause := .duty "犬只影响他人正常生活的" "养犬人或者管理人" "采取措施予以制止"
theorem rule_764cad82d8c7_26 (f : Key → Fact) :
    evaluate check_764cad82d8c7_26 f = .opposed ↔ Opposed check_764cad82d8c7_26 f :=
  opposed_iff _ _
example : probes check_764cad82d8c7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十七条（节选）　养犬人因不符合条件无法办理养犬登记的，应当将犬只转让他人饲养或者送交犬只救助站。
条件义务
-/
def check_764cad82d8c7_27 : Clause := .duty "养犬人因不符合条件无法办理养犬登记的" "" "将犬只转让他人饲养或者送交犬只救助站"
theorem rule_764cad82d8c7_27 (f : Key → Fact) :
    evaluate check_764cad82d8c7_27 f = .opposed ↔ Opposed check_764cad82d8c7_27 f :=
  opposed_iff _ _
example : probes check_764cad82d8c7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十八条（节选）　其他单位和个人发现犬只疑似感染狂犬病的，应当立即向农业农村部门报告。
条件义务
-/
def check_764cad82d8c7_28 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病的" "" "立即向农业农村部门报告"
theorem rule_764cad82d8c7_28 (f : Key → Fact) :
    evaluate check_764cad82d8c7_28 f = .opposed ↔ Opposed check_764cad82d8c7_28 f :=
  opposed_iff _ _
example : probes check_764cad82d8c7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十九条（节选）　县（市、区）人民政府应当指定有关部门建设并管理犬只无害化处理场所，并且向社会公布。
并列义务
-/
def check_764cad82d8c7_29 : Clause := .both "县（市、区）人民政府" "指定有关部门建设并管理犬只无害化处理场所" "向社会公布"
theorem rule_764cad82d8c7_29 (f : Key → Fact) :
    evaluate check_764cad82d8c7_29 f = .opposed ↔ Opposed check_764cad82d8c7_29 f :=
  opposed_iff _ _
example : probes check_764cad82d8c7_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第八条（节选）　确需占用农用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_32cec86be6e9_8 : Clause := .duty "确需占用农用地的" "" "依法办理农用地转用审批手续"
theorem rule_32cec86be6e9_8 (f : Key → Fact) :
    evaluate check_32cec86be6e9_8 f = .opposed ↔ Opposed check_32cec86be6e9_8 f :=
  opposed_iff _ _
example : probes check_32cec86be6e9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十九条（节选）　涉及委托利用或者处置危险废物的，产生危险废物的单位应当对受托方的许可证有效性、利用或者处置设施的能力进行核实。
条件义务
-/
def check_ed87aab0dcb2_19 : Clause := .duty "涉及委托利用或者处置危险废物的" "产生危险废物的单位" "对受托方的许可证有效性、利用或者处置设施的能力进行核实"
theorem rule_ed87aab0dcb2_19 (f : Key → Fact) :
    evaluate check_ed87aab0dcb2_19 f = .opposed ↔ Opposed check_ed87aab0dcb2_19 f :=
  opposed_iff _ _
example : probes check_ed87aab0dcb2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三十三条（节选）　因固体废物处置及其相关活动造成生态环境损害的，应当依法承担损害赔偿责任。
条件义务
-/
def check_ed87aab0dcb2_33 : Clause := .duty "因固体废物处置及其相关活动造成生态环境损害的" "" "依法承担损害赔偿责任"
theorem rule_ed87aab0dcb2_33 (f : Key → Fact) :
    evaluate check_ed87aab0dcb2_33 f = .opposed ↔ Opposed check_ed87aab0dcb2_33 f :=
  opposed_iff _ _
example : probes check_ed87aab0dcb2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十二条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者常务委员会制定法规。
条件义务
-/
def check_c616770fb9e7_12 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定法规"
theorem rule_c616770fb9e7_12 (f : Key → Fact) :
    evaluate check_c616770fb9e7_12 f = .opposed ↔ Opposed check_c616770fb9e7_12 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c616770fb9e7_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c616770fb9e7_36 (f : Key → Fact) :
    evaluate check_c616770fb9e7_36 f = .opposed ↔ Opposed check_c616770fb9e7_36 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十八条（节选）　举行听证会的，应当在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告。
条件义务
-/
def check_c616770fb9e7_48 : Clause := .duty "举行听证会的" "" "在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告"
theorem rule_c616770fb9e7_48 (f : Key → Fact) :
    evaluate check_c616770fb9e7_48 f = .opposed ↔ Opposed check_c616770fb9e7_48 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十条（节选）　对常务委员会工作机构重要的研究意见没有采纳的，应当向其反馈。
条件义务
-/
def check_c616770fb9e7_50 : Clause := .duty "对常务委员会工作机构重要的研究意见没有采纳的" "" "向其反馈"
theorem rule_c616770fb9e7_50 (f : Key → Fact) :
    evaluate check_c616770fb9e7_50 f = .opposed ↔ Opposed check_c616770fb9e7_50 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第七十四条（节选）　法规施行满两年的，有关机关应当向常务委员会报告法规的实施情况。
条件义务
-/
def check_c616770fb9e7_74 : Clause := .duty "法规施行满两年的" "有关机关" "向常务委员会报告法规的实施情况"
theorem rule_c616770fb9e7_74 (f : Key → Fact) :
    evaluate check_c616770fb9e7_74 f = .opposed ↔ Opposed check_c616770fb9e7_74 f :=
  opposed_iff _ _
example : probes check_c616770fb9e7_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十一条（节选）　生态环境主管部门及其他负有大气环境保护监督管理职责的部门应当向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单，并纳入企业信用信息公示系统。
并列义务
-/
def check_65fbfef5b1cd_11 : Clause := .both "生态环境主管部门及其他负有大气环境保护监督管理职责的部门" "向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单" "纳入企业信用信息公示系统"
theorem rule_65fbfef5b1cd_11 (f : Key → Fact) :
    evaluate check_65fbfef5b1cd_11 f = .opposed ↔ Opposed check_65fbfef5b1cd_11 f :=
  opposed_iff _ _
example : probes check_65fbfef5b1cd_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十三条（节选）　工业涂装企业应当使用低挥发性有机物含量的涂料，并按照规定建立、保存台账。
并列义务
-/
def check_65fbfef5b1cd_33 : Clause := .both "工业涂装企业" "使用低挥发性有机物含量的涂料" "按照规定建立、保存台账"
theorem rule_65fbfef5b1cd_33 (f : Key → Fact) :
    evaluate check_65fbfef5b1cd_33 f = .opposed ↔ Opposed check_65fbfef5b1cd_33 f :=
  opposed_iff _ _
example : probes check_65fbfef5b1cd_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第十二条（节选）　因应急抢险、修缮施工特殊情况确需驶入的，应当征得佛宫寺释迦塔保护管理机构的同意。
条件义务
-/
def check_f3dfb5f6dd55_12 : Clause := .duty "因应急抢险、修缮施工特殊情况确需驶入的" "" "征得佛宫寺释迦塔保护管理机构的同意"
theorem rule_f3dfb5f6dd55_12 (f : Key → Fact) :
    evaluate check_f3dfb5f6dd55_12 f = .opposed ↔ Opposed check_f3dfb5f6dd55_12 f :=
  opposed_iff _ _
example : probes check_f3dfb5f6dd55_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十一条（节选）　劝阻无效的，应当及时告知有关行政执法部门。
条件义务
-/
def check_6584c37034c1_21 : Clause := .duty "劝阻无效的" "" "及时告知有关行政执法部门"
theorem rule_6584c37034c1_21 (f : Key → Fact) :
    evaluate check_6584c37034c1_21 f = .opposed ↔ Opposed check_6584c37034c1_21 f :=
  opposed_iff _ _
example : probes check_6584c37034c1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第九条（节选）　举报事项属于其他部门职责的，接到举报的部门应当及时移送相关部门并告知举报人。
条件义务
-/
def check_adbd0f335c7d_9 : Clause := .duty "举报事项属于其他部门职责的" "接到举报的部门" "及时移送相关部门并告知举报人"
theorem rule_adbd0f335c7d_9 (f : Key → Fact) :
    evaluate check_adbd0f335c7d_9 f = .opposed ↔ Opposed check_adbd0f335c7d_9 f :=
  opposed_iff _ _
example : probes check_adbd0f335c7d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第十二条（节选）　市、县（市、区）人民政府应当编制桑干河流域生态修复与保护规划，并纳入国民经济和社会发展规划、国土空间规划以及生态环境保护规划。
并列义务
-/
def check_adbd0f335c7d_12 : Clause := .both "市、县（市、区）人民政府" "编制桑干河流域生态修复与保护规划" "纳入国民经济和社会发展规划、国土空间规划以及生态环境保护规划"
theorem rule_adbd0f335c7d_12 (f : Key → Fact) :
    evaluate check_adbd0f335c7d_12 f = .opposed ↔ Opposed check_adbd0f335c7d_12 f :=
  opposed_iff _ _
example : probes check_adbd0f335c7d_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当依法划定畜禽禁养区，并向社会公布。
并列义务
-/
def check_adbd0f335c7d_42 : Clause := .both "市、县（市、区）人民政府" "依法划定畜禽禁养区" "向社会公布"
theorem rule_adbd0f335c7d_42 (f : Key → Fact) :
    evaluate check_adbd0f335c7d_42 f = .opposed ↔ Opposed check_adbd0f335c7d_42 f :=
  opposed_iff _ _
example : probes check_adbd0f335c7d_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第六条（节选）　市、县（市、区）人民政府应当引导电动自行车所有人投保相关责任保险和人身意外伤害保险，并鼓励商业保险企业为电动自行车所有人投保相关责任保险和人身意外伤害保险提供优惠。
并列义务
-/
def check_1ccf96265737_6 : Clause := .both "市、县（市、区）人民政府" "引导电动自行车所有人投保相关责任保险和人身意外伤害保险" "鼓励商业保险企业为电动自行车所有人投保相关责任保险和人身意外伤害保险提供优惠"
theorem rule_1ccf96265737_6 (f : Key → Fact) :
    evaluate check_1ccf96265737_6 f = .opposed ↔ Opposed check_1ccf96265737_6 f :=
  opposed_iff _ _
example : probes check_1ccf96265737_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十七条（节选）　因抢救伤员需变动现场的，应当标明位置。
条件义务
-/
def check_1ccf96265737_27 : Clause := .duty "因抢救伤员需变动现场的" "" "标明位置"
theorem rule_1ccf96265737_27 (f : Key → Fact) :
    evaluate check_1ccf96265737_27 f = .opposed ↔ Opposed check_1ccf96265737_27 f :=
  opposed_iff _ _
example : probes check_1ccf96265737_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十条（节选）　在神头泉域范围内新建、改建、扩建建设项目的，建设单位应当在开工前取得市人民政府水行政主管部门或者集中审批部门批准的泉域水资源影响评价报告。
条件义务
-/
def check_06ea2ab4fc2d_30 : Clause := .duty "在神头泉域范围内新建、改建、扩建建设项目的" "建设单位" "在开工前取得市人民政府水行政主管部门或者集中审批部门批准的泉域水资源影响评价报告"
theorem rule_06ea2ab4fc2d_30 (f : Key → Fact) :
    evaluate check_06ea2ab4fc2d_30 f = .opposed ↔ Opposed check_06ea2ab4fc2d_30 f :=
  opposed_iff _ _
example : probes check_06ea2ab4fc2d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十一条（节选）　造成生态环境损害的，应当承担生态环境损害赔偿责任。
条件义务
-/
def check_06ea2ab4fc2d_31 : Clause := .duty "造成生态环境损害的" "" "承担生态环境损害赔偿责任"
theorem rule_06ea2ab4fc2d_31 (f : Key → Fact) :
    evaluate check_06ea2ab4fc2d_31 f = .opposed ↔ Opposed check_06ea2ab4fc2d_31 f :=
  opposed_iff _ _
example : probes check_06ea2ab4fc2d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织编制本行政区域长城及古堡保护详细规划，并依法报批。
并列义务
-/
def check_daef48505913_9 : Clause := .both "市、县（市、区）人民政府" "组织编制本行政区域长城及古堡保护详细规划" "依法报批"
theorem rule_daef48505913_9 (f : Key → Fact) :
    evaluate check_daef48505913_9 f = .opposed ↔ Opposed check_daef48505913_9 f :=
  opposed_iff _ _
example : probes check_daef48505913_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第八条（节选）　因饮用水水源地保护致使相关权利人合法权益受到损害的，应当依法给予补偿。
条件义务
-/
def check_98f323d8612d_8 : Clause := .duty "因饮用水水源地保护致使相关权利人合法权益受到损害的" "" "依法给予补偿"
theorem rule_98f323d8612d_8 (f : Key → Fact) :
    evaluate check_98f323d8612d_8 f = .opposed ↔ Opposed check_98f323d8612d_8 f :=
  opposed_iff _ _
example : probes check_98f323d8612d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十二条（节选）　饮用水供水单位应当制定突发事件处置应急预案，并定期组织演练。
并列义务
-/
def check_98f323d8612d_22 : Clause := .both "饮用水供水单位" "制定突发事件处置应急预案" "定期组织演练"
theorem rule_98f323d8612d_22 (f : Key → Fact) :
    evaluate check_98f323d8612d_22 f = .opposed ↔ Opposed check_98f323d8612d_22 f :=
  opposed_iff _ _
example : probes check_98f323d8612d_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
