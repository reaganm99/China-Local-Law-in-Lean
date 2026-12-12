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

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十八条（节选）　发生突发事件需由12345热线接收群众诉求的，有关单位应当及时提供事件信息、更新事件进展。
条件义务
-/
def check_1880feb9a82f_18 : Clause := .duty "发生突发事件需由12345热线接收群众诉求的" "有关单位" "及时提供事件信息、更新事件进展"
theorem rule_1880feb9a82f_18 (f : Key → Fact) :
    evaluate check_1880feb9a82f_18 f = .opposed ↔ Opposed check_1880feb9a82f_18 f :=
  opposed_iff _ _
example : probes check_1880feb9a82f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十二条（节选）　退出名录的，不得继续使用保护标志。
条件禁止
-/
def check_138f7bc1137a_12 : Clause := .ban "退出名录的" "" "继续使用保护标志"
theorem rule_138f7bc1137a_12 (f : Key → Fact) :
    evaluate check_138f7bc1137a_12 f = .opposed ↔ Opposed check_138f7bc1137a_12 f :=
  opposed_iff _ _
example : probes check_138f7bc1137a_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第九条（节选）　承办单位应当按照规定时限办结，并答复诉求人和反馈政务服务便民热线工作机构。
并列义务
-/
def check_e0e297951f33_9 : Clause := .both "承办单位" "按照规定时限办结" "答复诉求人和反馈政务服务便民热线工作机构"
theorem rule_e0e297951f33_9 (f : Key → Fact) :
    evaluate check_e0e297951f33_9 f = .opposed ↔ Opposed check_e0e297951f33_9 f :=
  opposed_iff _ _
example : probes check_e0e297951f33_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十八条（节选）　未经公平竞争审查或者违反公平竞争审查规定情形的，不得出台。
条件禁止
-/
def check_e0e297951f33_18 : Clause := .ban "未经公平竞争审查或者违反公平竞争审查规定情形的" "" "出台"
theorem rule_e0e297951f33_18 (f : Key → Fact) :
    evaluate check_e0e297951f33_18 f = .opposed ↔ Opposed check_e0e297951f33_18 f :=
  opposed_iff _ _
example : probes check_e0e297951f33_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第四条（节选）　市、县（市）区人民政府应当制定企业科技进步发展规划，并在政策上给予支持。
并列义务
-/
def check_e5b6c16f48c5_4 : Clause := .both "市、县（市）区人民政府" "制定企业科技进步发展规划" "在政策上给予支持"
theorem rule_e5b6c16f48c5_4 (f : Key → Fact) :
    evaluate check_e5b6c16f48c5_4 f = .opposed ↔ Opposed check_e5b6c16f48c5_4 f :=
  opposed_iff _ _
example : probes check_e5b6c16f48c5_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十一条（节选）　企业承担国家和省注入资金的各类科技计划项目的，财政部门应当提供配套资金支持。
条件义务
-/
def check_e5b6c16f48c5_11 : Clause := .duty "企业承担国家和省注入资金的各类科技计划项目的" "财政部门" "提供配套资金支持"
theorem rule_e5b6c16f48c5_11 (f : Key → Fact) :
    evaluate check_e5b6c16f48c5_11 f = .opposed ↔ Opposed check_e5b6c16f48c5_11 f :=
  opposed_iff _ _
example : probes check_e5b6c16f48c5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十二条（节选）　确实需要变更的，应当严格按照原批准程序进行报批。
条件义务
-/
def check_7d91180beef9_12 : Clause := .duty "确实需要变更的" "" "严格按照原批准程序进行报批"
theorem rule_7d91180beef9_12 (f : Key → Fact) :
    evaluate check_7d91180beef9_12 f = .opposed ↔ Opposed check_7d91180beef9_12 f :=
  opposed_iff _ _
example : probes check_7d91180beef9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十一条（节选）　旅行社因不可抗力原因减少旅游服务项目或者降低旅游服务标准的，应当及时返还未发生的服务项目费用。
条件义务
-/
def check_7d91180beef9_41 : Clause := .duty "旅行社因不可抗力原因减少旅游服务项目或者降低旅游服务标准的" "" "及时返还未发生的服务项目费用"
theorem rule_7d91180beef9_41 (f : Key → Fact) :
    evaluate check_7d91180beef9_41 f = .opposed ↔ Opposed check_7d91180beef9_41 f :=
  opposed_iff _ _
example : probes check_7d91180beef9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十七条（节选）　对于检举、举报内容经调查属实且案件较大的，市、县级人民政府旅游主管部门应当给予奖励。
条件义务
-/
def check_7d91180beef9_47 : Clause := .duty "对于检举、举报内容经调查属实且案件较大的" "市、县级人民政府旅游主管部门" "给予奖励"
theorem rule_7d91180beef9_47 (f : Key → Fact) :
    evaluate check_7d91180beef9_47 f = .opposed ↔ Opposed check_7d91180beef9_47 f :=
  opposed_iff _ _
example : probes check_7d91180beef9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第六条（节选）　市、县（市）区人民政府应当在本级财政预算中安排一定资金用于推动全民健身活动的开展，并逐年加大全民健身活动的资金投入。
并列义务
-/
def check_3a09da08384f_6 : Clause := .both "市、县（市）区人民政府" "在本级财政预算中安排一定资金用于推动全民健身活动的开展" "逐年加大全民健身活动的资金投入"
theorem rule_3a09da08384f_6 (f : Key → Fact) :
    evaluate check_3a09da08384f_6 f = .opposed ↔ Opposed check_3a09da08384f_6 f :=
  opposed_iff _ _
example : probes check_3a09da08384f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十二条（节选）　实行有偿使用的，应当按照国家、省以及市人民政府的相关规定对儿童、学生、老年人、残疾人等特殊群体优惠开放。
条件义务
-/
def check_3a09da08384f_22 : Clause := .duty "实行有偿使用的" "" "按照国家、省以及市人民政府的相关规定对儿童、学生、老年人、残疾人等特殊群体优惠开放"
theorem rule_3a09da08384f_22 (f : Key → Fact) :
    evaluate check_3a09da08384f_22 f = .opposed ↔ Opposed check_3a09da08384f_22 f :=
  opposed_iff _ _
example : probes check_3a09da08384f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第九条（节选）　外地养犬人携犬进入本市的，应当持有合法有效的动物检疫合格证明。
条件义务
-/
def check_95c68c1d4b17_9 : Clause := .duty "外地养犬人携犬进入本市的" "" "持有合法有效的动物检疫合格证明"
theorem rule_95c68c1d4b17_9 (f : Key → Fact) :
    evaluate check_95c68c1d4b17_9 f = .opposed ↔ Opposed check_95c68c1d4b17_9 f :=
  opposed_iff _ _
example : probes check_95c68c1d4b17_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十六条（节选）　相关部门应当公布举报、投诉电话，并及时处理举报、投诉事项。
并列义务
-/
def check_95c68c1d4b17_26 : Clause := .both "相关部门" "公布举报、投诉电话" "及时处理举报、投诉事项"
theorem rule_95c68c1d4b17_26 (f : Key → Fact) :
    evaluate check_95c68c1d4b17_26 f = .opposed ↔ Opposed check_95c68c1d4b17_26 f :=
  opposed_iff _ _
example : probes check_95c68c1d4b17_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第三十条（节选）　单位和个人发现无主犬、流浪犬的，应当及时报告当地公安机关。
条件义务
-/
def check_95c68c1d4b17_30 : Clause := .duty "单位和个人发现无主犬、流浪犬的" "" "及时报告当地公安机关"
theorem rule_95c68c1d4b17_30 (f : Key → Fact) :
    evaluate check_95c68c1d4b17_30 f = .opposed ↔ Opposed check_95c68c1d4b17_30 f :=
  opposed_iff _ _
example : probes check_95c68c1d4b17_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十四条（节选）　现有地方公路不符合技术等级要求的，应当逐步改建。
条件义务
-/
def check_ac3e881e7463_14 : Clause := .duty "现有地方公路不符合技术等级要求的" "" "逐步改建"
theorem rule_ac3e881e7463_14 (f : Key → Fact) :
    evaluate check_ac3e881e7463_14 f = .opposed ↔ Opposed check_ac3e881e7463_14 f :=
  opposed_iff _ _
example : probes check_ac3e881e7463_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十六条（节选）　农村公路建设项目的重大或者较大设计需要变更的，应当报原审批部门批准后执行。
条件义务
-/
def check_ac3e881e7463_16 : Clause := .duty "农村公路建设项目的重大或者较大设计需要变更的" "" "报原审批部门批准后执行"
theorem rule_ac3e881e7463_16 (f : Key → Fact) :
    evaluate check_ac3e881e7463_16 f = .opposed ↔ Opposed check_ac3e881e7463_16 f :=
  opposed_iff _ _
example : probes check_ac3e881e7463_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十二条（节选）　农村集体资产实行租赁、非统一承包经营或者出售的，应当采取招标、投标、拍卖的方式。
条件义务
-/
def check_0ddfff664a6d_12 : Clause := .duty "农村集体资产实行租赁、非统一承包经营或者出售的" "" "采取招标、投标、拍卖的方式"
theorem rule_0ddfff664a6d_12 (f : Key → Fact) :
    evaluate check_0ddfff664a6d_12 f = .opposed ↔ Opposed check_0ddfff664a6d_12 f :=
  opposed_iff _ _
example : probes check_0ddfff664a6d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十三条（节选）　集体资产经营者开发、利用土地、山林、水面、滩涂等自然资源的，应当遵守有关法律、法规的规定和合同的约定。
条件义务
-/
def check_0ddfff664a6d_13 : Clause := .duty "集体资产经营者开发、利用土地、山林、水面、滩涂等自然资源的" "" "遵守有关法律、法规的规定和合同的约定"
theorem rule_0ddfff664a6d_13 (f : Key → Fact) :
    evaluate check_0ddfff664a6d_13 f = .opposed ↔ Opposed check_0ddfff664a6d_13 f :=
  opposed_iff _ _
example : probes check_0ddfff664a6d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三十一条（节选）　巡游车按照网约车计价规则收取运费的，应当按照网约车相关规定从事经营活动。
条件义务
-/
def check_339beb2e424b_31 : Clause := .duty "巡游车按照网约车计价规则收取运费的" "" "按照网约车相关规定从事经营活动"
theorem rule_339beb2e424b_31 (f : Key → Fact) :
    evaluate check_339beb2e424b_31 f = .opposed ↔ Opposed check_339beb2e424b_31 f :=
  opposed_iff _ _
example : probes check_339beb2e424b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第七条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人大或者常委会制定法规。
条件义务
-/
def check_f42f8f9dbd44_7 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人大或者常委会制定法规"
theorem rule_f42f8f9dbd44_7 (f : Key → Fact) :
    evaluate check_f42f8f9dbd44_7 f = .opposed ↔ Opposed check_f42f8f9dbd44_7 f :=
  opposed_iff _ _
example : probes check_f42f8f9dbd44_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十条（节选）　提出法规废止案的，应当重点说明废止理由和废止后相关的社会关系调整的替代处理措施。
条件义务
-/
def check_f42f8f9dbd44_20 : Clause := .duty "提出法规废止案的" "" "重点说明废止理由和废止后相关的社会关系调整的替代处理措施"
theorem rule_f42f8f9dbd44_20 (f : Key → Fact) :
    evaluate check_f42f8f9dbd44_20 f = .opposed ↔ Opposed check_f42f8f9dbd44_20 f :=
  opposed_iff _ _
example : probes check_f42f8f9dbd44_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十二条（节选）　不列入会议议程的，应当向提案人作出说明。
条件义务
-/
def check_f42f8f9dbd44_22 : Clause := .duty "不列入会议议程的" "" "向提案人作出说明"
theorem rule_f42f8f9dbd44_22 (f : Key → Fact) :
    evaluate check_f42f8f9dbd44_22 f = .opposed ↔ Opposed check_f42f8f9dbd44_22 f :=
  opposed_iff _ _
example : probes check_f42f8f9dbd44_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十六条（节选）　法制委员会和有关专门委员会应当认真研究并吸纳立法协商中所提出的意见和建议，并以适当方式予以反馈。
并列义务
-/
def check_f42f8f9dbd44_36 : Clause := .both "法制委员会和有关专门委员会" "认真研究并吸纳立法协商中所提出的意见和建议" "以适当方式予以反馈"
theorem rule_f42f8f9dbd44_36 (f : Key → Fact) :
    evaluate check_f42f8f9dbd44_36 f = .opposed ↔ Opposed check_f42f8f9dbd44_36 f :=
  opposed_iff _ _
example : probes check_f42f8f9dbd44_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五十五条（节选）　本市法规实施三年以上的，有关国家机关、组织应当向常委会报告法规的实施情况。
条件义务
-/
def check_f42f8f9dbd44_55 : Clause := .duty "本市法规实施三年以上的" "有关国家机关、组织" "向常委会报告法规的实施情况"
theorem rule_f42f8f9dbd44_55 (f : Key → Fact) :
    evaluate check_f42f8f9dbd44_55 f = .opposed ↔ Opposed check_f42f8f9dbd44_55 f :=
  opposed_iff _ _
example : probes check_f42f8f9dbd44_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十八条（节选）　非本市城乡规划编制单位承担本市城乡规划编制任务的，应当向市人民政府城乡规划主管部门备案。
条件义务
-/
def check_67ab0d795a1d_28 : Clause := .duty "非本市城乡规划编制单位承担本市城乡规划编制任务的" "" "向市人民政府城乡规划主管部门备案"
theorem rule_67ab0d795a1d_28 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_28 f = .opposed ↔ Opposed check_67ab0d795a1d_28 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十五条（节选）　建设项目包含地下工程的，应当与地上工程同时办理规划许可手续。
条件义务
-/
def check_67ab0d795a1d_35 : Clause := .duty "建设项目包含地下工程的" "" "与地上工程同时办理规划许可手续"
theorem rule_67ab0d795a1d_35 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_35 f = .opposed ↔ Opposed check_67ab0d795a1d_35 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十九条（节选）　对不符合道路交通安全、畅通要求的，应当进行调整。
条件义务
-/
def check_67ab0d795a1d_39 : Clause := .duty "对不符合道路交通安全、畅通要求的" "" "进行调整"
theorem rule_67ab0d795a1d_39 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_39 f = .opposed ↔ Opposed check_67ab0d795a1d_39 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第四十三条（节选）　需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_67ab0d795a1d_43 : Clause := .duty "需要建设单位编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_67ab0d795a1d_43 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_43 f = .opposed ↔ Opposed check_67ab0d795a1d_43 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第五十条（节选）　改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的，建设单位或者个人应当向市、县（市）人民政府城乡规划主管部门重新申请建设用地规划许可证。
条件义务
-/
def check_67ab0d795a1d_50 : Clause := .duty "改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的" "建设单位或者个人" "向市、县（市）人民政府城乡规划主管部门重新申请建设用地规划许可证"
theorem rule_67ab0d795a1d_50 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_50 f = .opposed ↔ Opposed check_67ab0d795a1d_50 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十八条（节选）　镇、乡人民政府应当对乡规划、村庄规划的实施进行监督检查，并及时查处违法建设行为。
并列义务
-/
def check_67ab0d795a1d_68 : Clause := .both "镇、乡人民政府" "对乡规划、村庄规划的实施进行监督检查" "及时查处违法建设行为"
theorem rule_67ab0d795a1d_68 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_68 f = .opposed ↔ Opposed check_67ab0d795a1d_68 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_68 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十九条（节选）　对检查不合格的，应当责令改正。
条件义务
-/
def check_67ab0d795a1d_69 : Clause := .duty "对检查不合格的" "" "责令改正"
theorem rule_67ab0d795a1d_69 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_69 f = .opposed ↔ Opposed check_67ab0d795a1d_69 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第八条（节选）　不具备建设备用饮用水水源地条件的，应当建设地下水或者与相邻地区联网供水等供水水源。
条件义务
-/
def check_8f7c494d0a49_8 : Clause := .duty "不具备建设备用饮用水水源地条件的" "" "建设地下水或者与相邻地区联网供水等供水水源"
theorem rule_8f7c494d0a49_8 (f : Key → Fact) :
    evaluate check_8f7c494d0a49_8 f = .opposed ↔ Opposed check_8f7c494d0a49_8 f :=
  opposed_iff _ _
example : probes check_8f7c494d0a49_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十五条（节选）　已经建成自备水源的，应当限期关闭并依法注销其取水许可证。
条件义务
-/
def check_8f7c494d0a49_15 : Clause := .duty "已经建成自备水源的" "" "限期关闭并依法注销其取水许可证"
theorem rule_8f7c494d0a49_15 (f : Key → Fact) :
    evaluate check_8f7c494d0a49_15 f = .opposed ↔ Opposed check_8f7c494d0a49_15 f :=
  opposed_iff _ _
example : probes check_8f7c494d0a49_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第十八条（节选）　景观照明设施的图案、文字、灯光显示不全或者污浊、腐蚀、陈旧以及设施损坏的，应当及时清洗、修复、更换。
条件义务
-/
def check_2c9bd2872cb0_18 : Clause := .duty "景观照明设施的图案、文字、灯光显示不全或者污浊、腐蚀、陈旧以及设施损坏的" "" "及时清洗、修复、更换"
theorem rule_2c9bd2872cb0_18 (f : Key → Fact) :
    evaluate check_2c9bd2872cb0_18 f = .opposed ↔ Opposed check_2c9bd2872cb0_18 f :=
  opposed_iff _ _
example : probes check_2c9bd2872cb0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第十九条（节选）　对原设施所在地的建筑、地貌造成破坏的，应当进行修复。
条件义务
-/
def check_2c9bd2872cb0_19 : Clause := .duty "对原设施所在地的建筑、地貌造成破坏的" "" "进行修复"
theorem rule_2c9bd2872cb0_19 (f : Key → Fact) :
    evaluate check_2c9bd2872cb0_19 f = .opposed ↔ Opposed check_2c9bd2872cb0_19 f :=
  opposed_iff _ _
example : probes check_2c9bd2872cb0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第九条（节选）　因城市公共基础设施建设需要调整的，应当按照原审批程序批准。
条件义务
-/
def check_5a6112abb562_9 : Clause := .duty "因城市公共基础设施建设需要调整的" "" "按照原审批程序批准"
theorem rule_5a6112abb562_9 (f : Key → Fact) :
    evaluate check_5a6112abb562_9 f = .opposed ↔ Opposed check_5a6112abb562_9 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十三条（节选）　因建设需要撤除临时绿化的，建设单位或者产权单位应当在撤除临时绿化三十日前告知城市绿化行政主管部门。
条件义务
-/
def check_5a6112abb562_13 : Clause := .duty "因建设需要撤除临时绿化的" "建设单位或者产权单位" "在撤除临时绿化三十日前告知城市绿化行政主管部门"
theorem rule_5a6112abb562_13 (f : Key → Fact) :
    evaluate check_5a6112abb562_13 f = .opposed ↔ Opposed check_5a6112abb562_13 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十四条（节选）　工程建设项目配套的绿地面积因特定条件限制达不到规定标准的，建设单位或者产权单位应当按照原审批程序及等值原则（含土地价值）报批后在指定区域内异地补建。
条件义务
-/
def check_5a6112abb562_14 : Clause := .duty "工程建设项目配套的绿地面积因特定条件限制达不到规定标准的" "建设单位或者产权单位" "按照原审批程序及等值原则（含土地价值）报批后在指定区域内异地补建"
theorem rule_5a6112abb562_14 (f : Key → Fact) :
    evaluate check_5a6112abb562_14 f = .opposed ↔ Opposed check_5a6112abb562_14 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十六条（节选）　围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_5a6112abb562_16 : Clause := .duty "围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的" "" "实施垂直绿化"
theorem rule_5a6112abb562_16 (f : Key → Fact) :
    evaluate check_5a6112abb562_16 f = .opposed ↔ Opposed check_5a6112abb562_16 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十八条（节选）　确因季节原因不能与主体工程同时完成的，应当在主体工程竣工后的第一个绿化季节内完成。
条件义务
-/
def check_5a6112abb562_18 : Clause := .duty "确因季节原因不能与主体工程同时完成的" "" "在主体工程竣工后的第一个绿化季节内完成"
theorem rule_5a6112abb562_18 (f : Key → Fact) :
    evaluate check_5a6112abb562_18 f = .opposed ↔ Opposed check_5a6112abb562_18 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十一条（节选）　经批准砍伐树木的，申请单位应当向树木权属单位或者个人支付树木补偿费。
条件义务
-/
def check_5a6112abb562_21 : Clause := .duty "经批准砍伐树木的" "申请单位" "向树木权属单位或者个人支付树木补偿费"
theorem rule_5a6112abb562_21 (f : Key → Fact) :
    evaluate check_5a6112abb562_21 f = .opposed ↔ Opposed check_5a6112abb562_21 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十七条（节选）　市城市绿化行政主管部门应当制定城市绿地养护技术规范，并报市人民政府批准公布后施行。
并列义务
-/
def check_5a6112abb562_27 : Clause := .both "市城市绿化行政主管部门" "制定城市绿地养护技术规范" "报市人民政府批准公布后施行"
theorem rule_5a6112abb562_27 (f : Key → Fact) :
    evaluate check_5a6112abb562_27 f = .opposed ↔ Opposed check_5a6112abb562_27 f :=
  opposed_iff _ _
example : probes check_5a6112abb562_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第三条（节选）　生态环境主管部门应当建立、完善环境信用管理体系和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系。
并列义务
-/
def check_30e7bc99428b_3 : Clause := .both "生态环境主管部门" "建立、完善环境信用管理体系和环境守信激励、失信惩戒机制" "纳入统一的社会信用体系"
theorem rule_30e7bc99428b_3 (f : Key → Fact) :
    evaluate check_30e7bc99428b_3 f = .opposed ↔ Opposed check_30e7bc99428b_3 f :=
  opposed_iff _ _
example : probes check_30e7bc99428b_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第九条（节选）　市、县级人民政府及其工业和信息化主管部门应当将工业遗产保护与利用纳入相关规划，并与国土空间规划相衔接。
并列义务
-/
def check_ea45c1d5c9d0_9 : Clause := .both "市、县级人民政府及其工业和信息化主管部门" "将工业遗产保护与利用纳入相关规划" "与国土空间规划相衔接"
theorem rule_ea45c1d5c9d0_9 (f : Key → Fact) :
    evaluate check_ea45c1d5c9d0_9 f = .opposed ↔ Opposed check_ea45c1d5c9d0_9 f :=
  opposed_iff _ _
example : probes check_ea45c1d5c9d0_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十二条（节选）　采用政府和社会资本合作模式投资建设市政工程设施的，应当就市政工程设施的建设、养护、维修等工作作出明确约定。
条件义务
-/
def check_935e61382b9c_12 : Clause := .duty "采用政府和社会资本合作模式投资建设市政工程设施的" "" "就市政工程设施的建设、养护、维修等工作作出明确约定"
theorem rule_935e61382b9c_12 (f : Key → Fact) :
    evaluate check_935e61382b9c_12 f = .opposed ↔ Opposed check_935e61382b9c_12 f :=
  opposed_iff _ _
example : probes check_935e61382b9c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十条（节选）　设在城市道路上各种管线的检查井、箱盖或者城市道路附属设施缺损的，产权单位或者养护维护单位应当及时补缺或者修复。
条件义务
-/
def check_935e61382b9c_20 : Clause := .duty "设在城市道路上各种管线的检查井、箱盖或者城市道路附属设施缺损的" "产权单位或者养护维护单位" "及时补缺或者修复"
theorem rule_935e61382b9c_20 (f : Key → Fact) :
    evaluate check_935e61382b9c_20 f = .opposed ↔ Opposed check_935e61382b9c_20 f :=
  opposed_iff _ _
example : probes check_935e61382b9c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第三十五条（节选）　确需拆除、迁移、改动城市道路照明设施的，应当到行政审批部门办理批准手续。
条件义务
-/
def check_935e61382b9c_35 : Clause := .duty "确需拆除、迁移、改动城市道路照明设施的" "" "到行政审批部门办理批准手续"
theorem rule_935e61382b9c_35 (f : Key → Fact) :
    evaluate check_935e61382b9c_35 f = .opposed ↔ Opposed check_935e61382b9c_35 f :=
  opposed_iff _ _
example : probes check_935e61382b9c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三十三条（节选）　服务对象在接受志愿服务过程中对志愿者造成损害的，志愿服务组织应当支持并帮助受损害的志愿者依法向有关的服务对象和有关部门主张合法权利。
条件义务
-/
def check_871dc37d252a_33 : Clause := .duty "服务对象在接受志愿服务过程中对志愿者造成损害的" "志愿服务组织" "支持并帮助受损害的志愿者依法向有关的服务对象和有关部门主张合法权利"
theorem rule_871dc37d252a_33 (f : Key → Fact) :
    evaluate check_871dc37d252a_33 f = .opposed ↔ Opposed check_871dc37d252a_33 f :=
  opposed_iff _ _
example : probes check_871dc37d252a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第七条（节选）　确需建设必要的基础设施和公共服务设施的，应当符合截瘫疗养院保护要求。
条件义务
-/
def check_b49eaeb42fd1_7 : Clause := .duty "确需建设必要的基础设施和公共服务设施的" "" "符合截瘫疗养院保护要求"
theorem rule_b49eaeb42fd1_7 (f : Key → Fact) :
    evaluate check_b49eaeb42fd1_7 f = .opposed ↔ Opposed check_b49eaeb42fd1_7 f :=
  opposed_iff _ _
example : probes check_b49eaeb42fd1_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第八条（节选）　涉及截瘫疗养院规划建设发生变化的，市人民政府应当及时向市人民代表大会常务委员会报告。
条件义务
-/
def check_b49eaeb42fd1_8 : Clause := .duty "涉及截瘫疗养院规划建设发生变化的" "市人民政府" "及时向市人民代表大会常务委员会报告"
theorem rule_b49eaeb42fd1_8 (f : Key → Fact) :
    evaluate check_b49eaeb42fd1_8 f = .opposed ↔ Opposed check_b49eaeb42fd1_8 f :=
  opposed_iff _ _
example : probes check_b49eaeb42fd1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第九条（节选）　非住宅需要改变原登记的基本单元转让的，应当依法办理不动产变更登记后进行。
条件义务
-/
def check_988c0010ec3c_9 : Clause := .duty "非住宅需要改变原登记的基本单元转让的" "" "依法办理不动产变更登记后进行"
theorem rule_988c0010ec3c_9 (f : Key → Fact) :
    evaluate check_988c0010ec3c_9 f = .opposed ↔ Opposed check_988c0010ec3c_9 f :=
  opposed_iff _ _
example : probes check_988c0010ec3c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三十三条（节选）　房地产抵押合同需要变更内容或者解除的，抵押当事人应当共同申请办理。
条件义务
-/
def check_988c0010ec3c_33 : Clause := .duty "房地产抵押合同需要变更内容或者解除的" "抵押当事人" "共同申请办理"
theorem rule_988c0010ec3c_33 (f : Key → Fact) :
    evaluate check_988c0010ec3c_33 f = .opposed ↔ Opposed check_988c0010ec3c_33 f :=
  opposed_iff _ _
example : probes check_988c0010ec3c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十三条（节选）　港口岸线实际使用人发生改变或者改变岸线用途、超过期限继续使用港口岸线的，应当依法办理变更或者延续手续。
条件义务
-/
def check_931d96bd138a_13 : Clause := .duty "港口岸线实际使用人发生改变或者改变岸线用途、超过期限继续使用港口岸线的" "" "依法办理变更或者延续手续"
theorem rule_931d96bd138a_13 (f : Key → Fact) :
    evaluate check_931d96bd138a_13 f = .opposed ↔ Opposed check_931d96bd138a_13 f :=
  opposed_iff _ _
example : probes check_931d96bd138a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二十二条（节选）　港口经营人应当遵守国家有关港口经营价格和收费的规定，并依法在其经营场所公布经营服务收费项目和收费标准。
并列义务
-/
def check_931d96bd138a_22 : Clause := .both "港口经营人" "遵守国家有关港口经营价格和收费的规定" "依法在其经营场所公布经营服务收费项目和收费标准"
theorem rule_931d96bd138a_22 (f : Key → Fact) :
    evaluate check_931d96bd138a_22 f = .opposed ↔ Opposed check_931d96bd138a_22 f :=
  opposed_iff _ _
example : probes check_931d96bd138a_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十二条（节选）　业主对公示内容提出异议的，物业服务人应当及时予以答复。
条件义务
-/
def check_25c00395baee_52 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "及时予以答复"
theorem rule_25c00395baee_52 (f : Key → Fact) :
    evaluate check_25c00395baee_52 f = .opposed ↔ Opposed check_25c00395baee_52 f :=
  opposed_iff _ _
example : probes check_25c00395baee_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十三条（节选）　物业服务人收取物业服务费后提供服务满一年的，物业所在地的住房城乡建设主管部门应当对其服务等级标准、收费标准等情况进行检查核实。
条件义务
-/
def check_25c00395baee_53 : Clause := .duty "物业服务人收取物业服务费后提供服务满一年的" "物业所在地的住房城乡建设主管部门" "对其服务等级标准、收费标准等情况进行检查核实"
theorem rule_25c00395baee_53 (f : Key → Fact) :
    evaluate check_25c00395baee_53 f = .opposed ↔ Opposed check_25c00395baee_53 f :=
  opposed_iff _ _
example : probes check_25c00395baee_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十五条（节选）　按照国家有关规定需要签订装饰装修管理服务协议的，应当签订协议。
条件义务
-/
def check_25c00395baee_65 : Clause := .duty "按照国家有关规定需要签订装饰装修管理服务协议的" "" "签订协议"
theorem rule_25c00395baee_65 (f : Key → Fact) :
    evaluate check_25c00395baee_65 f = .opposed ↔ Opposed check_25c00395baee_65 f :=
  opposed_iff _ _
example : probes check_25c00395baee_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十条（节选）　企业事业单位应当依法制定突发环境事件应急预案，并报生态环境主管部门和有关部门备案。
并列义务
-/
def check_f9474c35c808_40 : Clause := .both "企业事业单位" "依法制定突发环境事件应急预案" "报生态环境主管部门和有关部门备案"
theorem rule_f9474c35c808_40 (f : Key → Fact) :
    evaluate check_f9474c35c808_40 f = .opposed ↔ Opposed check_f9474c35c808_40 f :=
  opposed_iff _ _
example : probes check_f9474c35c808_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第十六条（节选）　对于超出派送范围的，快递企业应当以价目表、报价单等书面方式主动向用户公示超派服务价格及标准。
条件义务
-/
def check_6489091798a8_16 : Clause := .duty "对于超出派送范围的" "快递企业" "以价目表、报价单等书面方式主动向用户公示超派服务价格及标准"
theorem rule_6489091798a8_16 (f : Key → Fact) :
    evaluate check_6489091798a8_16 f = .opposed ↔ Opposed check_6489091798a8_16 f :=
  opposed_iff _ _
example : probes check_6489091798a8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第十七条（节选）　用户愿意做保价的，应当在相应位置签字确认。
条件义务
-/
def check_6489091798a8_17 : Clause := .duty "用户愿意做保价的" "" "在相应位置签字确认"
theorem rule_6489091798a8_17 (f : Key → Fact) :
    evaluate check_6489091798a8_17 f = .opposed ↔ Opposed check_6489091798a8_17 f :=
  opposed_iff _ _
example : probes check_6489091798a8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十一条（节选）　对自行安置确有困难的，受灾地区人民政府应当通过搭建帐篷、篷布房、活动板房或者借用公房、体育场馆、人防工程等公共场所作为临时性过渡安置点集中安置受灾人员。
条件义务
-/
def check_bd806be771ec_41 : Clause := .duty "对自行安置确有困难的" "受灾地区人民政府" "通过搭建帐篷、篷布房、活动板房或者借用公房、体育场馆、人防工程等公共场所作为临时性过渡安置点集中安置受灾人员"
theorem rule_bd806be771ec_41 (f : Key → Fact) :
    evaluate check_bd806be771ec_41 f = .opposed ↔ Opposed check_bd806be771ec_41 f :=
  opposed_iff _ _
example : probes check_bd806be771ec_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十四条（节选）　如果确需改变用途的，应当征得捐赠人的同意。
条件义务
-/
def check_bd806be771ec_44 : Clause := .duty "如果确需改变用途的" "" "征得捐赠人的同意"
theorem rule_bd806be771ec_44 (f : Key → Fact) :
    evaluate check_bd806be771ec_44 f = .opposed ↔ Opposed check_bd806be771ec_44 f :=
  opposed_iff _ _
example : probes check_bd806be771ec_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第九条（节选）　市、县（市、区）人民政府地震工作主管部门应当制定本行政区域内地震监测方案，并组织实施。
并列义务
-/
def check_514c960d3cd1_9 : Clause := .both "市、县（市、区）人民政府地震工作主管部门" "制定本行政区域内地震监测方案" "组织实施"
theorem rule_514c960d3cd1_9 (f : Key → Fact) :
    evaluate check_514c960d3cd1_9 f = .opposed ↔ Opposed check_514c960d3cd1_9 f :=
  opposed_iff _ _
example : probes check_514c960d3cd1_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十五条（节选）　建设公路、桥梁需要穿越保护区的，交通运输部门应当监督建设单位或者管理单位设置隔离防护设施和事故应急处置设施。
条件义务
-/
def check_481b91635ff2_15 : Clause := .duty "建设公路、桥梁需要穿越保护区的" "交通运输部门" "监督建设单位或者管理单位设置隔离防护设施和事故应急处置设施"
theorem rule_481b91635ff2_15 (f : Key → Fact) :
    evaluate check_481b91635ff2_15 f = .opposed ↔ Opposed check_481b91635ff2_15 f :=
  opposed_iff _ _
example : probes check_481b91635ff2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十六条（节选）　未成年人的父母或者其他监护人、学校、村（居）民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当及时向公安机关报告。
条件义务
-/
def check_81ba530044de_26 : Clause := .duty "未成年人的父母或者其他监护人、学校、村（居）民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "及时向公安机关报告"
theorem rule_81ba530044de_26 (f : Key → Fact) :
    evaluate check_81ba530044de_26 f = .opposed ↔ Opposed check_81ba530044de_26 f :=
  opposed_iff _ _
example : probes check_81ba530044de_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
