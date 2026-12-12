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

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十条（节选）　供热管网建设占用既有城市道路、城市绿地的，建设单位应当按照有关规定办理相关手续。
条件义务
-/
def check_baf467034e26_10 : Clause := .duty "供热管网建设占用既有城市道路、城市绿地的" "建设单位" "按照有关规定办理相关手续"
theorem rule_baf467034e26_10 (f : Key → Fact) :
    evaluate check_baf467034e26_10 f = .opposed ↔ Opposed check_baf467034e26_10 f :=
  opposed_iff _ _
example : probes check_baf467034e26_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十五条（节选）　供热设施存在质量问题尚未解决的，建设单位应当继续履行保修责任。
条件义务
-/
def check_baf467034e26_15 : Clause := .duty "供热设施存在质量问题尚未解决的" "建设单位" "继续履行保修责任"
theorem rule_baf467034e26_15 (f : Key → Fact) :
    evaluate check_baf467034e26_15 f = .opposed ↔ Opposed check_baf467034e26_15 f :=
  opposed_iff _ _
example : probes check_baf467034e26_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十九条（节选）　用户具备分户用热计量条件的，供热企业应当按照用热量收费。
条件义务
-/
def check_baf467034e26_19 : Clause := .duty "用户具备分户用热计量条件的" "供热企业" "按照用热量收费"
theorem rule_baf467034e26_19 (f : Key → Fact) :
    evaluate check_baf467034e26_19 f = .opposed ↔ Opposed check_baf467034e26_19 f :=
  opposed_iff _ _
example : probes check_baf467034e26_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十二条（节选）　市、县（市）人民政府应当根据本行政区实际情况确定采暖供热期并向社会公布，并根据气象情况适时调整供热期限。
并列义务
-/
def check_baf467034e26_22 : Clause := .both "市、县（市）人民政府" "根据本行政区实际情况确定采暖供热期并向社会公布" "根据气象情况适时调整供热期限"
theorem rule_baf467034e26_22 (f : Key → Fact) :
    evaluate check_baf467034e26_22 f = .opposed ↔ Opposed check_baf467034e26_22 f :=
  opposed_iff _ _
example : probes check_baf467034e26_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十四条（节选）　用户申请暂停供热的，应当在本采暖供热期开始三十日前向供热企业办理暂停供热手续。
条件义务
-/
def check_baf467034e26_24 : Clause := .duty "用户申请暂停供热的" "" "在本采暖供热期开始三十日前向供热企业办理暂停供热手续"
theorem rule_baf467034e26_24 (f : Key → Fact) :
    evaluate check_baf467034e26_24 f = .opposed ↔ Opposed check_baf467034e26_24 f :=
  opposed_iff _ _
example : probes check_baf467034e26_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十条（节选）　因非供热企业原因无法处理的，应当向用户做出解释。
条件义务
-/
def check_baf467034e26_30 : Clause := .duty "因非供热企业原因无法处理的" "" "向用户做出解释"
theorem rule_baf467034e26_30 (f : Key → Fact) :
    evaluate check_baf467034e26_30 f = .opposed ↔ Opposed check_baf467034e26_30 f :=
  opposed_iff _ _
example : probes check_baf467034e26_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十五条（节选）　连续停止供热二十四小时以上或者未按照规定时间供热的，应当按照有关规定退费。
条件义务
-/
def check_baf467034e26_35 : Clause := .duty "连续停止供热二十四小时以上或者未按照规定时间供热的" "" "按照有关规定退费"
theorem rule_baf467034e26_35 (f : Key → Fact) :
    evaluate check_baf467034e26_35 f = .opposed ↔ Opposed check_baf467034e26_35 f :=
  opposed_iff _ _
example : probes check_baf467034e26_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十七条（节选）　实施应急接管的，应当在其供热范围内公告。
条件义务
-/
def check_baf467034e26_37 : Clause := .duty "实施应急接管的" "" "在其供热范围内公告"
theorem rule_baf467034e26_37 (f : Key → Fact) :
    evaluate check_baf467034e26_37 f = .opposed ↔ Opposed check_baf467034e26_37 f :=
  opposed_iff _ _
example : probes check_baf467034e26_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第四十四条（节选）　因工程建设确需改建、迁移、拆除供热设施的，建设单位应当与供热企业协商确定改建、迁移、拆除方案及补偿费用后方可实施。
条件义务
-/
def check_baf467034e26_44 : Clause := .duty "因工程建设确需改建、迁移、拆除供热设施的" "建设单位" "与供热企业协商确定改建、迁移、拆除方案及补偿费用后方可实施"
theorem rule_baf467034e26_44 (f : Key → Fact) :
    evaluate check_baf467034e26_44 f = .opposed ↔ Opposed check_baf467034e26_44 f :=
  opposed_iff _ _
example : probes check_baf467034e26_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二十二条（节选）　经营性停车设施变更经营主体或者停业的，应当在变更、停业之日起十日内将有关变更、停业信息报送公安机关交通管理部门。
条件义务
-/
def check_7604100afbcc_22 : Clause := .duty "经营性停车设施变更经营主体或者停业的" "" "在变更、停业之日起十日内将有关变更、停业信息报送公安机关交通管理部门"
theorem rule_7604100afbcc_22 (f : Key → Fact) :
    evaluate check_7604100afbcc_22 f = .opposed ↔ Opposed check_7604100afbcc_22 f :=
  opposed_iff _ _
example : probes check_7604100afbcc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第三十条（节选）　在经营活动中运送犬只途经重点管理区的，应当将犬只装入犬笼（袋）。
条件义务
-/
def check_c99f1a381330_30 : Clause := .duty "在经营活动中运送犬只途经重点管理区的" "" "将犬只装入犬笼（袋）"
theorem rule_c99f1a381330_30 (f : Key → Fact) :
    evaluate check_c99f1a381330_30 f = .opposed ↔ Opposed check_c99f1a381330_30 f :=
  opposed_iff _ _
example : probes check_c99f1a381330_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_deea71102baa_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_deea71102baa_32 (f : Key → Fact) :
    evaluate check_deea71102baa_32 f = .opposed ↔ Opposed check_deea71102baa_32 f :=
  opposed_iff _ _
example : probes check_deea71102baa_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_deea71102baa_40 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_deea71102baa_40 (f : Key → Fact) :
    evaluate check_deea71102baa_40 f = .opposed ↔ Opposed check_deea71102baa_40 f :=
  opposed_iff _ _
example : probes check_deea71102baa_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十六条（节选）　举行听证会的，听证机构应当公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项。
条件义务
-/
def check_deea71102baa_56 : Clause := .duty "举行听证会的" "听证机构" "公告听证会的时间、地点、听证内容以及陈述人报名方法等有关事项"
theorem rule_deea71102baa_56 (f : Key → Fact) :
    evaluate check_deea71102baa_56 f = .opposed ↔ Opposed check_deea71102baa_56 f :=
  opposed_iff _ _
example : probes check_deea71102baa_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第八条（节选）　对城市绿化和配套设施造成损坏的，应当依法承担赔偿责任。
条件义务
-/
def check_b2c5ca888163_8 : Clause := .duty "对城市绿化和配套设施造成损坏的" "" "依法承担赔偿责任"
theorem rule_b2c5ca888163_8 (f : Key → Fact) :
    evaluate check_b2c5ca888163_8 f = .opposed ↔ Opposed check_b2c5ca888163_8 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第九条（节选）　确需变更的，应当按照规定审批程序报批。
条件义务
-/
def check_b2c5ca888163_9 : Clause := .duty "确需变更的" "" "按照规定审批程序报批"
theorem rule_b2c5ca888163_9 (f : Key → Fact) :
    evaluate check_b2c5ca888163_9 f = .opposed ↔ Opposed check_b2c5ca888163_9 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十五条（节选）　具备条件的，应当建设室外林荫式停车场。
条件义务
-/
def check_b2c5ca888163_15 : Clause := .duty "具备条件的" "" "建设室外林荫式停车场"
theorem rule_b2c5ca888163_15 (f : Key → Fact) :
    evaluate check_b2c5ca888163_15 f = .opposed ↔ Opposed check_b2c5ca888163_15 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十一条（节选）　设计方案确需变更的，应当经原审查单位同意。
条件义务
-/
def check_b2c5ca888163_21 : Clause := .duty "设计方案确需变更的" "" "经原审查单位同意"
theorem rule_b2c5ca888163_21 (f : Key → Fact) :
    evaluate check_b2c5ca888163_21 f = .opposed ↔ Opposed check_b2c5ca888163_21 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第三十一条（节选）　经批准砍伐的，应当按规定补植树木或采取其他补救措施。
条件义务
-/
def check_b2c5ca888163_31 : Clause := .duty "经批准砍伐的" "" "按规定补植树木或采取其他补救措施"
theorem rule_b2c5ca888163_31 (f : Key → Fact) :
    evaluate check_b2c5ca888163_31 f = .opposed ↔ Opposed check_b2c5ca888163_31 f :=
  opposed_iff _ _
example : probes check_b2c5ca888163_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十五条（节选）　发现有文物遗存的，应当依法采取措施进行保护和处理。
条件义务
-/
def check_ac8b46ac042b_15 : Clause := .duty "发现有文物遗存的" "" "依法采取措施进行保护和处理"
theorem rule_ac8b46ac042b_15 (f : Key → Fact) :
    evaluate check_ac8b46ac042b_15 f = .opposed ↔ Opposed check_ac8b46ac042b_15 f :=
  opposed_iff _ _
example : probes check_ac8b46ac042b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十三条（节选）　分开居住的，应当经常看望、问候老年人。
条件义务
-/
def check_640fdb30557a_13 : Clause := .duty "分开居住的" "" "经常看望、问候老年人"
theorem rule_640fdb30557a_13 (f : Key → Fact) :
    evaluate check_640fdb30557a_13 f = .opposed ↔ Opposed check_640fdb30557a_13 f :=
  opposed_iff _ _
example : probes check_640fdb30557a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当设立养老服务专项资金，并根据经济发展水平和老年人服务需求逐步增加对养老服务的投入。
并列义务
-/
def check_640fdb30557a_35 : Clause := .both "市、县（市、区）人民政府" "设立养老服务专项资金" "根据经济发展水平和老年人服务需求逐步增加对养老服务的投入"
theorem rule_640fdb30557a_35 (f : Key → Fact) :
    evaluate check_640fdb30557a_35 f = .opposed ↔ Opposed check_640fdb30557a_35 f :=
  opposed_iff _ _
example : probes check_640fdb30557a_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_bac16612ad55_10 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_bac16612ad55_10 (f : Key → Fact) :
    evaluate check_bac16612ad55_10 f = .opposed ↔ Opposed check_bac16612ad55_10 f :=
  opposed_iff _ _
example : probes check_bac16612ad55_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十三条（节选）　多个单位共用一个场所（建筑物）的，应当由该场所（建筑物）所有人或者管理人按照规定对招牌设置进行整体布局和设计。
条件义务
-/
def check_95b86cd61084_13 : Clause := .duty "多个单位共用一个场所（建筑物）的" "" "由该场所（建筑物）所有人或者管理人按照规定对招牌设置进行整体布局和设计"
theorem rule_95b86cd61084_13 (f : Key → Fact) :
    evaluate check_95b86cd61084_13 f = .opposed ↔ Opposed check_95b86cd61084_13 f :=
  opposed_iff _ _
example : probes check_95b86cd61084_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十条（节选）　利用公共资源设置商业户外广告设施的，应当通过拍卖、竞价等方式取得户外广告设施设置权。
条件义务
-/
def check_95b86cd61084_20 : Clause := .duty "利用公共资源设置商业户外广告设施的" "" "通过拍卖、竞价等方式取得户外广告设施设置权"
theorem rule_95b86cd61084_20 (f : Key → Fact) :
    evaluate check_95b86cd61084_20 f = .opposed ↔ Opposed check_95b86cd61084_20 f :=
  opposed_iff _ _
example : probes check_95b86cd61084_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十六条（节选）　市、县（市、区）人民政府财政、国有资产监督管理等部门应当推动市属国有资本依法、有序参与新型工业化发展相关工作，并做好资本运作相关监督管理工作。
并列义务
-/
def check_54774c10cd03_26 : Clause := .both "市、县（市、区）人民政府财政、国有资产监督管理等部门" "推动市属国有资本依法、有序参与新型工业化发展相关工作" "做好资本运作相关监督管理工作"
theorem rule_54774c10cd03_26 (f : Key → Fact) :
    evaluate check_54774c10cd03_26 f = .opposed ↔ Opposed check_54774c10cd03_26 f :=
  opposed_iff _ _
example : probes check_54774c10cd03_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第六条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
条件禁止
-/
def check_f8bb4b746ed3_6 : Clause := .ban "未经论证或者经论证不符合水资源强制性约束控制指标的" "规划审批机关" "批准该规划"
theorem rule_f8bb4b746ed3_6 (f : Key → Fact) :
    evaluate check_f8bb4b746ed3_6 f = .opposed ↔ Opposed check_f8bb4b746ed3_6 f :=
  opposed_iff _ _
example : probes check_f8bb4b746ed3_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十条（节选）　在大汶河、东平湖等重点区域进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的，应当严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单。
条件义务
-/
def check_f8bb4b746ed3_10 : Clause := .duty "在大汶河、东平湖等重点区域进行资源开发、产业布局和结构调整、城镇建设、重大项目选址的" "" "严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单"
theorem rule_f8bb4b746ed3_10 (f : Key → Fact) :
    evaluate check_f8bb4b746ed3_10 f = .opposed ↔ Opposed check_f8bb4b746ed3_10 f :=
  opposed_iff _ _
example : probes check_f8bb4b746ed3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十二条（节选）　导致地下水水位下降、水源枯竭或者地面塌陷的，建设单位应当采取补救措施。
条件义务
-/
def check_f8bb4b746ed3_12 : Clause := .duty "导致地下水水位下降、水源枯竭或者地面塌陷的" "建设单位" "采取补救措施"
theorem rule_f8bb4b746ed3_12 (f : Key → Fact) :
    evaluate check_f8bb4b746ed3_12 f = .opposed ↔ Opposed check_f8bb4b746ed3_12 f :=
  opposed_iff _ _
example : probes check_f8bb4b746ed3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十三条（节选）　市、县（市、区）万元国内生产总值用水量、万元工业增加值用水量与农田灌溉水有效利用系数等控制指标未达到规定目标的，应当相应核减其下一年度的用水总量控制指标。
条件义务
-/
def check_f8bb4b746ed3_13 : Clause := .duty "市、县（市、区）万元国内生产总值用水量、万元工业增加值用水量与农田灌溉水有效利用系数等控制指标未达到规定目标的" "" "相应核减其下一年度的用水总量控制指标"
theorem rule_f8bb4b746ed3_13 (f : Key → Fact) :
    evaluate check_f8bb4b746ed3_13 f = .opposed ↔ Opposed check_f8bb4b746ed3_13 f :=
  opposed_iff _ _
example : probes check_f8bb4b746ed3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第四条（节选）　劝阻无效的，应当及时向公安机关举报。
条件义务
-/
def check_c8210db2d647_4 : Clause := .duty "劝阻无效的" "" "及时向公安机关举报"
theorem rule_c8210db2d647_4 (f : Key → Fact) :
    evaluate check_c8210db2d647_4 f = .opposed ↔ Opposed check_c8210db2d647_4 f :=
  opposed_iff _ _
example : probes check_c8210db2d647_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第五条（节选）　各级人民政府及有关部门、企事业单位和社会团体应当组织开展烟花爆竹安全燃放的宣传活动，并在重大节日、重污染天气期间加大宣传力度。
并列义务
-/
def check_c8210db2d647_5 : Clause := .both "各级人民政府及有关部门、企事业单位和社会团体" "组织开展烟花爆竹安全燃放的宣传活动" "在重大节日、重污染天气期间加大宣传力度"
theorem rule_c8210db2d647_5 (f : Key → Fact) :
    evaluate check_c8210db2d647_5 f = .opposed ↔ Opposed check_c8210db2d647_5 f :=
  opposed_iff _ _
example : probes check_c8210db2d647_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十六条（节选）　市、县（市）人民政府应当安排建设城乡生活垃圾收集、运输、处理设施、场所，并明确设施、场所位置。
并列义务
-/
def check_0b36fc171dda_16 : Clause := .both "市、县（市）人民政府" "安排建设城乡生活垃圾收集、运输、处理设施、场所" "明确设施、场所位置"
theorem rule_0b36fc171dda_16 (f : Key → Fact) :
    evaluate check_0b36fc171dda_16 f = .opposed ↔ Opposed check_0b36fc171dda_16 f :=
  opposed_iff _ _
example : probes check_0b36fc171dda_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十四条（节选）　没有条件单独设置可回收物回收点的，应当与生活垃圾收集点合并设置。
条件义务
-/
def check_0b36fc171dda_24 : Clause := .duty "没有条件单独设置可回收物回收点的" "" "与生活垃圾收集点合并设置"
theorem rule_0b36fc171dda_24 (f : Key → Fact) :
    evaluate check_0b36fc171dda_24 f = .opposed ↔ Opposed check_0b36fc171dda_24 f :=
  opposed_iff _ _
example : probes check_0b36fc171dda_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十五条（节选）　在泰山景区内使用无人机、动力伞、热气球等飞行器和空飘物进行飞行活动的，应当服从泰山景区管委会的管理。
条件义务
-/
def check_5d28ef99fd9b_35 : Clause := .duty "在泰山景区内使用无人机、动力伞、热气球等飞行器和空飘物进行飞行活动的" "" "服从泰山景区管委会的管理"
theorem rule_5d28ef99fd9b_35 (f : Key → Fact) :
    evaluate check_5d28ef99fd9b_35 f = .opposed ↔ Opposed check_5d28ef99fd9b_35 f :=
  opposed_iff _ _
example : probes check_5d28ef99fd9b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
