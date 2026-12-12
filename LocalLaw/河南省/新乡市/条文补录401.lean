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

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十八条（节选）　传统村落村民经批准异地建造住宅的，应当与村民委员会依法就原宅基地上的房屋处置达成协议。
条件义务
-/
def check_1cb0576e86c9_18 : Clause := .duty "传统村落村民经批准异地建造住宅的" "" "与村民委员会依法就原宅基地上的房屋处置达成协议"
theorem rule_1cb0576e86c9_18 (f : Key → Fact) :
    evaluate check_1cb0576e86c9_18 f = .opposed ↔ Opposed check_1cb0576e86c9_18 f :=
  opposed_iff _ _
example : probes check_1cb0576e86c9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第七条（节选）　有关部门应当对举报、投诉事项依法及时查处，并对举报人、投诉人的个人信息予以保密。
并列义务
-/
def check_01f1c77c94f8_7 : Clause := .both "有关部门" "对举报、投诉事项依法及时查处" "对举报人、投诉人的个人信息予以保密"
theorem rule_01f1c77c94f8_7 (f : Key → Fact) :
    evaluate check_01f1c77c94f8_7 f = .opposed ↔ Opposed check_01f1c77c94f8_7 f :=
  opposed_iff _ _
example : probes check_01f1c77c94f8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十二条（节选）　县（市）、区古树名木主管部门应当在古树名木周围设置保护标牌，并根据实际需要设置保护围栏、排水沟、支撑架、避雷装置等保护设施。
并列义务
-/
def check_41c80db29a2b_12 : Clause := .both "县（市）、区古树名木主管部门" "在古树名木周围设置保护标牌" "根据实际需要设置保护围栏、排水沟、支撑架、避雷装置等保护设施"
theorem rule_41c80db29a2b_12 (f : Key → Fact) :
    evaluate check_41c80db29a2b_12 f = .opposed ↔ Opposed check_41c80db29a2b_12 f :=
  opposed_iff _ _
example : probes check_41c80db29a2b_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十四条（节选）　养护责任人发生变更的，应当重新签订养护协议。
条件义务
-/
def check_41c80db29a2b_14 : Clause := .duty "养护责任人发生变更的" "" "重新签订养护协议"
theorem rule_41c80db29a2b_14 (f : Key → Fact) :
    evaluate check_41c80db29a2b_14 f = .opposed ↔ Opposed check_41c80db29a2b_14 f :=
  opposed_iff _ _
example : probes check_41c80db29a2b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十九条（节选）　已经建成的公共厕所未达到环境卫生设施设置标准的，应当逐步改造达到标准。
条件义务
-/
def check_c7acdcf67786_29 : Clause := .duty "已经建成的公共厕所未达到环境卫生设施设置标准的" "" "逐步改造达到标准"
theorem rule_c7acdcf67786_29 (f : Key → Fact) :
    evaluate check_c7acdcf67786_29 f = .opposed ↔ Opposed check_c7acdcf67786_29 f :=
  opposed_iff _ _
example : probes check_c7acdcf67786_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第六条（节选）　市人民政府应当制定建筑垃圾分类处理规范，并向社会公布。
并列义务
-/
def check_fc7c392e9bd1_6 : Clause := .both "市人民政府" "制定建筑垃圾分类处理规范" "向社会公布"
theorem rule_fc7c392e9bd1_6 (f : Key → Fact) :
    evaluate check_fc7c392e9bd1_6 f = .opposed ↔ Opposed check_fc7c392e9bd1_6 f :=
  opposed_iff _ _
example : probes check_fc7c392e9bd1_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十五条（节选）　用地单位应当按照要求落实处置、保护措施，并接受城市绿化行政主管部门的监督。
并列义务
-/
def check_bb090d543ca6_35 : Clause := .both "用地单位" "按照要求落实处置、保护措施" "接受城市绿化行政主管部门的监督"
theorem rule_bb090d543ca6_35 (f : Key → Fact) :
    evaluate check_bb090d543ca6_35 f = .opposed ↔ Opposed check_bb090d543ca6_35 f :=
  opposed_iff _ _
example : probes check_bb090d543ca6_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十二条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_91996095d3f3_22 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_91996095d3f3_22 (f : Key → Fact) :
    evaluate check_91996095d3f3_22 f = .opposed ↔ Opposed check_91996095d3f3_22 f :=
  opposed_iff _ _
example : probes check_91996095d3f3_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十三条（节选）　设计用途为餐厅、厨房、卫生间、阳台、过厅、过道、地下储藏室等其他非居住空间的，不得供人员居住。
条件禁止
-/
def check_589576e42ca4_33 : Clause := .ban "设计用途为餐厅、厨房、卫生间、阳台、过厅、过道、地下储藏室等其他非居住空间的" "" "供人员居住"
theorem rule_589576e42ca4_33 (f : Key → Fact) :
    evaluate check_589576e42ca4_33 f = .opposed ↔ Opposed check_589576e42ca4_33 f :=
  opposed_iff _ _
example : probes check_589576e42ca4_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第二十条（节选）　利用公共载体、公共空间等公共资源设置户外商业广告的，应当通过招标、拍卖等公平竞争方式取得使用权。
条件义务
-/
def check_fc66f68e80e6_20 : Clause := .duty "利用公共载体、公共空间等公共资源设置户外商业广告的" "" "通过招标、拍卖等公平竞争方式取得使用权"
theorem rule_fc66f68e80e6_20 (f : Key → Fact) :
    evaluate check_fc66f68e80e6_20 f = .opposed ↔ Opposed check_fc66f68e80e6_20 f :=
  opposed_iff _ _
example : probes check_fc66f68e80e6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第二十一条（节选）　需要张贴户外广告的，应当张贴在公共信息栏等规划设置范围内。
条件义务
-/
def check_fc66f68e80e6_21 : Clause := .duty "需要张贴户外广告的" "" "张贴在公共信息栏等规划设置范围内"
theorem rule_fc66f68e80e6_21 (f : Key → Fact) :
    evaluate check_fc66f68e80e6_21 f = .opposed ↔ Opposed check_fc66f68e80e6_21 f :=
  opposed_iff _ _
example : probes check_fc66f68e80e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十四条（节选）　政务服务工作人员周末、节假日提供政务服务的，应当按照规定给予相应补助或者补休。
条件义务
-/
def check_2ddb49be5c22_14 : Clause := .duty "政务服务工作人员周末、节假日提供政务服务的" "" "按照规定给予相应补助或者补休"
theorem rule_2ddb49be5c22_14 (f : Key → Fact) :
    evaluate check_2ddb49be5c22_14 f = .opposed ↔ Opposed check_2ddb49be5c22_14 f :=
  opposed_iff _ _
example : probes check_2ddb49be5c22_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十九条（节选）　已收取申请材料或者通过部门间共享能够获取规范化电子材料的，不得要求申请人重复提交材料。
条件禁止
-/
def check_2ddb49be5c22_19 : Clause := .ban "已收取申请材料或者通过部门间共享能够获取规范化电子材料的" "" "要求申请人重复提交材料"
theorem rule_2ddb49be5c22_19 (f : Key → Fact) :
    evaluate check_2ddb49be5c22_19 f = .opposed ↔ Opposed check_2ddb49be5c22_19 f :=
  opposed_iff _ _
example : probes check_2ddb49be5c22_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十一条（节选）　确需变更的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_1804721f0bae_11 : Clause := .duty "确需变更的" "" "按照规划编制程序报原批准机关批准"
theorem rule_1804721f0bae_11 (f : Key → Fact) :
    evaluate check_1804721f0bae_11 f = .opposed ↔ Opposed check_1804721f0bae_11 f :=
  opposed_iff _ _
example : probes check_1804721f0bae_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十七条（节选）　未能按时办结的，应当向分流、交办事项的网格化服务管理机构书面说明原因。
条件义务
-/
def check_b000c7a555cc_17 : Clause := .duty "未能按时办结的" "" "向分流、交办事项的网格化服务管理机构书面说明原因"
theorem rule_b000c7a555cc_17 (f : Key → Fact) :
    evaluate check_b000c7a555cc_17 f = .opposed ↔ Opposed check_b000c7a555cc_17 f :=
  opposed_iff _ _
example : probes check_b000c7a555cc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_31d9dd2d0ee7_13 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_31d9dd2d0ee7_13 (f : Key → Fact) :
    evaluate check_31d9dd2d0ee7_13 f = .opposed ↔ Opposed check_31d9dd2d0ee7_13 f :=
  opposed_iff _ _
example : probes check_31d9dd2d0ee7_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十九条（节选）　具备分户用热计量条件的，热经营企业应当按照分户计量的方式收费。
条件义务
-/
def check_31d9dd2d0ee7_19 : Clause := .duty "具备分户用热计量条件的" "热经营企业" "按照分户计量的方式收费"
theorem rule_31d9dd2d0ee7_19 (f : Key → Fact) :
    evaluate check_31d9dd2d0ee7_19 f = .opposed ↔ Opposed check_31d9dd2d0ee7_19 f :=
  opposed_iff _ _
example : probes check_31d9dd2d0ee7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十一条（节选）　连续停热十二小时以上的，热经营企业应当根据停热时间相应减收热费。
条件义务
-/
def check_31d9dd2d0ee7_21 : Clause := .duty "连续停热十二小时以上的" "热经营企业" "根据停热时间相应减收热费"
theorem rule_31d9dd2d0ee7_21 (f : Key → Fact) :
    evaluate check_31d9dd2d0ee7_21 f = .opposed ↔ Opposed check_31d9dd2d0ee7_21 f :=
  opposed_iff _ _
example : probes check_31d9dd2d0ee7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第三十一条（节选）　热生产企业、热经营企业应当对供热管网、热力站等重要供热设施设置明显、统一的安全警示标志，并采取相应的安全保障措施。
并列义务
-/
def check_31d9dd2d0ee7_31 : Clause := .both "热生产企业、热经营企业" "对供热管网、热力站等重要供热设施设置明显、统一的安全警示标志" "采取相应的安全保障措施"
theorem rule_31d9dd2d0ee7_31 (f : Key → Fact) :
    evaluate check_31d9dd2d0ee7_31 f = .opposed ↔ Opposed check_31d9dd2d0ee7_31 f :=
  opposed_iff _ _
example : probes check_31d9dd2d0ee7_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第三十三条（节选）　因工程建设确需改建、拆除、迁移供热设施的，建设单位应当与热经营企业协商确定方案报集中供热主管部门同意后方可施工。
条件义务
-/
def check_31d9dd2d0ee7_33 : Clause := .duty "因工程建设确需改建、拆除、迁移供热设施的" "建设单位" "与热经营企业协商确定方案报集中供热主管部门同意后方可施工"
theorem rule_31d9dd2d0ee7_33 (f : Key → Fact) :
    evaluate check_31d9dd2d0ee7_33 f = .opposed ↔ Opposed check_31d9dd2d0ee7_33 f :=
  opposed_iff _ _
example : probes check_31d9dd2d0ee7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
