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

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十二条（节选）　由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_6debdb6cee23_22 : Clause := .duty "由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_6debdb6cee23_22 (f : Key → Fact) :
    evaluate check_6debdb6cee23_22 f = .opposed ↔ Opposed check_6debdb6cee23_22 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十六条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_6debdb6cee23_26 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_6debdb6cee23_26 (f : Key → Fact) :
    evaluate check_6debdb6cee23_26 f = .opposed ↔ Opposed check_6debdb6cee23_26 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6debdb6cee23_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_6debdb6cee23_36 (f : Key → Fact) :
    evaluate check_6debdb6cee23_36 f = .opposed ↔ Opposed check_6debdb6cee23_36 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十五条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_6debdb6cee23_45 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_6debdb6cee23_45 (f : Key → Fact) :
    evaluate check_6debdb6cee23_45 f = .opposed ↔ Opposed check_6debdb6cee23_45 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_6debdb6cee23_70 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_6debdb6cee23_70 (f : Key → Fact) :
    evaluate check_6debdb6cee23_70 f = .opposed ↔ Opposed check_6debdb6cee23_70 f :=
  opposed_iff _ _
example : probes check_6debdb6cee23_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，市人民政府、南广河流域县级人民政府自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_3e0cae0666fa_10 : Clause := .ban "对不符合国土空间用途管制要求的" "市人民政府、南广河流域县级人民政府自然资源主管部门" "办理规划许可"
theorem rule_3e0cae0666fa_10 (f : Key → Fact) :
    evaluate check_3e0cae0666fa_10 f = .opposed ↔ Opposed check_3e0cae0666fa_10 f :=
  opposed_iff _ _
example : probes check_3e0cae0666fa_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十六条（节选）　未列入地下管线年度建设维护计划的，不得开工建设。
条件禁止
-/
def check_5791222809b9_16 : Clause := .ban "未列入地下管线年度建设维护计划的" "" "开工建设"
theorem rule_5791222809b9_16 (f : Key → Fact) :
    evaluate check_5791222809b9_16 f = .opposed ↔ Opposed check_5791222809b9_16 f :=
  opposed_iff _ _
example : probes check_5791222809b9_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十九条（节选）　地下管线工程需要占用、挖掘城市道路的，建设单位应当向地下管线所在地县级以上人民政府市政工程行政主管部门、公安交通管理部门依法申请办理审批手续。
条件义务
-/
def check_5791222809b9_19 : Clause := .duty "地下管线工程需要占用、挖掘城市道路的" "建设单位" "向地下管线所在地县级以上人民政府市政工程行政主管部门、公安交通管理部门依法申请办理审批手续"
theorem rule_5791222809b9_19 (f : Key → Fact) :
    evaluate check_5791222809b9_19 f = .opposed ↔ Opposed check_5791222809b9_19 f :=
  opposed_iff _ _
example : probes check_5791222809b9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十七条（节选）　国家机关决策、不动产登记和社会公益事业需要运用地下管线相关信息的，城建档案管理机构应当无偿提供。
条件义务
-/
def check_5791222809b9_37 : Clause := .duty "国家机关决策、不动产登记和社会公益事业需要运用地下管线相关信息的" "城建档案管理机构" "无偿提供"
theorem rule_5791222809b9_37 (f : Key → Fact) :
    evaluate check_5791222809b9_37 f = .opposed ↔ Opposed check_5791222809b9_37 f :=
  opposed_iff _ _
example : probes check_5791222809b9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十条（节选）　市、县级人民政府应当组织自然资源和城镇绿化建设管理等部门编制城镇绿化规划，并纳入国土空间规划。
并列义务
-/
def check_861b96fa9ff0_10 : Clause := .both "市、县级人民政府" "组织自然资源和城镇绿化建设管理等部门编制城镇绿化规划" "纳入国土空间规划"
theorem rule_861b96fa9ff0_10 (f : Key → Fact) :
    evaluate check_861b96fa9ff0_10 f = .opposed ↔ Opposed check_861b96fa9ff0_10 f :=
  opposed_iff _ _
example : probes check_861b96fa9ff0_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十二条（节选）　因调整绿线减少规划绿地的，应当就近补足相同等级、面积的绿地规划用地。
条件义务
-/
def check_861b96fa9ff0_12 : Clause := .duty "因调整绿线减少规划绿地的" "" "就近补足相同等级、面积的绿地规划用地"
theorem rule_861b96fa9ff0_12 (f : Key → Fact) :
    evaluate check_861b96fa9ff0_12 f = .opposed ↔ Opposed check_861b96fa9ff0_12 f :=
  opposed_iff _ _
example : probes check_861b96fa9ff0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第二十一条（节选）　高架桥、立交桥、人行天桥等市政公用设施具备立体绿化条件的，应当按照相关标准和技术规范实施立体绿化。
条件义务
-/
def check_861b96fa9ff0_21 : Clause := .duty "高架桥、立交桥、人行天桥等市政公用设施具备立体绿化条件的" "" "按照相关标准和技术规范实施立体绿化"
theorem rule_861b96fa9ff0_21 (f : Key → Fact) :
    evaluate check_861b96fa9ff0_21 f = .opposed ↔ Opposed check_861b96fa9ff0_21 f :=
  opposed_iff _ _
example : probes check_861b96fa9ff0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十八条（节选）　市、县级精神文明建设工作指导机构和有关部门应当组织开展各类道德先进人物推选等活动，并按规定给予表扬奖励。
并列义务
-/
def check_614c6c0a2801_38 : Clause := .both "市、县级精神文明建设工作指导机构和有关部门" "组织开展各类道德先进人物推选等活动" "按规定给予表扬奖励"
theorem rule_614c6c0a2801_38 (f : Key → Fact) :
    evaluate check_614c6c0a2801_38 f = .opposed ↔ Opposed check_614c6c0a2801_38 f :=
  opposed_iff _ _
example : probes check_614c6c0a2801_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第四十条（节选）　市、县级精神文明建设工作指导机构应当检查、考核文明行为促进工作落实情况，并进行定期评估和通报。
并列义务
-/
def check_614c6c0a2801_40 : Clause := .both "市、县级精神文明建设工作指导机构" "检查、考核文明行为促进工作落实情况" "进行定期评估和通报"
theorem rule_614c6c0a2801_40 (f : Key → Fact) :
    evaluate check_614c6c0a2801_40 f = .opposed ↔ Opposed check_614c6c0a2801_40 f :=
  opposed_iff _ _
example : probes check_614c6c0a2801_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十条（节选）　确需调整的，应当报原批准机关审批。
条件义务
-/
def check_2cebf5a3fb07_10 : Clause := .duty "确需调整的" "" "报原批准机关审批"
theorem rule_2cebf5a3fb07_10 (f : Key → Fact) :
    evaluate check_2cebf5a3fb07_10 f = .opposed ↔ Opposed check_2cebf5a3fb07_10 f :=
  opposed_iff _ _
example : probes check_2cebf5a3fb07_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十三条（节选）　建筑物配建停车场不符合规划、不满足配建标准的，自然资源规划部门不得进行规划许可和规划核实。
条件禁止
-/
def check_2cebf5a3fb07_13 : Clause := .ban "建筑物配建停车场不符合规划、不满足配建标准的" "自然资源规划部门" "进行规划许可和规划核实"
theorem rule_2cebf5a3fb07_13 (f : Key → Fact) :
    evaluate check_2cebf5a3fb07_13 f = .opposed ↔ Opposed check_2cebf5a3fb07_13 f :=
  opposed_iff _ _
example : probes check_2cebf5a3fb07_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第七条（节选）　市、翠屏区人民政府应当将李庄古镇保护纳入本级国民经济和社会发展规划，并将保护相关经费纳入本级财政预算。
并列义务
-/
def check_d25f127fa427_7 : Clause := .both "市、翠屏区人民政府" "将李庄古镇保护纳入本级国民经济和社会发展规划" "将保护相关经费纳入本级财政预算"
theorem rule_d25f127fa427_7 (f : Key → Fact) :
    evaluate check_d25f127fa427_7 f = .opposed ↔ Opposed check_d25f127fa427_7 f :=
  opposed_iff _ _
example : probes check_d25f127fa427_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第八条（节选）　确需调整的，应当按原批准程序报批。
条件义务
-/
def check_bc812ecb41d5_8 : Clause := .duty "确需调整的" "" "按原批准程序报批"
theorem rule_bc812ecb41d5_8 (f : Key → Fact) :
    evaluate check_bc812ecb41d5_8 f = .opposed ↔ Opposed check_bc812ecb41d5_8 f :=
  opposed_iff _ _
example : probes check_bc812ecb41d5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第十四条（节选）　公安机关交通管理部门应当将电动自行车登记的条件、程序和需要提交的材料等向社会公布，并在登记场所宣传道路交通安全驾驶相关知识。
并列义务
-/
def check_9c7c73fd3ca0_14 : Clause := .both "公安机关交通管理部门" "将电动自行车登记的条件、程序和需要提交的材料等向社会公布" "在登记场所宣传道路交通安全驾驶相关知识"
theorem rule_9c7c73fd3ca0_14 (f : Key → Fact) :
    evaluate check_9c7c73fd3ca0_14 f = .opposed ↔ Opposed check_9c7c73fd3ca0_14 f :=
  opposed_iff _ _
example : probes check_9c7c73fd3ca0_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第五条（节选）　市、县级人民政府应当将白酒历史文化保护纳入本级国民经济和社会发展规划，并将保护相关工作经费纳入本级财政预算。
并列义务
-/
def check_bfd71880517c_5 : Clause := .both "市、县级人民政府" "将白酒历史文化保护纳入本级国民经济和社会发展规划" "将保护相关工作经费纳入本级财政预算"
theorem rule_bfd71880517c_5 (f : Key → Fact) :
    evaluate check_bfd71880517c_5 f = .opposed ↔ Opposed check_bfd71880517c_5 f :=
  opposed_iff _ _
example : probes check_bfd71880517c_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十二条（节选）　确需修改的，应当按照原编制和批准程序办理。
条件义务
-/
def check_17c773133541_12 : Clause := .duty "确需修改的" "" "按照原编制和批准程序办理"
theorem rule_17c773133541_12 (f : Key → Fact) :
    evaluate check_17c773133541_12 f = .opposed ↔ Opposed check_17c773133541_12 f :=
  opposed_iff _ _
example : probes check_17c773133541_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第三十六条（节选）　依法需申请领取污水排入排水管网许可证的，应当申请领取许可证并按照要求排放污水。
条件义务
-/
def check_f07a1a038f03_36 : Clause := .duty "依法需申请领取污水排入排水管网许可证的" "" "申请领取许可证并按照要求排放污水"
theorem rule_f07a1a038f03_36 (f : Key → Fact) :
    evaluate check_f07a1a038f03_36 f = .opposed ↔ Opposed check_f07a1a038f03_36 f :=
  opposed_iff _ _
example : probes check_f07a1a038f03_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十一条（节选）　无相应权属证书或者文件的，不得提供房地产经纪服务。
条件禁止
-/
def check_dbf9364c4ded_11 : Clause := .ban "无相应权属证书或者文件的" "" "提供房地产经纪服务"
theorem rule_dbf9364c4ded_11 (f : Key → Fact) :
    evaluate check_dbf9364c4ded_11 f = .opposed ↔ Opposed check_dbf9364c4ded_11 f :=
  opposed_iff _ _
example : probes check_dbf9364c4ded_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十二条（节选）　装饰装修企业、个人明知是违法建设的，不得施工。
条件禁止
-/
def check_dbf9364c4ded_12 : Clause := .ban "装饰装修企业、个人明知是违法建设的" "" "施工"
theorem rule_dbf9364c4ded_12 (f : Key → Fact) :
    evaluate check_dbf9364c4ded_12 f = .opposed ↔ Opposed check_dbf9364c4ded_12 f :=
  opposed_iff _ _
example : probes check_dbf9364c4ded_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二十一条（节选）　违法建设当事人逾期不拆除的，查处机关应当依法履行催告、公告等程序。
条件义务
-/
def check_dbf9364c4ded_21 : Clause := .duty "违法建设当事人逾期不拆除的" "查处机关" "依法履行催告、公告等程序"
theorem rule_dbf9364c4ded_21 (f : Key → Fact) :
    evaluate check_dbf9364c4ded_21 f = .opposed ↔ Opposed check_dbf9364c4ded_21 f :=
  opposed_iff _ _
example : probes check_dbf9364c4ded_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
