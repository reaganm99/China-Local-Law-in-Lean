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

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第八条（节选）　市、区县人民政府及有关部门在科学技术成果奖励、推荐或认定科技创新平台时，应当将拥有专利权的数量和质量以及产业化的情况作为重要条件。
阶段义务
-/
def check_c70014a067ec_8 : Clause := .duty "市、区县人民政府及有关部门在科学技术成果奖励、推荐或认定科技创新平台时" "" "将拥有专利权的数量和质量以及产业化的情况作为重要条件"
theorem rule_c70014a067ec_8 (f : Key → Fact) :
    evaluate check_c70014a067ec_8 f = .opposed ↔ Opposed check_c70014a067ec_8 f :=
  opposed_iff _ _
example : probes check_c70014a067ec_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第二十条（节选）　未经审核批准，建设单位不得组织开工。
批准或同意等前提
-/
def check_be37a6e5850b_20 : Clause := .ban "未经审核批准" "建设单位" "组织开工"
theorem rule_be37a6e5850b_20 (f : Key → Fact) :
    evaluate check_be37a6e5850b_20 f = .opposed ↔ Opposed check_be37a6e5850b_20 f :=
  opposed_iff _ _
example : probes check_be37a6e5850b_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第二十六条（节选）　城市规划区内新建民用建筑竣工验收备案时，应当具有人民防空主管部门核发的《防空地下室竣工验收备案意见书》或者《防空地下室易地建设审查备案意见书》。
阶段义务
-/
def check_be37a6e5850b_26 : Clause := .duty "城市规划区内新建民用建筑竣工验收备案时" "" "具有人民防空主管部门核发的《防空地下室竣工验收备案意见书》或者《防空地下室易地建设审查备案意见书》"
theorem rule_be37a6e5850b_26 (f : Key → Fact) :
    evaluate check_be37a6e5850b_26 f = .opposed ↔ Opposed check_be37a6e5850b_26 f :=
  opposed_iff _ _
example : probes check_be37a6e5850b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十五条（节选）　涉及国家安全、公共利益的重要信息系统在投入使用前，应当委托符合国家规定条件的信息安全检测机构进行安全性检测。
阶段义务
-/
def check_a29dac7b1305_25 : Clause := .duty "涉及国家安全、公共利益的重要信息系统在投入使用前" "" "委托符合国家规定条件的信息安全检测机构进行安全性检测"
theorem rule_a29dac7b1305_25 (f : Key → Fact) :
    evaluate check_a29dac7b1305_25 f = .opposed ↔ Opposed check_a29dac7b1305_25 f :=
  opposed_iff _ _
example : probes check_a29dac7b1305_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第九条（节选）　市、区（县）卫生行政管理部门作出行政处罚时，应当出具行政处罚决定书。
阶段义务
-/
def check_42b3b55a88c7_9 : Clause := .duty "市、区（县）卫生行政管理部门作出行政处罚时" "" "出具行政处罚决定书"
theorem rule_42b3b55a88c7_9 (f : Key → Fact) :
    evaluate check_42b3b55a88c7_9 f = .opposed ↔ Opposed check_42b3b55a88c7_9 f :=
  opposed_iff _ _
example : probes check_42b3b55a88c7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十七条（节选）　建设单位取得施工图审查合格书后，应当将地下管线建设工程的基本概况信息上传至市地下管线建设工程信息沟通平台。
阶段义务
-/
def check_c7fd25d443ef_17 : Clause := .duty "建设单位取得施工图审查合格书后" "" "将地下管线建设工程的基本概况信息上传至市地下管线建设工程信息沟通平台"
theorem rule_c7fd25d443ef_17 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_17 f = .opposed ↔ Opposed check_c7fd25d443ef_17 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十九条（节选）　地下管线建设工程开工前，建设单位应当依法向住房城乡建设、水利、公用事业等相关部门申请办理施工许可手续。
阶段义务
-/
def check_c7fd25d443ef_19 : Clause := .duty "地下管线建设工程开工前" "建设单位" "依法向住房城乡建设、水利、公用事业等相关部门申请办理施工许可手续"
theorem rule_c7fd25d443ef_19 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_19 f = .opposed ↔ Opposed check_c7fd25d443ef_19 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十四条（节选）　建设单位在地下管线建设过程中，应当自行或者委托第三方制作声像资料。
阶段义务
-/
def check_c7fd25d443ef_24 : Clause := .duty "建设单位在地下管线建设过程中" "" "自行或者委托第三方制作声像资料"
theorem rule_c7fd25d443ef_24 (f : Key → Fact) :
    evaluate check_c7fd25d443ef_24 f = .opposed ↔ Opposed check_c7fd25d443ef_24 f :=
  opposed_iff _ _
example : probes check_c7fd25d443ef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十八条（节选）　地方志书、地方综合年鉴和相关地情文献出版后，编纂单位应当在三个月内将出版物（含纸质版、电子版）按照隶属关系或注册登记关系报地方史志工作机构。
阶段义务
-/
def check_8b1025dee55c_18 : Clause := .duty "地方志书、地方综合年鉴和相关地情文献出版后" "编纂单位" "在三个月内将出版物（含纸质版、电子版）按照隶属关系或注册登记关系报地方史志工作机构"
theorem rule_8b1025dee55c_18 (f : Key → Fact) :
    evaluate check_8b1025dee55c_18 f = .opposed ↔ Opposed check_8b1025dee55c_18 f :=
  opposed_iff _ _
example : probes check_8b1025dee55c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十七条（节选）　施工图审查合格后，建设单位或者个人应当到城乡规划主管部门备案并领取放线通知单。
阶段义务
-/
def check_06f1855bafa6_27 : Clause := .duty "施工图审查合格后" "建设单位或者个人" "到城乡规划主管部门备案并领取放线通知单"
theorem rule_06f1855bafa6_27 (f : Key → Fact) :
    evaluate check_06f1855bafa6_27 f = .opposed ↔ Opposed check_06f1855bafa6_27 f :=
  opposed_iff _ _
example : probes check_06f1855bafa6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十九条（节选）　建设工程竣工后，建设单位或者个人应当委托具有相应资质的规划技术服务中介机构进行竣工规划勘验并出具勘验测绘报告。
阶段义务
-/
def check_06f1855bafa6_29 : Clause := .duty "建设工程竣工后" "建设单位或者个人" "委托具有相应资质的规划技术服务中介机构进行竣工规划勘验并出具勘验测绘报告"
theorem rule_06f1855bafa6_29 (f : Key → Fact) :
    evaluate check_06f1855bafa6_29 f = .opposed ↔ Opposed check_06f1855bafa6_29 f :=
  opposed_iff _ _
example : probes check_06f1855bafa6_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十二条（节选）　未经批准，不得在道路两侧架空设置管线。
批准或同意等前提
-/
def check_a8d377d02356_12 : Clause := .ban "未经批准" "" "在道路两侧架空设置管线"
theorem rule_a8d377d02356_12 (f : Key → Fact) :
    evaluate check_a8d377d02356_12 f = .opposed ↔ Opposed check_a8d377d02356_12 f :=
  opposed_iff _ _
example : probes check_a8d377d02356_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十五条（节选）　住房城乡建设主管部门提出建设条件意见前，应当就房地产开发项目基础设施的建设标准等内容征求供水、供电、供气、供暖、通信、有线电视等专业经营单位的意见。
阶段义务
-/
def check_a18af50f8859_15 : Clause := .duty "住房城乡建设主管部门提出建设条件意见前" "" "就房地产开发项目基础设施的建设标准等内容征求供水、供电、供气、供暖、通信、有线电视等专业经营单位的意见"
theorem rule_a18af50f8859_15 (f : Key → Fact) :
    evaluate check_a18af50f8859_15 f = .opposed ↔ Opposed check_a18af50f8859_15 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十八条（节选）　土地使用权成交后，房地产开发企业应当与相关部门签订公共服务配套设施产权移交和使用管理协议。
阶段义务
-/
def check_a18af50f8859_18 : Clause := .duty "土地使用权成交后" "房地产开发企业" "与相关部门签订公共服务配套设施产权移交和使用管理协议"
theorem rule_a18af50f8859_18 (f : Key → Fact) :
    evaluate check_a18af50f8859_18 f = .opposed ↔ Opposed check_a18af50f8859_18 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十九条（节选）　房地产开发企业在组织编制建设工程设计方案时，应当注明公共服务配套设施的建设内容、建筑面积、用地位置、用地面积等指标。
阶段义务
-/
def check_a18af50f8859_19 : Clause := .duty "房地产开发企业在组织编制建设工程设计方案时" "" "注明公共服务配套设施的建设内容、建筑面积、用地位置、用地面积等指标"
theorem rule_a18af50f8859_19 (f : Key → Fact) :
    evaluate check_a18af50f8859_19 f = .opposed ↔ Opposed check_a18af50f8859_19 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十九条（节选）　房地产开发企业在销售商品住宅时，应当将业主查验、开放日等活动安排和业主权益告知买受人。
阶段义务
-/
def check_a18af50f8859_29 : Clause := .duty "房地产开发企业在销售商品住宅时" "" "将业主查验、开放日等活动安排和业主权益告知买受人"
theorem rule_a18af50f8859_29 (f : Key → Fact) :
    evaluate check_a18af50f8859_29 f = .opposed ↔ Opposed check_a18af50f8859_29 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十五条（节选）　房地产开发企业销售商品房现房前，应当按照规定向住房城乡建设主管部门备案。
阶段义务
-/
def check_a18af50f8859_35 : Clause := .duty "房地产开发企业销售商品房现房前" "" "按照规定向住房城乡建设主管部门备案"
theorem rule_a18af50f8859_35 (f : Key → Fact) :
    evaluate check_a18af50f8859_35 f = .opposed ↔ Opposed check_a18af50f8859_35 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十七条（节选）　房地产开发企业和商品房承销机构销售商品房时，应当一次性公开全部销售房源、明码标价、一套一标。
阶段义务
-/
def check_a18af50f8859_37 : Clause := .duty "房地产开发企业和商品房承销机构销售商品房时" "" "一次性公开全部销售房源、明码标价、一套一标"
theorem rule_a18af50f8859_37 (f : Key → Fact) :
    evaluate check_a18af50f8859_37 f = .opposed ↔ Opposed check_a18af50f8859_37 f :=
  opposed_iff _ _
example : probes check_a18af50f8859_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四十二条（节选）　评标完成后，评标委员会应当向招标人提出书面评标报告。
阶段义务
-/
def check_c4f65ec0abb4_42 : Clause := .duty "评标完成后" "评标委员会" "向招标人提出书面评标报告"
theorem rule_c4f65ec0abb4_42 (f : Key → Fact) :
    evaluate check_c4f65ec0abb4_42 f = .opposed ↔ Opposed check_c4f65ec0abb4_42 f :=
  opposed_iff _ _
example : probes check_c4f65ec0abb4_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
原文节选
第二十八条（节选）　制止无效时，应当及时向乡(镇)人民政府、街道办事处或者区(县)民政部门报告。
阶段义务
-/
def check_9dcdcd6e169b_28 : Clause := .duty "制止无效时" "" "及时向乡(镇)人民政府、街道办事处或者区(县)民政部门报告"
theorem rule_9dcdcd6e169b_28 (f : Key → Fact) :
    evaluate check_9dcdcd6e169b_28 f = .opposed ↔ Opposed check_9dcdcd6e169b_28 f :=
  opposed_iff _ _
example : probes check_9dcdcd6e169b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十六条（节选）　取水单位或者个人需要凿井时，应当选择已备案登记的凿井施工单位或者个人进行施工。
阶段义务
-/
def check_dc53312064fc_16 : Clause := .duty "取水单位或者个人需要凿井时" "" "选择已备案登记的凿井施工单位或者个人进行施工"
theorem rule_dc53312064fc_16 (f : Key → Fact) :
    evaluate check_dc53312064fc_16 f = .opposed ↔ Opposed check_dc53312064fc_16 f :=
  opposed_iff _ _
example : probes check_dc53312064fc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第六条（节选）　未经国务院地质矿产主管部门批准，任何单位和个人不得在本市行政区域内进行石油、天然气资源的勘探与开采。
批准或同意等前提
-/
def check_cf3ea7570375_6 : Clause := .ban "未经国务院地质矿产主管部门批准" "任何单位和个人" "在本市行政区域内进行石油、天然气资源的勘探与开采"
theorem rule_cf3ea7570375_6 (f : Key → Fact) :
    evaluate check_cf3ea7570375_6 f = .opposed ↔ Opposed check_cf3ea7570375_6 f :=
  opposed_iff _ _
example : probes check_cf3ea7570375_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十一条（节选）　在协调、仲裁、诉讼期间，应当保证油气企业勘探、开采、生产的正常进行。
阶段义务
-/
def check_cf3ea7570375_11 : Clause := .duty "在协调、仲裁、诉讼期间" "" "保证油气企业勘探、开采、生产的正常进行"
theorem rule_cf3ea7570375_11 (f : Key → Fact) :
    evaluate check_cf3ea7570375_11 f = .opposed ↔ Opposed check_cf3ea7570375_11 f :=
  opposed_iff _ _
example : probes check_cf3ea7570375_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十三条（节选）　未经油气企业同意，任何单位和个人不得在油气企业依法取得使用权的土地上从事种植、养殖、取土、挖塘以及修建建筑物、构筑物等活动。
批准或同意等前提
-/
def check_cf3ea7570375_13 : Clause := .ban "未经油气企业同意" "任何单位和个人" "在油气企业依法取得使用权的土地上从事种植、养殖、取土、挖塘以及修建建筑物、构筑物等活动"
theorem rule_cf3ea7570375_13 (f : Key → Fact) :
    evaluate check_cf3ea7570375_13 f = .opposed ↔ Opposed check_cf3ea7570375_13 f :=
  opposed_iff _ _
example : probes check_cf3ea7570375_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第二十八条（节选）　在正式消防给水系统投入使用前，不得拆除或者停用临时消防供水设施。
阶段禁止
-/
def check_7e20130375a1_28 : Clause := .ban "在正式消防给水系统投入使用前" "" "拆除或者停用临时消防供水设施"
theorem rule_7e20130375a1_28 (f : Key → Fact) :
    evaluate check_7e20130375a1_28 f = .opposed ↔ Opposed check_7e20130375a1_28 f :=
  opposed_iff _ _
example : probes check_7e20130375a1_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十五条（节选）　公众聚集场所在使用、营业期间，不得违反消防安全规定进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工和维修作业。
阶段禁止
-/
def check_7e20130375a1_35 : Clause := .ban "公众聚集场所在使用、营业期间" "" "违反消防安全规定进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工和维修作业"
theorem rule_7e20130375a1_35 (f : Key → Fact) :
    evaluate check_7e20130375a1_35 f = .opposed ↔ Opposed check_7e20130375a1_35 f :=
  opposed_iff _ _
example : probes check_7e20130375a1_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第六条（节选）　未经批准，任何单位和个人不得生产烟草专卖品。
批准或同意等前提
-/
def check_15b5ac0d291c_6 : Clause := .ban "未经批准" "任何单位和个人" "生产烟草专卖品"
theorem rule_15b5ac0d291c_6 (f : Key → Fact) :
    evaluate check_15b5ac0d291c_6 f = .opposed ↔ Opposed check_15b5ac0d291c_6 f :=
  opposed_iff _ _
example : probes check_15b5ac0d291c_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第七条（节选）　未经批准，任何单位和个人不得从事烟草制品批发业务。
批准或同意等前提
-/
def check_15b5ac0d291c_7 : Clause := .ban "未经批准" "任何单位和个人" "从事烟草制品批发业务"
theorem rule_15b5ac0d291c_7 (f : Key → Fact) :
    evaluate check_15b5ac0d291c_7 f = .opposed ↔ Opposed check_15b5ac0d291c_7 f :=
  opposed_iff _ _
example : probes check_15b5ac0d291c_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十五条（节选）　燃气用户交清所欠费用后，燃气经营企业应当在二十四小时内恢复供气。
阶段义务
-/
def check_01e3bef050d1_25 : Clause := .duty "燃气用户交清所欠费用后" "燃气经营企业" "在二十四小时内恢复供气"
theorem rule_01e3bef050d1_25 (f : Key → Fact) :
    evaluate check_01e3bef050d1_25 f = .opposed ↔ Opposed check_01e3bef050d1_25 f :=
  opposed_iff _ _
example : probes check_01e3bef050d1_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第二十八条（节选）　业主代表在参加会议前，应当提前就业主大会会议拟讨论的事项征求其所代表的业主的意见。
阶段义务
-/
def check_a19fcb1ab656_28 : Clause := .duty "业主代表在参加会议前" "" "提前就业主大会会议拟讨论的事项征求其所代表的业主的意见"
theorem rule_a19fcb1ab656_28 (f : Key → Fact) :
    evaluate check_a19fcb1ab656_28 f = .opposed ↔ Opposed check_a19fcb1ab656_28 f :=
  opposed_iff _ _
example : probes check_a19fcb1ab656_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十三条（节选）　相关部门采取应急措施时，物业服务人应当予以协助。
阶段义务
-/
def check_a19fcb1ab656_53 : Clause := .duty "相关部门采取应急措施时" "物业服务人" "予以协助"
theorem rule_a19fcb1ab656_53 (f : Key → Fact) :
    evaluate check_a19fcb1ab656_53 f = .opposed ↔ Opposed check_a19fcb1ab656_53 f :=
  opposed_iff _ _
example : probes check_a19fcb1ab656_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十四条（节选）　维护保养单位接到电梯困人报告后，应当安排维护保养人员在三十分钟内赶到现场实施救援。
阶段义务
-/
def check_67190466cbb5_44 : Clause := .duty "维护保养单位接到电梯困人报告后" "" "安排维护保养人员在三十分钟内赶到现场实施救援"
theorem rule_67190466cbb5_44 (f : Key → Fact) :
    evaluate check_67190466cbb5_44 f = .opposed ↔ Opposed check_67190466cbb5_44 f :=
  opposed_iff _ _
example : probes check_67190466cbb5_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第二十八条（节选）　急危重症患者被送至医疗机构后，急救人员应当及时与接收的医疗机构办理交接手续。
阶段义务
-/
def check_a3808cc90842_28 : Clause := .duty "急危重症患者被送至医疗机构后" "急救人员" "及时与接收的医疗机构办理交接手续"
theorem rule_a3808cc90842_28 (f : Key → Fact) :
    evaluate check_a3808cc90842_28 f = .opposed ↔ Opposed check_a3808cc90842_28 f :=
  opposed_iff _ _
example : probes check_a3808cc90842_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十五条（节选）　发生突发事件时，任何单位和个人应当对急救活动给予协助。
阶段义务
-/
def check_a3808cc90842_35 : Clause := .duty "发生突发事件时" "任何单位和个人" "对急救活动给予协助"
theorem rule_a3808cc90842_35 (f : Key → Fact) :
    evaluate check_a3808cc90842_35 f = .opposed ↔ Opposed check_a3808cc90842_35 f :=
  opposed_iff _ _
example : probes check_a3808cc90842_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
