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

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十一条（节选）　不具备自行处理条件的，应当投放至建筑垃圾收纳场所或者临时堆放点。
条件义务
-/
def check_d3b3ec594ca7_21 : Clause := .duty "不具备自行处理条件的" "" "投放至建筑垃圾收纳场所或者临时堆放点"
theorem rule_d3b3ec594ca7_21 (f : Key → Fact) :
    evaluate check_d3b3ec594ca7_21 f = .opposed ↔ Opposed check_d3b3ec594ca7_21 f :=
  opposed_iff _ _
example : probes check_d3b3ec594ca7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十四条（节选）　不能自行处理的，应当投放至专门的收纳场所或者交售农作物秸秆综合利用经营者处理。
条件义务
-/
def check_d3b3ec594ca7_24 : Clause := .duty "不能自行处理的" "" "投放至专门的收纳场所或者交售农作物秸秆综合利用经营者处理"
theorem rule_d3b3ec594ca7_24 (f : Key → Fact) :
    evaluate check_d3b3ec594ca7_24 f = .opposed ↔ Opposed check_d3b3ec594ca7_24 f :=
  opposed_iff _ _
example : probes check_d3b3ec594ca7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十五条（节选）　不能自行就地就近消纳处理的，应当投放至专门的易腐垃圾和有机废弃物处理设施。
条件义务
-/
def check_d3b3ec594ca7_25 : Clause := .duty "不能自行就地就近消纳处理的" "" "投放至专门的易腐垃圾和有机废弃物处理设施"
theorem rule_d3b3ec594ca7_25 (f : Key → Fact) :
    evaluate check_d3b3ec594ca7_25 f = .opposed ↔ Opposed check_d3b3ec594ca7_25 f :=
  opposed_iff _ _
example : probes check_d3b3ec594ca7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十一条（节选）　由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_a86a5b2b49ea_21 : Clause := .duty "由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_a86a5b2b49ea_21 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_21 f = .opposed ↔ Opposed check_a86a5b2b49ea_21 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十六条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_a86a5b2b49ea_26 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_a86a5b2b49ea_26 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_26 f = .opposed ↔ Opposed check_a86a5b2b49ea_26 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a86a5b2b49ea_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a86a5b2b49ea_36 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_36 f = .opposed ↔ Opposed check_a86a5b2b49ea_36 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十五条（节选）　对有关的专门委员会、常务委员会工作机构的重要审议审查意见没有采纳的，应当向有关的专门委员会、常务委员会工作机构反馈。
条件义务
-/
def check_a86a5b2b49ea_45 : Clause := .duty "对有关的专门委员会、常务委员会工作机构的重要审议审查意见没有采纳的" "" "向有关的专门委员会、常务委员会工作机构反馈"
theorem rule_a86a5b2b49ea_45 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_45 f = .opposed ↔ Opposed check_a86a5b2b49ea_45 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十七条（节选）　同一行政执法主体对同一检查对象实施多项检查的，应当合并一次进行。
条件义务
-/
def check_d43d648e1cc1_17 : Clause := .duty "同一行政执法主体对同一检查对象实施多项检查的" "" "合并一次进行"
theorem rule_d43d648e1cc1_17 (f : Key → Fact) :
    evaluate check_d43d648e1cc1_17 f = .opposed ↔ Opposed check_d43d648e1cc1_17 f :=
  opposed_iff _ _
example : probes check_d43d648e1cc1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十一条（节选）　企业事业单位内部区域未实行雨水、污水分流的，所在单位应当在污水处理主管部门的指导下制定雨水、污水分流改造计划并予以实施。
条件义务
-/
def check_fde7b61664bb_11 : Clause := .duty "企业事业单位内部区域未实行雨水、污水分流的" "所在单位" "在污水处理主管部门的指导下制定雨水、污水分流改造计划并予以实施"
theorem rule_fde7b61664bb_11 (f : Key → Fact) :
    evaluate check_fde7b61664bb_11 f = .opposed ↔ Opposed check_fde7b61664bb_11 f :=
  opposed_iff _ _
example : probes check_fde7b61664bb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十三条（节选）　工业集聚区未建设污水集中处理设施和污水管网的，不得审批和核准增加水污染物排放的建设项目。
条件禁止
-/
def check_fde7b61664bb_13 : Clause := .ban "工业集聚区未建设污水集中处理设施和污水管网的" "" "审批和核准增加水污染物排放的建设项目"
theorem rule_fde7b61664bb_13 (f : Key → Fact) :
    evaluate check_fde7b61664bb_13 f = .opposed ↔ Opposed check_fde7b61664bb_13 f :=
  opposed_iff _ _
example : probes check_fde7b61664bb_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十五条（节选）　市、县级人民政府应当统筹规划建设农村污水处理设施，并保障其正常运行。
并列义务
-/
def check_fde7b61664bb_15 : Clause := .both "市、县级人民政府" "统筹规划建设农村污水处理设施" "保障其正常运行"
theorem rule_fde7b61664bb_15 (f : Key → Fact) :
    evaluate check_fde7b61664bb_15 f = .opposed ↔ Opposed check_fde7b61664bb_15 f :=
  opposed_iff _ _
example : probes check_fde7b61664bb_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第九条（节选）　因特殊情况需要挖掘或者建设的，应当经市、县级人民政府批准。
条件义务
-/
def check_489506208185_9 : Clause := .duty "因特殊情况需要挖掘或者建设的" "" "经市、县级人民政府批准"
theorem rule_489506208185_9 (f : Key → Fact) :
    evaluate check_489506208185_9 f = .opposed ↔ Opposed check_489506208185_9 f :=
  opposed_iff _ _
example : probes check_489506208185_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十一条（节选）　在城市道路开设使用超过六个月的长期或者永久性路口的，应当向自然资源和规划管理部门提出申请。
条件义务
-/
def check_489506208185_11 : Clause := .duty "在城市道路开设使用超过六个月的长期或者永久性路口的" "" "向自然资源和规划管理部门提出申请"
theorem rule_489506208185_11 (f : Key → Fact) :
    evaluate check_489506208185_11 f = .opposed ↔ Opposed check_489506208185_11 f :=
  opposed_iff _ _
example : probes check_489506208185_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十条（节选）　需要占用城市道路设置执法执勤车、邮政车、校车等专用临时停车泊位的，应当经公安机关交通管理部门同意。
条件义务
-/
def check_489506208185_20 : Clause := .duty "需要占用城市道路设置执法执勤车、邮政车、校车等专用临时停车泊位的" "" "经公安机关交通管理部门同意"
theorem rule_489506208185_20 (f : Key → Fact) :
    evaluate check_489506208185_20 f = .opposed ↔ Opposed check_489506208185_20 f :=
  opposed_iff _ _
example : probes check_489506208185_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十一条（节选）　使用城市道路临时停车泊位停放车辆的，应当缴纳车位使用费。
条件义务
-/
def check_489506208185_21 : Clause := .duty "使用城市道路临时停车泊位停放车辆的" "" "缴纳车位使用费"
theorem rule_489506208185_21 (f : Key → Fact) :
    evaluate check_489506208185_21 f = .opposed ↔ Opposed check_489506208185_21 f :=
  opposed_iff _ _
example : probes check_489506208185_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十五条（节选）　因水库功能调整对农业灌溉等用水产生影响的，市或者县级人民政府应当采取补救措施。
条件义务
-/
def check_c5f5dd99b720_15 : Clause := .duty "因水库功能调整对农业灌溉等用水产生影响的" "市或者县级人民政府" "采取补救措施"
theorem rule_c5f5dd99b720_15 (f : Key → Fact) :
    evaluate check_c5f5dd99b720_15 f = .opposed ↔ Opposed check_c5f5dd99b720_15 f :=
  opposed_iff _ _
example : probes check_c5f5dd99b720_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十二条（节选）　饮用水水源保护区内有道路交通、工程管线穿越的，应当建设防撞护栏、事故导流槽和应急池等设施。
条件义务
-/
def check_c5f5dd99b720_22 : Clause := .duty "饮用水水源保护区内有道路交通、工程管线穿越的" "" "建设防撞护栏、事故导流槽和应急池等设施"
theorem rule_c5f5dd99b720_22 (f : Key → Fact) :
    evaluate check_c5f5dd99b720_22 f = .opposed ↔ Opposed check_c5f5dd99b720_22 f :=
  opposed_iff _ _
example : probes check_c5f5dd99b720_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十六条（节选）　饮用水水源污染事故跨行政区域的，所在地人民政府应当及时将有关情况通报可能受污染事故影响地的人民政府和共同的上一级人民政府。
条件义务
-/
def check_c5f5dd99b720_36 : Clause := .duty "饮用水水源污染事故跨行政区域的" "所在地人民政府" "及时将有关情况通报可能受污染事故影响地的人民政府和共同的上一级人民政府"
theorem rule_c5f5dd99b720_36 (f : Key → Fact) :
    evaluate check_c5f5dd99b720_36 f = .opposed ↔ Opposed check_c5f5dd99b720_36 f :=
  opposed_iff _ _
example : probes check_c5f5dd99b720_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十九条（节选）　采用密闭输送设备作业的，应当在装卸处配备使用吸尘、喷淋等设施。
条件义务
-/
def check_8e7a61b3b04c_29 : Clause := .duty "采用密闭输送设备作业的" "" "在装卸处配备使用吸尘、喷淋等设施"
theorem rule_8e7a61b3b04c_29 (f : Key → Fact) :
    evaluate check_8e7a61b3b04c_29 f = .opposed ↔ Opposed check_8e7a61b3b04c_29 f :=
  opposed_iff _ _
example : probes check_8e7a61b3b04c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十九条（节选）　制作图书、影视作品以及开展实景演出等活动需要拍摄、使用石窟的，应当征得文物（石窟）保护管理机构同意。
条件义务
-/
def check_8a715ae5fc2c_19 : Clause := .duty "制作图书、影视作品以及开展实景演出等活动需要拍摄、使用石窟的" "" "征得文物（石窟）保护管理机构同意"
theorem rule_8a715ae5fc2c_19 (f : Key → Fact) :
    evaluate check_8a715ae5fc2c_19 f = .opposed ↔ Opposed check_8a715ae5fc2c_19 f :=
  opposed_iff _ _
example : probes check_8a715ae5fc2c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十八条（节选）　利用石窟进行旅游开发或者宗教活动的，市、县级人民政府文物行政主管部门或者石窟保护管理机构应当定期进行石窟安全评估。
条件义务
-/
def check_8a715ae5fc2c_28 : Clause := .duty "利用石窟进行旅游开发或者宗教活动的" "市、县级人民政府文物行政主管部门或者石窟保护管理机构" "定期进行石窟安全评估"
theorem rule_8a715ae5fc2c_28 (f : Key → Fact) :
    evaluate check_8a715ae5fc2c_28 f = .opposed ↔ Opposed check_8a715ae5fc2c_28 f :=
  opposed_iff _ _
example : probes check_8a715ae5fc2c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
