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

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十三条（节选）　不符合设计标准或者验收不合格的，不得投入使用。
条件禁止
-/
def check_69225fb6b000_13 : Clause := .ban "不符合设计标准或者验收不合格的" "" "投入使用"
theorem rule_69225fb6b000_13 (f : Key → Fact) :
    evaluate check_69225fb6b000_13 f = .opposed ↔ Opposed check_69225fb6b000_13 f :=
  opposed_iff _ _
example : probes check_69225fb6b000_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十四条（节选）　因建设行为损坏水利工程、公共设施等物的，应当承担相应责任。
条件义务
-/
def check_69225fb6b000_14 : Clause := .duty "因建设行为损坏水利工程、公共设施等物的" "" "承担相应责任"
theorem rule_69225fb6b000_14 (f : Key → Fact) :
    evaluate check_69225fb6b000_14 f = .opposed ↔ Opposed check_69225fb6b000_14 f :=
  opposed_iff _ _
example : probes check_69225fb6b000_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十条（节选）　单位和个人使用规划确定用于养殖业的国有水域、滩涂的，应当依法申请领取养殖证。
条件义务
-/
def check_10943c2a2fd2_10 : Clause := .duty "单位和个人使用规划确定用于养殖业的国有水域、滩涂的" "" "依法申请领取养殖证"
theorem rule_10943c2a2fd2_10 (f : Key → Fact) :
    evaluate check_10943c2a2fd2_10 f = .opposed ↔ Opposed check_10943c2a2fd2_10 f :=
  opposed_iff _ _
example : probes check_10943c2a2fd2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十条（节选）　因公共利益确需修改的，应当按法定权限和程序进行修改。
条件义务
-/
def check_fd93cda3a578_10 : Clause := .duty "因公共利益确需修改的" "" "按法定权限和程序进行修改"
theorem rule_fd93cda3a578_10 (f : Key → Fact) :
    evaluate check_fd93cda3a578_10 f = .opposed ↔ Opposed check_fd93cda3a578_10 f :=
  opposed_iff _ _
example : probes check_fd93cda3a578_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十七条（节选）　任何单位或者个人利用三岔湖水域建设水上活动设施、开展水上活动的，应当经相关主管部门依法批准。
条件义务
-/
def check_fd93cda3a578_17 : Clause := .duty "任何单位或者个人利用三岔湖水域建设水上活动设施、开展水上活动的" "" "经相关主管部门依法批准"
theorem rule_fd93cda3a578_17 (f : Key → Fact) :
    evaluate check_fd93cda3a578_17 f = .opposed ↔ Opposed check_fd93cda3a578_17 f :=
  opposed_iff _ _
example : probes check_fd93cda3a578_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十条（节选）　举办者发现专利违法行为的，应当向市市场监管部门举报。
条件义务
-/
def check_44591fc634ca_20 : Clause := .duty "举办者发现专利违法行为的" "" "向市市场监管部门举报"
theorem rule_44591fc634ca_20 (f : Key → Fact) :
    evaluate check_44591fc634ca_20 f = .opposed ↔ Opposed check_44591fc634ca_20 f :=
  opposed_iff _ _
example : probes check_44591fc634ca_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十二条（节选）　没有检验能力的，应当委托具有相应检验能力的产品质量检验机构检验。
条件义务
-/
def check_6c9af649edd1_12 : Clause := .duty "没有检验能力的" "" "委托具有相应检验能力的产品质量检验机构检验"
theorem rule_6c9af649edd1_12 (f : Key → Fact) :
    evaluate check_6c9af649edd1_12 f = .opposed ↔ Opposed check_6c9af649edd1_12 f :=
  opposed_iff _ _
example : probes check_6c9af649edd1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十四条（节选）　提请任免新设、撤销、合并、更名机构国家机关工作人员职务的，应当附相应的批准文件。
条件义务
-/
def check_fd803b1c39d5_14 : Clause := .duty "提请任免新设、撤销、合并、更名机构国家机关工作人员职务的" "" "附相应的批准文件"
theorem rule_fd803b1c39d5_14 (f : Key → Fact) :
    evaluate check_fd803b1c39d5_14 f = .opposed ↔ Opposed check_fd803b1c39d5_14 f :=
  opposed_iff _ _
example : probes check_fd803b1c39d5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二十七条（节选）　不提请审议的，应当向市人大常委会报告并向提案人说明。
条件义务
-/
def check_fd803b1c39d5_27 : Clause := .duty "不提请审议的" "" "向市人大常委会报告并向提案人说明"
theorem rule_fd803b1c39d5_27 (f : Key → Fact) :
    evaluate check_fd803b1c39d5_27 f = .opposed ↔ Opposed check_fd803b1c39d5_27 f :=
  opposed_iff _ _
example : probes check_fd803b1c39d5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十六条（节选）　市场主体申请注销登记的，登记机关、人力资源和社会保障、税务等部门应当同步办理、一次办结。
条件义务
-/
def check_aafa900937ca_16 : Clause := .duty "市场主体申请注销登记的" "登记机关、人力资源和社会保障、税务等部门" "同步办理、一次办结"
theorem rule_aafa900937ca_16 (f : Key → Fact) :
    evaluate check_aafa900937ca_16 f = .opposed ↔ Opposed check_aafa900937ca_16 f :=
  opposed_iff _ _
example : probes check_aafa900937ca_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第五十七条（节选）　依法对涉案财物采取查封、扣押、冻结等强制措施的，不得超权限、超范围、超时限。
条件禁止
-/
def check_aafa900937ca_57 : Clause := .ban "依法对涉案财物采取查封、扣押、冻结等强制措施的" "" "超权限、超范围、超时限"
theorem rule_aafa900937ca_57 (f : Key → Fact) :
    evaluate check_aafa900937ca_57 f = .opposed ↔ Opposed check_aafa900937ca_57 f :=
  opposed_iff _ _
example : probes check_aafa900937ca_57 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十三条（节选）　住房租赁企业出租住房的，应当通过住房租赁管理服务平台办理住房租赁合同网上签约和住房租赁合同备案。
条件义务
-/
def check_5fd4f1b8ea7f_23 : Clause := .duty "住房租赁企业出租住房的" "" "通过住房租赁管理服务平台办理住房租赁合同网上签约和住房租赁合同备案"
theorem rule_5fd4f1b8ea7f_23 (f : Key → Fact) :
    evaluate check_5fd4f1b8ea7f_23 f = .opposed ↔ Opposed check_5fd4f1b8ea7f_23 f :=
  opposed_iff _ _
example : probes check_5fd4f1b8ea7f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十八条（节选）　市和县（市、区）人民政府住建、市场监管等部门要求网络平台经营者提供有关住房租赁数据的，网络平台经营者应当配合。
条件义务
-/
def check_5fd4f1b8ea7f_28 : Clause := .duty "市和县（市、区）人民政府住建、市场监管等部门要求网络平台经营者提供有关住房租赁数据的" "网络平台经营者" "配合"
theorem rule_5fd4f1b8ea7f_28 (f : Key → Fact) :
    evaluate check_5fd4f1b8ea7f_28 f = .opposed ↔ Opposed check_5fd4f1b8ea7f_28 f :=
  opposed_iff _ _
example : probes check_5fd4f1b8ea7f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十八条（节选）　场地设施管理单位应当公开向社会开放的办法，并对未成年人、老年人、残疾人等实行优惠。
并列义务
-/
def check_96e70077625b_48 : Clause := .both "场地设施管理单位" "公开向社会开放的办法" "对未成年人、老年人、残疾人等实行优惠"
theorem rule_96e70077625b_48 (f : Key → Fact) :
    evaluate check_96e70077625b_48 f = .opposed ↔ Opposed check_96e70077625b_48 f :=
  opposed_iff _ _
example : probes check_96e70077625b_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十五条（节选）　供水工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_2b41c3236617_15 : Clause := .ban "供水工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_2b41c3236617_15 (f : Key → Fact) :
    evaluate check_2b41c3236617_15 f = .opposed ↔ Opposed check_2b41c3236617_15 f :=
  opposed_iff _ _
example : probes check_2b41c3236617_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十四条（节选）　市和县（市、区）人民政府及其相关部门应当对律师、律师事务所参与公益法律服务依法依规予以支持，并对成本税前抵扣等提供政策辅导。
并列义务
-/
def check_ec88b77a0d40_14 : Clause := .both "市和县（市、区）人民政府及其相关部门" "对律师、律师事务所参与公益法律服务依法依规予以支持" "对成本税前抵扣等提供政策辅导"
theorem rule_ec88b77a0d40_14 (f : Key → Fact) :
    evaluate check_ec88b77a0d40_14 f = .opposed ↔ Opposed check_ec88b77a0d40_14 f :=
  opposed_iff _ _
example : probes check_ec88b77a0d40_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十五条（节选）　因改建、扩建、修缮等特殊情况确需暂停使用的，应当采取增加移动厕所等临时过渡措施。
条件义务
-/
def check_a88d2e34a41d_25 : Clause := .duty "因改建、扩建、修缮等特殊情况确需暂停使用的" "" "采取增加移动厕所等临时过渡措施"
theorem rule_a88d2e34a41d_25 (f : Key → Fact) :
    evaluate check_a88d2e34a41d_25 f = .opposed ↔ Opposed check_a88d2e34a41d_25 f :=
  opposed_iff _ _
example : probes check_a88d2e34a41d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十一条（节选）　在公园内进行工程施工的，不得影响游人安全。
条件禁止
-/
def check_150ddaea0c1c_21 : Clause := .ban "在公园内进行工程施工的" "" "影响游人安全"
theorem rule_150ddaea0c1c_21 (f : Key → Fact) :
    evaluate check_150ddaea0c1c_21 f = .opposed ↔ Opposed check_150ddaea0c1c_21 f :=
  opposed_iff _ _
example : probes check_150ddaea0c1c_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第七条（节选）　市人民代表大会常务委员会应当进行审议，并将审议意见交由市人民政府研究处理。
并列义务
-/
def check_4c9598dcd48e_7 : Clause := .both "市人民代表大会常务委员会" "进行审议" "将审议意见交由市人民政府研究处理"
theorem rule_4c9598dcd48e_7 (f : Key → Fact) :
    evaluate check_4c9598dcd48e_7 f = .opposed ↔ Opposed check_4c9598dcd48e_7 f :=
  opposed_iff _ _
example : probes check_4c9598dcd48e_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十条（节选）　超过半数以上的听证代表不同意修改的，应当终止规划修改。
条件义务
-/
def check_4c9598dcd48e_10 : Clause := .duty "超过半数以上的听证代表不同意修改的" "" "终止规划修改"
theorem rule_4c9598dcd48e_10 (f : Key → Fact) :
    evaluate check_4c9598dcd48e_10 f = .opposed ↔ Opposed check_4c9598dcd48e_10 f :=
  opposed_iff _ _
example : probes check_4c9598dcd48e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十七条（节选）　生产、经营活动产生的污水收集处理后未达到《地表水环境质量标准》（GB3838-2002）中Ⅳ类标准的，不得排入兴隆湖区域。
条件禁止
-/
def check_4c9598dcd48e_17 : Clause := .ban "生产、经营活动产生的污水收集处理后未达到《地表水环境质量标准》（GB3838-2002）中Ⅳ类标准的" "" "排入兴隆湖区域"
theorem rule_4c9598dcd48e_17 (f : Key → Fact) :
    evaluate check_4c9598dcd48e_17 f = .opposed ↔ Opposed check_4c9598dcd48e_17 f :=
  opposed_iff _ _
example : probes check_4c9598dcd48e_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十五条（节选）　相关主管部门应当及时受理举报、依法处理，并将处理结果告知举报人。
并列义务
-/
def check_4c9598dcd48e_25 : Clause := .both "相关主管部门" "及时受理举报、依法处理" "将处理结果告知举报人"
theorem rule_4c9598dcd48e_25 (f : Key → Fact) :
    evaluate check_4c9598dcd48e_25 f = .opposed ↔ Opposed check_4c9598dcd48e_25 f :=
  opposed_iff _ _
example : probes check_4c9598dcd48e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十条（节选）　物业服务人应当协助市和县（市、区）人民政府公安机关收集物业服务区域养犬信息，并履行安全防范责任。
并列义务
-/
def check_ee8c05b55d4d_10 : Clause := .both "物业服务人" "协助市和县（市、区）人民政府公安机关收集物业服务区域养犬信息" "履行安全防范责任"
theorem rule_ee8c05b55d4d_10 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_10 f = .opposed ↔ Opposed check_ee8c05b55d4d_10 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十条（节选）　携犬人不听从劝阻或者违规进入的，管理者或者经营者应当通过12345政务服务热线等方式向市和县（市、区）人民政府城市管理等部门报告。
条件义务
-/
def check_ee8c05b55d4d_30 : Clause := .duty "携犬人不听从劝阻或者违规进入的" "管理者或者经营者" "通过12345政务服务热线等方式向市和县（市、区）人民政府城市管理等部门报告"
theorem rule_ee8c05b55d4d_30 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_30 f = .opposed ↔ Opposed check_ee8c05b55d4d_30 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十六条（节选）　非限养区内饲养危险犬只的，应当拴养、圈养并在显著位置张贴警示标志。
条件义务
-/
def check_ee8c05b55d4d_36 : Clause := .duty "非限养区内饲养危险犬只的" "" "拴养、圈养并在显著位置张贴警示标志"
theorem rule_ee8c05b55d4d_36 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_36 f = .opposed ↔ Opposed check_ee8c05b55d4d_36 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十七条（节选）　因就医等特殊原因确需临时进入限养区的，应当采取束犬绳并戴犬嘴套或者装入犬笼的防护措施。
条件义务
-/
def check_ee8c05b55d4d_37 : Clause := .duty "因就医等特殊原因确需临时进入限养区的" "" "采取束犬绳并戴犬嘴套或者装入犬笼的防护措施"
theorem rule_ee8c05b55d4d_37 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_37 f = .opposed ↔ Opposed check_ee8c05b55d4d_37 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十九条（节选）　饲养犬只造成他人损害的，养犬人或者管理人应当依法承担法律责任。
条件义务
-/
def check_ee8c05b55d4d_39 : Clause := .duty "饲养犬只造成他人损害的" "养犬人或者管理人" "依法承担法律责任"
theorem rule_ee8c05b55d4d_39 (f : Key → Fact) :
    evaluate check_ee8c05b55d4d_39 f = .opposed ↔ Opposed check_ee8c05b55d4d_39 f :=
  opposed_iff _ _
example : probes check_ee8c05b55d4d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第二十八条（节选）　原备案民政部门应当督促养老机构落实安置方案，并为其妥善安置老年人提供帮助。
并列义务
-/
def check_f429f881d0e9_28 : Clause := .both "原备案民政部门" "督促养老机构落实安置方案" "为其妥善安置老年人提供帮助"
theorem rule_f429f881d0e9_28 (f : Key → Fact) :
    evaluate check_f429f881d0e9_28 f = .opposed ↔ Opposed check_f429f881d0e9_28 f :=
  opposed_iff _ _
example : probes check_f429f881d0e9_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第二十九条（节选）　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，并按照不同护理等级配备相应的护理员。
并列义务
-/
def check_f429f881d0e9_29 : Clause := .both "养老机构" "配备与服务、运营相适应的管理人员和专业技术人员" "按照不同护理等级配备相应的护理员"
theorem rule_f429f881d0e9_29 (f : Key → Fact) :
    evaluate check_f429f881d0e9_29 f = .opposed ↔ Opposed check_f429f881d0e9_29 f :=
  opposed_iff _ _
example : probes check_f429f881d0e9_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十三条（节选）　实施异地保护的，建设单位应当按照基本建设程序的规定办理相关手续。
条件义务
-/
def check_25e98c4a04dc_23 : Clause := .duty "实施异地保护的" "建设单位" "按照基本建设程序的规定办理相关手续"
theorem rule_25e98c4a04dc_23 (f : Key → Fact) :
    evaluate check_25e98c4a04dc_23 f = .opposed ↔ Opposed check_25e98c4a04dc_23 f :=
  opposed_iff _ _
example : probes check_25e98c4a04dc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十四条（节选）　确需建造附属设施的，应当符合历史建筑保护图则的要求并履行报批手续。
条件义务
-/
def check_25e98c4a04dc_24 : Clause := .duty "确需建造附属设施的" "" "符合历史建筑保护图则的要求并履行报批手续"
theorem rule_25e98c4a04dc_24 (f : Key → Fact) :
    evaluate check_25e98c4a04dc_24 f = .opposed ↔ Opposed check_25e98c4a04dc_24 f :=
  opposed_iff _ _
example : probes check_25e98c4a04dc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十九条（节选）　保护责任人不具备保护能力的，市、区（市）县人民政府应当采取措施进行保护。
条件义务
-/
def check_25e98c4a04dc_29 : Clause := .duty "保护责任人不具备保护能力的" "市、区（市）县人民政府" "采取措施进行保护"
theorem rule_25e98c4a04dc_29 (f : Key → Fact) :
    evaluate check_25e98c4a04dc_29 f = .opposed ↔ Opposed check_25e98c4a04dc_29 f :=
  opposed_iff _ _
example : probes check_25e98c4a04dc_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十条（节选）　因国家安全、重大工程、自然灾害、行政区划调整等原因撤销或者合并需要调整保护名录的，应当经市人民政府批准。
条件义务
-/
def check_9df9ff1376d5_10 : Clause := .duty "因国家安全、重大工程、自然灾害、行政区划调整等原因撤销或者合并需要调整保护名录的" "" "经市人民政府批准"
theorem rule_9df9ff1376d5_10 (f : Key → Fact) :
    evaluate check_9df9ff1376d5_10 f = .opposed ↔ Opposed check_9df9ff1376d5_10 f :=
  opposed_iff _ _
example : probes check_9df9ff1376d5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十五条（节选）　确定为预先保护对象的，应当通报市住建主管部门。
条件义务
-/
def check_9df9ff1376d5_15 : Clause := .duty "确定为预先保护对象的" "" "通报市住建主管部门"
theorem rule_9df9ff1376d5_15 (f : Key → Fact) :
    evaluate check_9df9ff1376d5_15 f = .opposed ↔ Opposed check_9df9ff1376d5_15 f :=
  opposed_iff _ _
example : probes check_9df9ff1376d5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二十四条（节选）　拆除、迁建建（构）筑物或者其他设施的，应当报有关主管部门批准。
条件义务
-/
def check_9df9ff1376d5_24 : Clause := .duty "拆除、迁建建（构）筑物或者其他设施的" "" "报有关主管部门批准"
theorem rule_9df9ff1376d5_24 (f : Key → Fact) :
    evaluate check_9df9ff1376d5_24 f = .opposed ↔ Opposed check_9df9ff1376d5_24 f :=
  opposed_iff _ _
example : probes check_9df9ff1376d5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二十二条（节选）　古树名木主管部门应当设置古树名木保护牌，并根据古树名木生长需要设置保护设施。
并列义务
-/
def check_986f4c53a5f9_22 : Clause := .both "古树名木主管部门" "设置古树名木保护牌" "根据古树名木生长需要设置保护设施"
theorem rule_986f4c53a5f9_22 (f : Key → Fact) :
    evaluate check_986f4c53a5f9_22 f = .opposed ↔ Opposed check_986f4c53a5f9_22 f :=
  opposed_iff _ _
example : probes check_986f4c53a5f9_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十四条（节选）　城市高架桥、立交桥、人行天桥和涵洞等市政公用设施适宜垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_09c8087cfe6e_14 : Clause := .duty "城市高架桥、立交桥、人行天桥和涵洞等市政公用设施适宜垂直绿化的" "" "实施垂直绿化"
theorem rule_09c8087cfe6e_14 (f : Key → Fact) :
    evaluate check_09c8087cfe6e_14 f = .opposed ↔ Opposed check_09c8087cfe6e_14 f :=
  opposed_iff _ _
example : probes check_09c8087cfe6e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十三条（节选）　乔木、灌木、花、草等植物受损或者毁坏的，应当及时修复、补种或者更换。
条件义务
-/
def check_09c8087cfe6e_23 : Clause := .duty "乔木、灌木、花、草等植物受损或者毁坏的" "" "及时修复、补种或者更换"
theorem rule_09c8087cfe6e_23 (f : Key → Fact) :
    evaluate check_09c8087cfe6e_23 f = .opposed ↔ Opposed check_09c8087cfe6e_23 f :=
  opposed_iff _ _
example : probes check_09c8087cfe6e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十九条（节选）　开发利用地下空间的，不得影响地表建筑物、构筑物使用安全和农作物生长。
条件禁止
-/
def check_0b453f2f8185_19 : Clause := .ban "开发利用地下空间的" "" "影响地表建筑物、构筑物使用安全和农作物生长"
theorem rule_0b453f2f8185_19 (f : Key → Fact) :
    evaluate check_0b453f2f8185_19 f = .opposed ↔ Opposed check_0b453f2f8185_19 f :=
  opposed_iff _ _
example : probes check_0b453f2f8185_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十条（节选）　规划和自然资源、住建主管部门应当依法核定地下空间规划条件、建设条件，并将其纳入地下空间土地出让方案一并公告。
并列义务
-/
def check_0b453f2f8185_20 : Clause := .both "规划和自然资源、住建主管部门" "依法核定地下空间规划条件、建设条件" "将其纳入地下空间土地出让方案一并公告"
theorem rule_0b453f2f8185_20 (f : Key → Fact) :
    evaluate check_0b453f2f8185_20 f = .opposed ↔ Opposed check_0b453f2f8185_20 f :=
  opposed_iff _ _
example : probes check_0b453f2f8185_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十八条（节选）　建设地下管线工程的，建设单位应当委托具有相应资质的测绘单位开展地下管线测量。
条件义务
-/
def check_0b453f2f8185_28 : Clause := .duty "建设地下管线工程的" "建设单位" "委托具有相应资质的测绘单位开展地下管线测量"
theorem rule_0b453f2f8185_28 (f : Key → Fact) :
    evaluate check_0b453f2f8185_28 f = .opposed ↔ Opposed check_0b453f2f8185_28 f :=
  opposed_iff _ _
example : probes check_0b453f2f8185_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第二十条（节选）　需要移动或者拆除地名标志的，应当征得公安机关等地名标志设置管理部门的同意。
条件义务
-/
def check_9d4a7a2729ee_20 : Clause := .duty "需要移动或者拆除地名标志的" "" "征得公安机关等地名标志设置管理部门的同意"
theorem rule_9d4a7a2729ee_20 (f : Key → Fact) :
    evaluate check_9d4a7a2729ee_20 f = .opposed ↔ Opposed check_9d4a7a2729ee_20 f :=
  opposed_iff _ _
example : probes check_9d4a7a2729ee_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第二十八条（节选）　未被恢复启用的，应当采取挂牌立碑等措施加以保护。
条件义务
-/
def check_9d4a7a2729ee_28 : Clause := .duty "未被恢复启用的" "" "采取挂牌立碑等措施加以保护"
theorem rule_9d4a7a2729ee_28 (f : Key → Fact) :
    evaluate check_9d4a7a2729ee_28 f = .opposed ↔ Opposed check_9d4a7a2729ee_28 f :=
  opposed_iff _ _
example : probes check_9d4a7a2729ee_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五条（节选）　本市法规与其后颁布的上位法相抵触的，市人民代表大会及其常务委员会应当及时予以修改或者废止。
条件义务
-/
def check_13842227fe27_5 : Clause := .duty "本市法规与其后颁布的上位法相抵触的" "市人民代表大会及其常务委员会" "及时予以修改或者废止"
theorem rule_13842227fe27_5 (f : Key → Fact) :
    evaluate check_13842227fe27_5 f = .opposed ↔ Opposed check_13842227fe27_5 f :=
  opposed_iff _ _
example : probes check_13842227fe27_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十条（节选）　市人民政府法制工作部门应当加强协调指导，并对法规草案内容进行全面审查。
并列义务
-/
def check_13842227fe27_20 : Clause := .both "市人民政府法制工作部门" "加强协调指导" "对法规草案内容进行全面审查"
theorem rule_13842227fe27_20 (f : Key → Fact) :
    evaluate check_13842227fe27_20 f = .opposed ↔ Opposed check_13842227fe27_20 f :=
  opposed_iff _ _
example : probes check_13842227fe27_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十八条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_13842227fe27_28 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_13842227fe27_28 (f : Key → Fact) :
    evaluate check_13842227fe27_28 f = .opposed ↔ Opposed check_13842227fe27_28 f :=
  opposed_iff _ _
example : probes check_13842227fe27_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_13842227fe27_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_13842227fe27_37 (f : Key → Fact) :
    evaluate check_13842227fe27_37 f = .opposed ↔ Opposed check_13842227fe27_37 f :=
  opposed_iff _ _
example : probes check_13842227fe27_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十三条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_13842227fe27_43 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_13842227fe27_43 (f : Key → Fact) :
    evaluate check_13842227fe27_43 f = .opposed ↔ Opposed check_13842227fe27_43 f :=
  opposed_iff _ _
example : probes check_13842227fe27_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七十三条（节选）　法规实施满一年的，市人民政府及其有关法规实施部门应当向常务委员会报告法规实施情况。
条件义务
-/
def check_13842227fe27_73 : Clause := .duty "法规实施满一年的" "市人民政府及其有关法规实施部门" "向常务委员会报告法规实施情况"
theorem rule_13842227fe27_73 (f : Key → Fact) :
    evaluate check_13842227fe27_73 f = .opposed ↔ Opposed check_13842227fe27_73 f :=
  opposed_iff _ _
example : probes check_13842227fe27_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七十四条（节选）　市人民政府未能按时制定规章和其他配套实施的规范性文件的，应当及时向常务委员会报告。
条件义务
-/
def check_13842227fe27_74 : Clause := .duty "市人民政府未能按时制定规章和其他配套实施的规范性文件的" "" "及时向常务委员会报告"
theorem rule_13842227fe27_74 (f : Key → Fact) :
    evaluate check_13842227fe27_74 f = .opposed ↔ Opposed check_13842227fe27_74 f :=
  opposed_iff _ _
example : probes check_13842227fe27_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十九条（节选）　对含有居住区公共配套设施的建设用地进行规划修改的，应当优先保证落实公共配套设施建设用地。
条件义务
-/
def check_e8fa2328d344_29 : Clause := .duty "对含有居住区公共配套设施的建设用地进行规划修改的" "" "优先保证落实公共配套设施建设用地"
theorem rule_e8fa2328d344_29 (f : Key → Fact) :
    evaluate check_e8fa2328d344_29 f = .opposed ↔ Opposed check_e8fa2328d344_29 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十八条（节选）　规划条件确需变更的，应当向城乡规划主管部门提出申请。
条件义务
-/
def check_e8fa2328d344_48 : Clause := .duty "规划条件确需变更的" "" "向城乡规划主管部门提出申请"
theorem rule_e8fa2328d344_48 (f : Key → Fact) :
    evaluate check_e8fa2328d344_48 f = .opposed ↔ Opposed check_e8fa2328d344_48 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十条（节选）　规划许可依据的批准文件被撤销、撤回或者吊销的，城乡规划主管部门应当注销相应的规划许可。
条件义务
-/
def check_e8fa2328d344_50 : Clause := .duty "规划许可依据的批准文件被撤销、撤回或者吊销的" "城乡规划主管部门" "注销相应的规划许可"
theorem rule_e8fa2328d344_50 (f : Key → Fact) :
    evaluate check_e8fa2328d344_50 f = .opposed ↔ Opposed check_e8fa2328d344_50 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十三条（节选）　在城市、镇（乡）规划区内因公益事业、基础设施配套、规划实施等需要进行临时建设的，建设单位或者个人应当向城乡规划主管部门申请核发临时建设工程规划许可证。
条件义务
-/
def check_e8fa2328d344_53 : Clause := .duty "在城市、镇（乡）规划区内因公益事业、基础设施配套、规划实施等需要进行临时建设的" "建设单位或者个人" "向城乡规划主管部门申请核发临时建设工程规划许可证"
theorem rule_e8fa2328d344_53 (f : Key → Fact) :
    evaluate check_e8fa2328d344_53 f = .opposed ↔ Opposed check_e8fa2328d344_53 f :=
  opposed_iff _ _
example : probes check_e8fa2328d344_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第四十五条（节选）　两个以上城市公共交通主管部门因管辖权发生争议的，应当协商解决。
条件义务
-/
def check_dcffcea8d02f_45 : Clause := .duty "两个以上城市公共交通主管部门因管辖权发生争议的" "" "协商解决"
theorem rule_dcffcea8d02f_45 (f : Key → Fact) :
    evaluate check_dcffcea8d02f_45 f = .opposed ↔ Opposed check_dcffcea8d02f_45 f :=
  opposed_iff _ _
example : probes check_dcffcea8d02f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十四条（节选）　被扣押的运营车辆属于拼装车或者达到报废标准的，城市公共交通主管部门应当移送公安机关交通管理部门处理。
条件义务
-/
def check_dcffcea8d02f_54 : Clause := .duty "被扣押的运营车辆属于拼装车或者达到报废标准的" "城市公共交通主管部门" "移送公安机关交通管理部门处理"
theorem rule_dcffcea8d02f_54 (f : Key → Fact) :
    evaluate check_dcffcea8d02f_54 f = .opposed ↔ Opposed check_dcffcea8d02f_54 f :=
  opposed_iff _ _
example : probes check_dcffcea8d02f_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十八条（节选）　规划主管部门应当明确滨水建设项目高度控制要求，并纳入控制性详细规划。
并列义务
-/
def check_9bd4cf5abcf3_28 : Clause := .both "规划主管部门" "明确滨水建设项目高度控制要求" "纳入控制性详细规划"
theorem rule_9bd4cf5abcf3_28 (f : Key → Fact) :
    evaluate check_9bd4cf5abcf3_28 f = .opposed ↔ Opposed check_9bd4cf5abcf3_28 f :=
  opposed_iff _ _
example : probes check_9bd4cf5abcf3_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十二条（节选）　临街建筑设置防护栏、空调机位等附属设施的，不得影响建筑整体景观风貌。
条件禁止
-/
def check_9bd4cf5abcf3_42 : Clause := .ban "临街建筑设置防护栏、空调机位等附属设施的" "" "影响建筑整体景观风貌"
theorem rule_9bd4cf5abcf3_42 (f : Key → Fact) :
    evaluate check_9bd4cf5abcf3_42 f = .opposed ↔ Opposed check_9bd4cf5abcf3_42 f :=
  opposed_iff _ _
example : probes check_9bd4cf5abcf3_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十一条（节选）　传统风貌建筑的建筑构件因倒危、损毁需要更换、修复的，应当保持原有风貌特色。
条件义务
-/
def check_9bd4cf5abcf3_51 : Clause := .duty "传统风貌建筑的建筑构件因倒危、损毁需要更换、修复的" "" "保持原有风貌特色"
theorem rule_9bd4cf5abcf3_51 (f : Key → Fact) :
    evaluate check_9bd4cf5abcf3_51 f = .opposed ↔ Opposed check_9bd4cf5abcf3_51 f :=
  opposed_iff _ _
example : probes check_9bd4cf5abcf3_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十九条（节选）　城市更新项目涉及土地供应的，应当依法采取公开招标、拍卖、挂牌、协议出让以及划拨等方式进行。
条件义务
-/
def check_8b551e7085db_29 : Clause := .duty "城市更新项目涉及土地供应的" "" "依法采取公开招标、拍卖、挂牌、协议出让以及划拨等方式进行"
theorem rule_8b551e7085db_29 (f : Key → Fact) :
    evaluate check_8b551e7085db_29 f = .opposed ↔ Opposed check_8b551e7085db_29 f :=
  opposed_iff _ _
example : probes check_8b551e7085db_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十四条（节选）　城市更新的区域或者建筑的防火间距、消防车通道、消防救援场地等不符合现行标准和规范的，应当将所涉及的消防问题解决方案纳入片区策划方案。
条件义务
-/
def check_8b551e7085db_34 : Clause := .duty "城市更新的区域或者建筑的防火间距、消防车通道、消防救援场地等不符合现行标准和规范的" "" "将所涉及的消防问题解决方案纳入片区策划方案"
theorem rule_8b551e7085db_34 (f : Key → Fact) :
    evaluate check_8b551e7085db_34 f = .opposed ↔ Opposed check_8b551e7085db_34 f :=
  opposed_iff _ _
example : probes check_8b551e7085db_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二十三条（节选）　出现图案、文字、灯光显示不全和灯具损坏的，应当及时予以修复、更换。
条件义务
-/
def check_3c7f56a488ab_23 : Clause := .duty "出现图案、文字、灯光显示不全和灯具损坏的" "" "及时予以修复、更换"
theorem rule_3c7f56a488ab_23 (f : Key → Fact) :
    evaluate check_3c7f56a488ab_23 f = .opposed ↔ Opposed check_3c7f56a488ab_23 f :=
  opposed_iff _ _
example : probes check_3c7f56a488ab_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第七条（节选）　城市管理综合行政执法部门应当建立违法行为投诉、举报受理制度，并向社会公布全市统一的举报电话及其他联系方式。
并列义务
-/
def check_0828bd8d83dc_7 : Clause := .both "城市管理综合行政执法部门" "建立违法行为投诉、举报受理制度" "向社会公布全市统一的举报电话及其他联系方式"
theorem rule_0828bd8d83dc_7 (f : Key → Fact) :
    evaluate check_0828bd8d83dc_7 f = .opposed ↔ Opposed check_0828bd8d83dc_7 f :=
  opposed_iff _ _
example : probes check_0828bd8d83dc_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十条（节选）　城市管理综合行政执法部门集中行使原由其他部门行使的行政处罚权及采取相关行政强制措施的，应当与其他部门建立权责明确的协作机制。
条件义务
-/
def check_0828bd8d83dc_10 : Clause := .duty "城市管理综合行政执法部门集中行使原由其他部门行使的行政处罚权及采取相关行政强制措施的" "" "与其他部门建立权责明确的协作机制"
theorem rule_0828bd8d83dc_10 (f : Key → Fact) :
    evaluate check_0828bd8d83dc_10 f = .opposed ↔ Opposed check_0828bd8d83dc_10 f :=
  opposed_iff _ _
example : probes check_0828bd8d83dc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十八条（节选）　当事人提出的事实、理由或者证据成立的，城市管理综合行政执法部门应当采纳。
条件义务
-/
def check_0828bd8d83dc_18 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "城市管理综合行政执法部门" "采纳"
theorem rule_0828bd8d83dc_18 (f : Key → Fact) :
    evaluate check_0828bd8d83dc_18 f = .opposed ↔ Opposed check_0828bd8d83dc_18 f :=
  opposed_iff _ _
example : probes check_0828bd8d83dc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第四十四条（节选）　接到申诉、检举的部门应当按照法定权限及时核实处理，并及时反馈处理意见。
并列义务
-/
def check_0828bd8d83dc_44 : Clause := .both "接到申诉、检举的部门" "按照法定权限及时核实处理" "及时反馈处理意见"
theorem rule_0828bd8d83dc_44 (f : Key → Fact) :
    evaluate check_0828bd8d83dc_44 f = .opposed ↔ Opposed check_0828bd8d83dc_44 f :=
  opposed_iff _ _
example : probes check_0828bd8d83dc_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十条（节选）　确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_41d7b33bcc53_10 : Clause := .duty "确需变更的" "" "按照原审批程序报批"
theorem rule_41d7b33bcc53_10 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_10 f = .opposed ↔ Opposed check_41d7b33bcc53_10 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十四条（节选）　造成损失的，应当给予赔偿。
条件义务
-/
def check_41d7b33bcc53_14 : Clause := .duty "造成损失的" "" "给予赔偿"
theorem rule_41d7b33bcc53_14 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_14 f = .opposed ↔ Opposed check_41d7b33bcc53_14 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十九条（节选）　城市轨道交通建设需要使用供电、供水、排水、供热、供气、通信管线和人防工程及其他建筑物、构筑物等工程档案资料的，产权单位、档案管理机构和相关部门应当如实及时提供和配合。
条件义务
-/
def check_41d7b33bcc53_19 : Clause := .duty "城市轨道交通建设需要使用供电、供水、排水、供热、供气、通信管线和人防工程及其他建筑物、构筑物等工程档案资料的" "产权单位、档案管理机构和相关部门" "如实及时提供和配合"
theorem rule_41d7b33bcc53_19 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_19 f = .opposed ↔ Opposed check_41d7b33bcc53_19 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十八条（节选）　在城市轨道交通网络范围内开展信息收集、数据交互工作的，应当符合数据安全管理有关规定。
条件义务
-/
def check_41d7b33bcc53_38 : Clause := .duty "在城市轨道交通网络范围内开展信息收集、数据交互工作的" "" "符合数据安全管理有关规定"
theorem rule_41d7b33bcc53_38 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_38 f = .opposed ↔ Opposed check_41d7b33bcc53_38 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十八条（节选）　暂时无法恢复运行的，城市轨道交通运营单位应当组织乘客疏散和换乘。
条件义务
-/
def check_41d7b33bcc53_48 : Clause := .duty "暂时无法恢复运行的" "城市轨道交通运营单位" "组织乘客疏散和换乘"
theorem rule_41d7b33bcc53_48 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_48 f = .opposed ↔ Opposed check_41d7b33bcc53_48 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十九条（节选）　因节假日、大型群众活动等原因造成城市轨道交通客流量上升的，城市轨道交通运营单位应当及时增加运力。
条件义务
-/
def check_41d7b33bcc53_49 : Clause := .duty "因节假日、大型群众活动等原因造成城市轨道交通客流量上升的" "城市轨道交通运营单位" "及时增加运力"
theorem rule_41d7b33bcc53_49 (f : Key → Fact) :
    evaluate check_41d7b33bcc53_49 f = .opposed ↔ Opposed check_41d7b33bcc53_49 f :=
  opposed_iff _ _
example : probes check_41d7b33bcc53_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十一条（节选）　排水主管部门应当会同规划和自然资源主管部门对城镇排水与污水处理、再生水利用等专项规划的实施情况进行评估，并根据评估结果及时按照规定对相关规划予以修改。
并列义务
-/
def check_c61c57343173_11 : Clause := .both "排水主管部门" "会同规划和自然资源主管部门对城镇排水与污水处理、再生水利用等专项规划的实施情况进行评估" "根据评估结果及时按照规定对相关规划予以修改"
theorem rule_c61c57343173_11 (f : Key → Fact) :
    evaluate check_c61c57343173_11 f = .opposed ↔ Opposed check_c61c57343173_11 f :=
  opposed_iff _ _
example : probes check_c61c57343173_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十八条（节选）　竣工资料和设施符合管理移交要求的，排水主管部门应当接收。
条件义务
-/
def check_c61c57343173_18 : Clause := .duty "竣工资料和设施符合管理移交要求的" "排水主管部门" "接收"
theorem rule_c61c57343173_18 (f : Key → Fact) :
    evaluate check_c61c57343173_18 f = .opposed ↔ Opposed check_c61c57343173_18 f :=
  opposed_iff _ _
example : probes check_c61c57343173_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十九条（节选）　施工单位应当严格按照商定的实施方案进行施工操作，并接受排水设施运行维护单位的监督。
并列义务
-/
def check_c61c57343173_19 : Clause := .both "施工单位" "严格按照商定的实施方案进行施工操作" "接受排水设施运行维护单位的监督"
theorem rule_c61c57343173_19 (f : Key → Fact) :
    evaluate check_c61c57343173_19 f = .opposed ↔ Opposed check_c61c57343173_19 f :=
  opposed_iff _ _
example : probes check_c61c57343173_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十三条（节选）　从事工业、建筑、餐饮、医疗等活动的单位和个人（以下称排水户）向城镇排水设施排放污水的，应当依法向排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证）。
条件义务
-/
def check_c61c57343173_23 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的单位和个人（以下称排水户）向城镇排水设施排放污水的" "" "依法向排水主管部门申请领取污水排入排水管网许可证（以下称排水许可证）"
theorem rule_c61c57343173_23 (f : Key → Fact) :
    evaluate check_c61c57343173_23 f = .opposed ↔ Opposed check_c61c57343173_23 f :=
  opposed_iff _ _
example : probes check_c61c57343173_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十四条（节选）　生态环境主管部门通过现场检查监测、遥感监测、摄像拍照等方式发现机动车排放检验不合格、排放黑烟或者其他明显可视污染物等违法行为的，应当及时将相关监测数据资料移送公安机关交通管理部门依法处理。
条件义务
-/
def check_e5d34c41c2db_24 : Clause := .duty "生态环境主管部门通过现场检查监测、遥感监测、摄像拍照等方式发现机动车排放检验不合格、排放黑烟或者其他明显可视污染物等违法行为的" "" "及时将相关监测数据资料移送公安机关交通管理部门依法处理"
theorem rule_e5d34c41c2db_24 (f : Key → Fact) :
    evaluate check_e5d34c41c2db_24 f = .opposed ↔ Opposed check_e5d34c41c2db_24 f :=
  opposed_iff _ _
example : probes check_e5d34c41c2db_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十三条（节选）　已建成但不符合环境治理要求的，应当按照市人民政府的规定限期关闭。
条件义务
-/
def check_e5d34c41c2db_33 : Clause := .duty "已建成但不符合环境治理要求的" "" "按照市人民政府的规定限期关闭"
theorem rule_e5d34c41c2db_33 (f : Key → Fact) :
    evaluate check_e5d34c41c2db_33 f = .opposed ↔ Opposed check_e5d34c41c2db_33 f :=
  opposed_iff _ _
example : probes check_e5d34c41c2db_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十五条（节选）　从事产生油烟污染的餐饮服务活动的，应当避免对居住、医疗卫生、文化教育、科研、行政办公等环境敏感区的影响。
条件义务
-/
def check_e5d34c41c2db_35 : Clause := .duty "从事产生油烟污染的餐饮服务活动的" "" "避免对居住、医疗卫生、文化教育、科研、行政办公等环境敏感区的影响"
theorem rule_e5d34c41c2db_35 (f : Key → Fact) :
    evaluate check_e5d34c41c2db_35 f = .opposed ↔ Opposed check_e5d34c41c2db_35 f :=
  opposed_iff _ _
example : probes check_e5d34c41c2db_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第三十二条（节选）　对劝阻无效的，应当及时向公安机关报案。
条件义务
-/
def check_02a158a1f9fd_32 : Clause := .duty "对劝阻无效的" "" "及时向公安机关报案"
theorem rule_02a158a1f9fd_32 (f : Key → Fact) :
    evaluate check_02a158a1f9fd_32 f = .opposed ↔ Opposed check_02a158a1f9fd_32 f :=
  opposed_iff _ _
example : probes check_02a158a1f9fd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十条（节选）　宗教活动场所在场所内举办大型宗教活动的，应当在三十日前报其登记的人民政府宗教事务部门批准。
条件义务
-/
def check_6703b884312d_10 : Clause := .duty "宗教活动场所在场所内举办大型宗教活动的" "" "在三十日前报其登记的人民政府宗教事务部门批准"
theorem rule_6703b884312d_10 (f : Key → Fact) :
    evaluate check_6703b884312d_10 f = .opposed ↔ Opposed check_6703b884312d_10 f :=
  opposed_iff _ _
example : probes check_6703b884312d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第二条（节选）　在成都市行政区域范围内举行集会、游行、示威的，应当遵守本办法。
条件义务
-/
def check_d86a13c6cdcb_2 : Clause := .duty "在成都市行政区域范围内举行集会、游行、示威的" "" "遵守本办法"
theorem rule_d86a13c6cdcb_2 (f : Key → Fact) :
    evaluate check_d86a13c6cdcb_2 f = .opposed ↔ Opposed check_d86a13c6cdcb_2 f :=
  opposed_iff _ _
example : probes check_d86a13c6cdcb_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第三十六条（节选）　巡游车开展预约服务的，应当遵守巡游车经营范围、价格管理等有关规定。
条件义务
-/
def check_113683b3c590_36 : Clause := .duty "巡游车开展预约服务的" "" "遵守巡游车经营范围、价格管理等有关规定"
theorem rule_113683b3c590_36 (f : Key → Fact) :
    evaluate check_113683b3c590_36 f = .opposed ↔ Opposed check_113683b3c590_36 f :=
  opposed_iff _ _
example : probes check_113683b3c590_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十三条（节选）　就业困难人员灵活就业的，公共就业服务机构应当按照有关规定给予灵活就业社会保险补贴。
条件义务
-/
def check_b038cac912cf_43 : Clause := .duty "就业困难人员灵活就业的" "公共就业服务机构" "按照有关规定给予灵活就业社会保险补贴"
theorem rule_b038cac912cf_43 (f : Key → Fact) :
    evaluate check_b038cac912cf_43 f = .opposed ↔ Opposed check_b038cac912cf_43 f :=
  opposed_iff _ _
example : probes check_b038cac912cf_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十七条（节选）　设施出现污浊、腐蚀、陈旧、破损的，设置单位应当及时清洗、修复、拆除或者更换。
条件义务
-/
def check_20990d653258_27 : Clause := .duty "设施出现污浊、腐蚀、陈旧、破损的" "设置单位" "及时清洗、修复、拆除或者更换"
theorem rule_20990d653258_27 (f : Key → Fact) :
    evaluate check_20990d653258_27 f = .opposed ↔ Opposed check_20990d653258_27 f :=
  opposed_iff _ _
example : probes check_20990d653258_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三十三条（节选）　景观照明的图案、文字、灯光显示不全的，应当及时修复、更换。
条件义务
-/
def check_20990d653258_33 : Clause := .duty "景观照明的图案、文字、灯光显示不全的" "" "及时修复、更换"
theorem rule_20990d653258_33 (f : Key → Fact) :
    evaluate check_20990d653258_33 f = .opposed ↔ Opposed check_20990d653258_33 f :=
  opposed_iff _ _
example : probes check_20990d653258_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三十五条（节选）　经批准临时占道进行道路和各类管线等基础设施施工的，应当对施工区域实施硬质实体隔离或者封闭。
条件义务
-/
def check_20990d653258_35 : Clause := .duty "经批准临时占道进行道路和各类管线等基础设施施工的" "" "对施工区域实施硬质实体隔离或者封闭"
theorem rule_20990d653258_35 (f : Key → Fact) :
    evaluate check_20990d653258_35 f = .opposed ↔ Opposed check_20990d653258_35 f :=
  opposed_iff _ _
example : probes check_20990d653258_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三十七条（节选）　车身不整洁或者破损的，应当及时清洗、维修。
条件义务
-/
def check_20990d653258_37 : Clause := .duty "车身不整洁或者破损的" "" "及时清洗、维修"
theorem rule_20990d653258_37 (f : Key → Fact) :
    evaluate check_20990d653258_37 f = .opposed ↔ Opposed check_20990d653258_37 f :=
  opposed_iff _ _
example : probes check_20990d653258_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十九条（节选）　地下管线发生爆裂、渗漏等情况的，地下管线设施产权单位应当及时修复。
条件义务
-/
def check_9d62371b0773_19 : Clause := .duty "地下管线发生爆裂、渗漏等情况的" "地下管线设施产权单位" "及时修复"
theorem rule_9d62371b0773_19 (f : Key → Fact) :
    evaluate check_9d62371b0773_19 f = .opposed ↔ Opposed check_9d62371b0773_19 f :=
  opposed_iff _ _
example : probes check_9d62371b0773_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十一条（节选）　因城市建设需要迁改、占用、挖掘或者穿越城市下穿隧道设施的，建设单位应当征得市政工程设施主管部门和公安机关同意。
条件义务
-/
def check_9d62371b0773_41 : Clause := .duty "因城市建设需要迁改、占用、挖掘或者穿越城市下穿隧道设施的" "建设单位" "征得市政工程设施主管部门和公安机关同意"
theorem rule_9d62371b0773_41 (f : Key → Fact) :
    evaluate check_9d62371b0773_41 f = .opposed ↔ Opposed check_9d62371b0773_41 f :=
  opposed_iff _ _
example : probes check_9d62371b0773_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十三条（节选）　各类建筑施工作业需要临时排水的，应当按照规定在排放前办理污水排入排水管网许可证。
条件义务
-/
def check_9d62371b0773_43 : Clause := .duty "各类建筑施工作业需要临时排水的" "" "按照规定在排放前办理污水排入排水管网许可证"
theorem rule_9d62371b0773_43 (f : Key → Fact) :
    evaluate check_9d62371b0773_43 f = .opposed ↔ Opposed check_9d62371b0773_43 f :=
  opposed_iff _ _
example : probes check_9d62371b0773_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三十六条（节选）　建筑垃圾固定消纳场达到原设计容量或者因其他原因导致无法继续从事消纳活动的，应当在停止消纳三十日前向区（市）县城市管理行政主管部门提出申请。
条件义务
-/
def check_56daf865b7ca_36 : Clause := .duty "建筑垃圾固定消纳场达到原设计容量或者因其他原因导致无法继续从事消纳活动的" "" "在停止消纳三十日前向区（市）县城市管理行政主管部门提出申请"
theorem rule_56daf865b7ca_36 (f : Key → Fact) :
    evaluate check_56daf865b7ca_36 f = .opposed ↔ Opposed check_56daf865b7ca_36 f :=
  opposed_iff _ _
example : probes check_56daf865b7ca_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十二条（节选）　施工单位应当对施工现场出入口及主要道路进行硬化，并保持通畅。
并列义务
-/
def check_d299359a93b4_22 : Clause := .both "施工单位" "对施工现场出入口及主要道路进行硬化" "保持通畅"
theorem rule_d299359a93b4_22 (f : Key → Fact) :
    evaluate check_d299359a93b4_22 f = .opposed ↔ Opposed check_d299359a93b4_22 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十三条（节选）　建设施工需要占用、挖掘城市道路的，应当按照相关法规的规定事先办理审批手续。
条件义务
-/
def check_d299359a93b4_23 : Clause := .duty "建设施工需要占用、挖掘城市道路的" "" "按照相关法规的规定事先办理审批手续"
theorem rule_d299359a93b4_23 (f : Key → Fact) :
    evaluate check_d299359a93b4_23 f = .opposed ↔ Opposed check_d299359a93b4_23 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十四条（节选）　因施工造成施工现场周边城市道路、园林绿地等市政基础设施损毁的，施工单位应当及时予以修复。
条件义务
-/
def check_d299359a93b4_24 : Clause := .duty "因施工造成施工现场周边城市道路、园林绿地等市政基础设施损毁的" "施工单位" "及时予以修复"
theorem rule_d299359a93b4_24 (f : Key → Fact) :
    evaluate check_d299359a93b4_24 f = .opposed ↔ Opposed check_d299359a93b4_24 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十九条（节选）　在施工现场装卸建筑材料的，应当采取减轻噪声的作业方式。
条件义务
-/
def check_d299359a93b4_29 : Clause := .duty "在施工现场装卸建筑材料的" "" "采取减轻噪声的作业方式"
theorem rule_d299359a93b4_29 (f : Key → Fact) :
    evaluate check_d299359a93b4_29 f = .opposed ↔ Opposed check_d299359a93b4_29 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十七条（节选）　接到公众举报和投诉的，应当及时处理并将处理结果告知举报人或者投诉人。
条件义务
-/
def check_d299359a93b4_47 : Clause := .duty "接到公众举报和投诉的" "" "及时处理并将处理结果告知举报人或者投诉人"
theorem rule_d299359a93b4_47 (f : Key → Fact) :
    evaluate check_d299359a93b4_47 f = .opposed ↔ Opposed check_d299359a93b4_47 f :=
  opposed_iff _ _
example : probes check_d299359a93b4_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十五条（节选）　志愿服务经费的使用有约定的，应当按照约定的方式使用。
条件义务
-/
def check_f8cb3d6c8e7b_25 : Clause := .duty "志愿服务经费的使用有约定的" "" "按照约定的方式使用"
theorem rule_f8cb3d6c8e7b_25 (f : Key → Fact) :
    evaluate check_f8cb3d6c8e7b_25 f = .opposed ↔ Opposed check_f8cb3d6c8e7b_25 f :=
  opposed_iff _ _
example : probes check_f8cb3d6c8e7b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十四条（节选）　占用城乡用地或者公共空间修建构筑物用于设置户外广告的，应当在申请设置许可前依法办理规划审批手续。
条件义务
-/
def check_1d3a7abe210d_14 : Clause := .duty "占用城乡用地或者公共空间修建构筑物用于设置户外广告的" "" "在申请设置许可前依法办理规划审批手续"
theorem rule_1d3a7abe210d_14 (f : Key → Fact) :
    evaluate check_1d3a7abe210d_14 f = .opposed ↔ Opposed check_1d3a7abe210d_14 f :=
  opposed_iff _ _
example : probes check_1d3a7abe210d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十七条（节选）　配置夜间照明设施的，应当保持照明设施功能完好。
条件义务
-/
def check_1d3a7abe210d_27 : Clause := .duty "配置夜间照明设施的" "" "保持照明设施功能完好"
theorem rule_1d3a7abe210d_27 (f : Key → Fact) :
    evaluate check_1d3a7abe210d_27 f = .opposed ↔ Opposed check_1d3a7abe210d_27 f :=
  opposed_iff _ _
example : probes check_1d3a7abe210d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十条（节选）　属于公共建筑的，房屋所在地的区（市）县房屋使用安全管理部门应当定期向市房屋使用安全管理部门报送《房屋使用安全信息说明书》。
条件义务
-/
def check_fdf4e9e1e583_20 : Clause := .duty "属于公共建筑的" "房屋所在地的区（市）县房屋使用安全管理部门" "定期向市房屋使用安全管理部门报送《房屋使用安全信息说明书》"
theorem rule_fdf4e9e1e583_20 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_20 f = .opposed ↔ Opposed check_fdf4e9e1e583_20 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十九条（节选）　房屋使用安全管理部门应当在接到报告后的三日内向房屋使用安全责任人发出《危险房屋通知书》，并提出限期治理的意见。
并列义务
-/
def check_fdf4e9e1e583_39 : Clause := .both "房屋使用安全管理部门" "在接到报告后的三日内向房屋使用安全责任人发出《危险房屋通知书》" "提出限期治理的意见"
theorem rule_fdf4e9e1e583_39 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_39 f = .opposed ↔ Opposed check_fdf4e9e1e583_39 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十三条（节选）　街道办事处、镇人民政府应当确定专业人员担任房屋使用安全协管员，并接受区（市）县住建主管部门的业务指导。
并列义务
-/
def check_fdf4e9e1e583_43 : Clause := .both "街道办事处、镇人民政府" "确定专业人员担任房屋使用安全协管员" "接受区（市）县住建主管部门的业务指导"
theorem rule_fdf4e9e1e583_43 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_43 f = .opposed ↔ Opposed check_fdf4e9e1e583_43 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十四条（节选）　自建房屋确需拆改结构的，房屋使用安全责任人应当向房屋所在地的街道办事处、镇人民政府备案。
条件义务
-/
def check_fdf4e9e1e583_44 : Clause := .duty "自建房屋确需拆改结构的" "房屋使用安全责任人" "向房屋所在地的街道办事处、镇人民政府备案"
theorem rule_fdf4e9e1e583_44 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_44 f = .opposed ↔ Opposed check_fdf4e9e1e583_44 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十六条（节选）　自建房屋有蚁害的，房屋使用安全责任人应当自行灭治或者委托白蚁防治单位进行灭治。
条件义务
-/
def check_fdf4e9e1e583_46 : Clause := .duty "自建房屋有蚁害的" "房屋使用安全责任人" "自行灭治或者委托白蚁防治单位进行灭治"
theorem rule_fdf4e9e1e583_46 (f : Key → Fact) :
    evaluate check_fdf4e9e1e583_46 f = .opposed ↔ Opposed check_fdf4e9e1e583_46 f :=
  opposed_iff _ _
example : probes check_fdf4e9e1e583_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十二条（节选）　依法利用人民防空工程设置停车泊位的，应当符合人防工程相关功能要求及安全标准。
条件义务
-/
def check_7ec8d810156a_12 : Clause := .duty "依法利用人民防空工程设置停车泊位的" "" "符合人防工程相关功能要求及安全标准"
theorem rule_7ec8d810156a_12 (f : Key → Fact) :
    evaluate check_7ec8d810156a_12 f = .opposed ↔ Opposed check_7ec8d810156a_12 f :=
  opposed_iff _ _
example : probes check_7ec8d810156a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二十六条（节选）　报送资料规范、齐全的，区（市）县交通运输主管部门应当向停车场经营者出具备案证明。
条件义务
-/
def check_7ec8d810156a_26 : Clause := .duty "报送资料规范、齐全的" "区（市）县交通运输主管部门" "向停车场经营者出具备案证明"
theorem rule_7ec8d810156a_26 (f : Key → Fact) :
    evaluate check_7ec8d810156a_26 f = .opposed ↔ Opposed check_7ec8d810156a_26 f :=
  opposed_iff _ _
example : probes check_7ec8d810156a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十二条（节选）　住宅小区拟向社会开放其停车设施并实施对外经营的，应当由该小区业主大会依法共同决定。
条件义务
-/
def check_7ec8d810156a_32 : Clause := .duty "住宅小区拟向社会开放其停车设施并实施对外经营的" "" "由该小区业主大会依法共同决定"
theorem rule_7ec8d810156a_32 (f : Key → Fact) :
    evaluate check_7ec8d810156a_32 f = .opposed ↔ Opposed check_7ec8d810156a_32 f :=
  opposed_iff _ _
example : probes check_7ec8d810156a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十条（节选）　受理投诉、举报的单位应当依法处理，并对投诉人、举报人的相关信息予以保密。
并列义务
-/
def check_709a0cf85ff7_10 : Clause := .both "受理投诉、举报的单位" "依法处理" "对投诉人、举报人的相关信息予以保密"
theorem rule_709a0cf85ff7_10 (f : Key → Fact) :
    evaluate check_709a0cf85ff7_10 f = .opposed ↔ Opposed check_709a0cf85ff7_10 f :=
  opposed_iff _ _
example : probes check_709a0cf85ff7_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第二十二条（节选）　市人民政府应当科学规划布局全市工业污水处理产生的污泥的处理处置，并明确统筹监管部门。
并列义务
-/
def check_709a0cf85ff7_22 : Clause := .both "市人民政府" "科学规划布局全市工业污水处理产生的污泥的处理处置" "明确统筹监管部门"
theorem rule_709a0cf85ff7_22 (f : Key → Fact) :
    evaluate check_709a0cf85ff7_22 f = .opposed ↔ Opposed check_709a0cf85ff7_22 f :=
  opposed_iff _ _
example : probes check_709a0cf85ff7_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十六条（节选）　市和区（市）县人民政府应当及时组织有关部门开展应急处置、环境监测，并对应急处置效果开展评估。
并列义务
-/
def check_709a0cf85ff7_36 : Clause := .both "市和区（市）县人民政府" "及时组织有关部门开展应急处置、环境监测" "对应急处置效果开展评估"
theorem rule_709a0cf85ff7_36 (f : Key → Fact) :
    evaluate check_709a0cf85ff7_36 f = .opposed ↔ Opposed check_709a0cf85ff7_36 f :=
  opposed_iff _ _
example : probes check_709a0cf85ff7_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第九条（节选）　有关部门编制各项专业规划涉及水资源的，应当征求水行政主管部门的意见。
条件义务
-/
def check_a0564e1806c3_9 : Clause := .duty "有关部门编制各项专业规划涉及水资源的" "" "征求水行政主管部门的意见"
theorem rule_a0564e1806c3_9 (f : Key → Fact) :
    evaluate check_a0564e1806c3_9 f = .opposed ↔ Opposed check_a0564e1806c3_9 f :=
  opposed_iff _ _
example : probes check_a0564e1806c3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十条（节选）　维修期间需继续取水的，应当依照水泵额定流量和不间断运行时间计算其取水量。
条件义务
-/
def check_a0564e1806c3_30 : Clause := .duty "维修期间需继续取水的" "" "依照水泵额定流量和不间断运行时间计算其取水量"
theorem rule_a0564e1806c3_30 (f : Key → Fact) :
    evaluate check_a0564e1806c3_30 f = .opposed ↔ Opposed check_a0564e1806c3_30 f :=
  opposed_iff _ _
example : probes check_a0564e1806c3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第二十七条（节选）　同一案件的双方当事人均为受援人的，法律援助机构应当指派不同的法律援助服务机构承办。
条件义务
-/
def check_05f22fa19209_27 : Clause := .duty "同一案件的双方当事人均为受援人的" "法律援助机构" "指派不同的法律援助服务机构承办"
theorem rule_05f22fa19209_27 (f : Key → Fact) :
    evaluate check_05f22fa19209_27 f = .opposed ↔ Opposed check_05f22fa19209_27 f :=
  opposed_iff _ _
example : probes check_05f22fa19209_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第二十八条（节选）　犯罪嫌疑人、被告人可能被判处无期徒刑、死刑的，法律援助机构应当指派具有三年以上执业年限并熟悉刑事辩护的律师担任其辩护律师。
条件义务
-/
def check_05f22fa19209_28 : Clause := .duty "犯罪嫌疑人、被告人可能被判处无期徒刑、死刑的" "法律援助机构" "指派具有三年以上执业年限并熟悉刑事辩护的律师担任其辩护律师"
theorem rule_05f22fa19209_28 (f : Key → Fact) :
    evaluate check_05f22fa19209_28 f = .opposed ↔ Opposed check_05f22fa19209_28 f :=
  opposed_iff _ _
example : probes check_05f22fa19209_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十四条（节选）　受援人以欺骗、隐瞒事实或者其他不正当手段获得法律援助的，法律援助机构应当责令其支付已实施法律援助过程中的全部费用。
条件义务
-/
def check_05f22fa19209_44 : Clause := .duty "受援人以欺骗、隐瞒事实或者其他不正当手段获得法律援助的" "法律援助机构" "责令其支付已实施法律援助过程中的全部费用"
theorem rule_05f22fa19209_44 (f : Key → Fact) :
    evaluate check_05f22fa19209_44 f = .opposed ↔ Opposed check_05f22fa19209_44 f :=
  opposed_iff _ _
example : probes check_05f22fa19209_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第六条（节选）　申请从事清真食品生产、经营的，应当向区（市）县民族事务行政主管部门申请清真食品登记。
条件义务
-/
def check_9deddc531d50_6 : Clause := .duty "申请从事清真食品生产、经营的" "" "向区（市）县民族事务行政主管部门申请清真食品登记"
theorem rule_9deddc531d50_6 (f : Key → Fact) :
    evaluate check_9deddc531d50_6 f = .opposed ↔ Opposed check_9deddc531d50_6 f :=
  opposed_iff _ _
example : probes check_9deddc531d50_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第十二条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同。
条件义务
-/
def check_700df2560ef4_12 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "由监护人或者其他完全民事行为能力人陪同"
theorem rule_700df2560ef4_12 (f : Key → Fact) :
    evaluate check_700df2560ef4_12 f = .opposed ↔ Opposed check_700df2560ef4_12 f :=
  opposed_iff _ _
example : probes check_700df2560ef4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十二条（节选）　烟草专卖零售许可证的持证人因主体、企业类型或者经营地址发生改变的，应当重新申领烟草专卖许可证。
条件义务
-/
def check_ccabcc784b16_22 : Clause := .duty "烟草专卖零售许可证的持证人因主体、企业类型或者经营地址发生改变的" "" "重新申领烟草专卖许可证"
theorem rule_ccabcc784b16_22 (f : Key → Fact) :
    evaluate check_ccabcc784b16_22 f = .opposed ↔ Opposed check_ccabcc784b16_22 f :=
  opposed_iff _ _
example : probes check_ccabcc784b16_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十八条（节选）　从事瓶装液化石油气经营的，应当建立具备接卸、储存、灌装、残液回收等完整生产工艺的液化石油气储配站。
条件义务
-/
def check_4188d2d5268c_18 : Clause := .duty "从事瓶装液化石油气经营的" "" "建立具备接卸、储存、灌装、残液回收等完整生产工艺的液化石油气储配站"
theorem rule_4188d2d5268c_18 (f : Key → Fact) :
    evaluate check_4188d2d5268c_18 f = .opposed ↔ Opposed check_4188d2d5268c_18 f :=
  opposed_iff _ _
example : probes check_4188d2d5268c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第七条（节选）　各单位应当落实爱国卫生工作责任制，并接受所在地区（市）县爱卫会组织的检查考核。
并列义务
-/
def check_d5860e7b2867_7 : Clause := .both "各单位" "落实爱国卫生工作责任制" "接受所在地区（市）县爱卫会组织的检查考核"
theorem rule_d5860e7b2867_7 (f : Key → Fact) :
    evaluate check_d5860e7b2867_7 f = .opposed ↔ Opposed check_d5860e7b2867_7 f :=
  opposed_iff _ _
example : probes check_d5860e7b2867_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十九条（节选）　利用共有部分进行经营的，应当符合法律、法规规定和管理规约约定。
条件义务
-/
def check_82d30cd49249_19 : Clause := .duty "利用共有部分进行经营的" "" "符合法律、法规规定和管理规约约定"
theorem rule_82d30cd49249_19 (f : Key → Fact) :
    evaluate check_82d30cd49249_19 f = .opposed ↔ Opposed check_82d30cd49249_19 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十六条（节选）　符合召开首次业主大会会议情形的，建设单位应当在条件符合之日起三十日内依法向镇人民政府、街道办事处提出设立业主大会的书面报告。
条件义务
-/
def check_82d30cd49249_26 : Clause := .duty "符合召开首次业主大会会议情形的" "建设单位" "在条件符合之日起三十日内依法向镇人民政府、街道办事处提出设立业主大会的书面报告"
theorem rule_82d30cd49249_26 (f : Key → Fact) :
    evaluate check_82d30cd49249_26 f = .opposed ↔ Opposed check_82d30cd49249_26 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十条（节选）　业主对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_82d30cd49249_50 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_82d30cd49249_50 (f : Key → Fact) :
    evaluate check_82d30cd49249_50 f = .opposed ↔ Opposed check_82d30cd49249_50 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十九条（节选）　物业服务人不同意续聘的，应当在物业服务合同期限届满前九十日书面告知业主委员会。
条件义务
-/
def check_82d30cd49249_59 : Clause := .duty "物业服务人不同意续聘的" "" "在物业服务合同期限届满前九十日书面告知业主委员会"
theorem rule_82d30cd49249_59 (f : Key → Fact) :
    evaluate check_82d30cd49249_59 f = .opposed ↔ Opposed check_82d30cd49249_59 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十一条（节选）　业主要求查询的，物业服务人应当予以配合。
条件义务
-/
def check_82d30cd49249_61 : Clause := .duty "业主要求查询的" "物业服务人" "予以配合"
theorem rule_82d30cd49249_61 (f : Key → Fact) :
    evaluate check_82d30cd49249_61 f = .opposed ↔ Opposed check_82d30cd49249_61 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十六条（节选）　专有部分面积占比百分之十以上且人数占比百分之十以上的业主提出申请的，业主委员会应当与物业服务人协商。
条件义务
-/
def check_82d30cd49249_66 : Clause := .duty "专有部分面积占比百分之十以上且人数占比百分之十以上的业主提出申请的" "业主委员会" "与物业服务人协商"
theorem rule_82d30cd49249_66 (f : Key → Fact) :
    evaluate check_82d30cd49249_66 f = .opposed ↔ Opposed check_82d30cd49249_66 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十八条（节选）　协商一致的，应当在物业服务合同中予以明确。
条件义务
-/
def check_82d30cd49249_68 : Clause := .duty "协商一致的" "" "在物业服务合同中予以明确"
theorem rule_82d30cd49249_68 (f : Key → Fact) :
    evaluate check_82d30cd49249_68 f = .opposed ↔ Opposed check_82d30cd49249_68 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十三条（节选）　装饰装修造成共用部位、共用设施设备损坏的，业主、物业使用人、装饰装修企业应当及时修复。
条件义务
-/
def check_82d30cd49249_73 : Clause := .duty "装饰装修造成共用部位、共用设施设备损坏的" "业主、物业使用人、装饰装修企业" "及时修复"
theorem rule_82d30cd49249_73 (f : Key → Fact) :
    evaluate check_82d30cd49249_73 f = .opposed ↔ Opposed check_82d30cd49249_73 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十四条（节选）　物业管理区域具备电动汽车充电设施安装条件的，应当按照相关规范、标准安装。
条件义务
-/
def check_82d30cd49249_74 : Clause := .duty "物业管理区域具备电动汽车充电设施安装条件的" "" "按照相关规范、标准安装"
theorem rule_82d30cd49249_74 (f : Key → Fact) :
    evaluate check_82d30cd49249_74 f = .opposed ↔ Opposed check_82d30cd49249_74 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十八条（节选）　物业服务人代收水电燃气等费用的，不得与物业费捆绑收取。
条件禁止
-/
def check_82d30cd49249_78 : Clause := .ban "物业服务人代收水电燃气等费用的" "" "与物业费捆绑收取"
theorem rule_82d30cd49249_78 (f : Key → Fact) :
    evaluate check_82d30cd49249_78 f = .opposed ↔ Opposed check_82d30cd49249_78 f :=
  opposed_iff _ _
example : probes check_82d30cd49249_78 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十二条（节选）　未经依法公布的，不得作为城乡规划管理的依据。
条件禁止
-/
def check_ab30fc61aa5b_22 : Clause := .ban "未经依法公布的" "" "作为城乡规划管理的依据"
theorem rule_ab30fc61aa5b_22 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_22 f = .opposed ↔ Opposed check_ab30fc61aa5b_22 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十三条（节选）　在环城生态区内进行绿地、水体等生态项目建设的，应当依法报经有关行政主管部门批准。
条件义务
-/
def check_ab30fc61aa5b_23 : Clause := .duty "在环城生态区内进行绿地、水体等生态项目建设的" "" "依法报经有关行政主管部门批准"
theorem rule_ab30fc61aa5b_23 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_23 f = .opposed ↔ Opposed check_ab30fc61aa5b_23 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十七条（节选）　确需砍伐、移植树木的，应当经市林业园林行政主管部门批准。
条件义务
-/
def check_ab30fc61aa5b_27 : Clause := .duty "确需砍伐、移植树木的" "" "经市林业园林行政主管部门批准"
theorem rule_ab30fc61aa5b_27 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_27 f = .opposed ↔ Opposed check_ab30fc61aa5b_27 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十条（节选）　利用环城生态区内水域从事旅游、水上运动等开发利用活动的，应当经市水务行政主管部门批准。
条件义务
-/
def check_ab30fc61aa5b_30 : Clause := .duty "利用环城生态区内水域从事旅游、水上运动等开发利用活动的" "" "经市水务行政主管部门批准"
theorem rule_ab30fc61aa5b_30 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_30 f = .opposed ↔ Opposed check_ab30fc61aa5b_30 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十一条（节选）　在环城生态区内建设广场、公园、道路隔离带和绿地的，应当采取有利于雨水渗透的措施。
条件义务
-/
def check_ab30fc61aa5b_31 : Clause := .duty "在环城生态区内建设广场、公园、道路隔离带和绿地的" "" "采取有利于雨水渗透的措施"
theorem rule_ab30fc61aa5b_31 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_31 f = .opposed ↔ Opposed check_ab30fc61aa5b_31 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十五条（节选）　市环境保护行政主管部门应当对环城生态区环境空气质量实施监测，并定期向社会公布。
并列义务
-/
def check_ab30fc61aa5b_35 : Clause := .both "市环境保护行政主管部门" "对环城生态区环境空气质量实施监测" "定期向社会公布"
theorem rule_ab30fc61aa5b_35 (f : Key → Fact) :
    evaluate check_ab30fc61aa5b_35 f = .opposed ↔ Opposed check_ab30fc61aa5b_35 f :=
  opposed_iff _ _
example : probes check_ab30fc61aa5b_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十条（节选）　将生活垃圾转运到其他区（市）县集中处理的，应当向该区（市）县支付生态环境补偿费。
条件义务
-/
def check_2a90d6335968_10 : Clause := .duty "将生活垃圾转运到其他区（市）县集中处理的" "" "向该区（市）县支付生态环境补偿费"
theorem rule_2a90d6335968_10 (f : Key → Fact) :
    evaluate check_2a90d6335968_10 f = .opposed ↔ Opposed check_2a90d6335968_10 f :=
  opposed_iff _ _
example : probes check_2a90d6335968_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第六十一条（节选）　生活垃圾清扫、收集、运输和处理单位应当制定突发事件生活垃圾污染防范的应急方案，并报区（市）县城市管理部门备案。
并列义务
-/
def check_2a90d6335968_61 : Clause := .both "生活垃圾清扫、收集、运输和处理单位" "制定突发事件生活垃圾污染防范的应急方案" "报区（市）县城市管理部门备案"
theorem rule_2a90d6335968_61 (f : Key → Fact) :
    evaluate check_2a90d6335968_61 f = .opposed ↔ Opposed check_2a90d6335968_61 f :=
  opposed_iff _ _
example : probes check_2a90d6335968_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十三条（节选）　依法需要对患者进行隔离治疗的，应当按照相关法律法规的规定执行。
条件义务
-/
def check_584a32c36a02_23 : Clause := .duty "依法需要对患者进行隔离治疗的" "" "按照相关法律法规的规定执行"
theorem rule_584a32c36a02_23 (f : Key → Fact) :
    evaluate check_584a32c36a02_23 f = .opposed ↔ Opposed check_584a32c36a02_23 f :=
  opposed_iff _ _
example : probes check_584a32c36a02_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
