import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第七条（节选）　市发展改革部门应当每年牵头制定并公布持续优化营商环境任务清单；
逐年办理
-/
def check_1b1079f1390b_7 : Rule := ⟨.period, "市发展改革部门", "每年", "牵头制定并公布持续优化营商环境任务清单"⟩
theorem rule_1b1079f1390b_7 (e : Evidence) :
    review check_1b1079f1390b_7 e = .complete ↔ fulfilled check_1b1079f1390b_7 e :=
  complete_iff check_1b1079f1390b_7 e
example : tests check_1b1079f1390b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十三条（节选）　生态环境主管部门应当会同发展改革、工业和信息化等部门加强统筹协调、指导和监督。
会同办理
-/
def check_1b1079f1390b_43 : Rule := ⟨.joint, "生态环境主管部门", "会同发展改革、工业和信息化等部门", "加强统筹协调、指导和监督"⟩
theorem rule_1b1079f1390b_43 (e : Evidence) :
    review check_1b1079f1390b_43 e = .complete ↔ fulfilled check_1b1079f1390b_43 e :=
  complete_iff check_1b1079f1390b_43 e
example : tests check_1b1079f1390b_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十六条（节选）　对反映的普遍性、共性问题，有关政府和部门应当及时制定完善相关政策措施。
及时办理
-/
def check_1b1079f1390b_46 : Rule := ⟨.time, "对反映的普遍性、共性问题，有关政府和部门", "及时", "制定完善相关政策措施"⟩
theorem rule_1b1079f1390b_46 (e : Evidence) :
    review check_1b1079f1390b_46 e = .complete ↔ fulfilled check_1b1079f1390b_46 e :=
  complete_iff check_1b1079f1390b_46 e
example : tests check_1b1079f1390b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十三条（节选）　行政执法部门应当按照国家、省和本市有关规定制定并公布涉企行政检查事项清单。
依指定依据办理
-/
def check_1b1079f1390b_53 : Rule := ⟨.basis, "行政执法部门", "按照国家、省和本市有关规定", "制定并公布涉企行政检查事项清单"⟩
theorem rule_1b1079f1390b_53 (e : Evidence) :
    review check_1b1079f1390b_53 e = .complete ↔ fulfilled check_1b1079f1390b_53 e :=
  complete_iff check_1b1079f1390b_53 e
example : tests check_1b1079f1390b_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第三十条（节选）　业主委员会在其任期届满三个月前，应当书面告知街道办事处（镇人民政府）、居（村）民委员会。
书面方式
-/
def check_b8e68550ffb2_30 : Rule := ⟨.written, "业主委员会在其任期届满三个月前，", "书面", "告知街道办事处（镇人民政府）、居（村）民委员会"⟩
theorem rule_b8e68550ffb2_30 (e : Evidence) :
    review check_b8e68550ffb2_30 e = .complete ↔ fulfilled check_b8e68550ffb2_30 e :=
  complete_iff check_b8e68550ffb2_30 e
example : tests check_b8e68550ffb2_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十五条（节选）　市发展改革部门应当会同工业和信息化、自然资源和规划、数据等部门组织编制算力基础设施发展专项规划。
会同办理
-/
def check_d736eb92c986_35 : Rule := ⟨.joint, "市发展改革部门", "会同工业和信息化、自然资源和规划、数据等部门", "组织编制算力基础设施发展专项规划"⟩
theorem rule_d736eb92c986_35 (e : Evidence) :
    review check_d736eb92c986_35 e = .complete ↔ fulfilled check_d736eb92c986_35 e :=
  complete_iff check_d736eb92c986_35 e
example : tests check_d736eb92c986_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十七条（节选）　市发展改革、工业和信息化等部门应当会同相关部门制定人工智能示范应用清单，
会同办理
-/
def check_d736eb92c986_37 : Rule := ⟨.joint, "市发展改革、工业和信息化等部门", "会同相关部门", "制定人工智能示范应用清单"⟩
theorem rule_d736eb92c986_37 (e : Evidence) :
    review check_d736eb92c986_37 e = .complete ↔ fulfilled check_d736eb92c986_37 e :=
  complete_iff check_d736eb92c986_37 e
example : tests check_d736eb92c986_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十八条（节选）　卫生健康、医疗保障等部门应当会同有关部门加强儿童医疗服务网络建设，
会同办理
-/
def check_d3c245e3de8e_28 : Rule := ⟨.joint, "卫生健康、医疗保障等部门", "会同有关部门", "加强儿童医疗服务网络建设"⟩
theorem rule_d3c245e3de8e_28 (e : Evidence) :
    review check_d3c245e3de8e_28 e = .complete ↔ fulfilled check_d3c245e3de8e_28 e :=
  complete_iff check_d3c245e3de8e_28 e
example : tests check_d3c245e3de8e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十四条（节选）　市、县级市（区）人民政府应当定期向本级人民代表大会或者其常务委员会报告儿童友好城市建设工作情况。
周期办理
-/
def check_d3c245e3de8e_44 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告儿童友好城市建设工作情况"⟩
theorem rule_d3c245e3de8e_44 (e : Evidence) :
    review check_d3c245e3de8e_44 e = .complete ↔ fulfilled check_d3c245e3de8e_44 e :=
  complete_iff check_d3c245e3de8e_44 e
example : tests check_d3c245e3de8e_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第二十二条（节选）　交通运输主管部门应当定期组织公共汽车客流调查和线路普查，
周期办理
-/
def check_f610e5a9c0ba_22 : Rule := ⟨.period, "交通运输主管部门", "定期", "组织公共汽车客流调查和线路普查"⟩
theorem rule_f610e5a9c0ba_22 (e : Evidence) :
    review check_f610e5a9c0ba_22 e = .complete ↔ fulfilled check_f610e5a9c0ba_22 e :=
  complete_iff check_f610e5a9c0ba_22 e
example : tests check_f610e5a9c0ba_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第二十六条（节选）　对公共汽车客运经营企业由于执行低票价和优惠乘车政策，以及承担行政指令任务等形成的政策性亏损，财政补贴应当及时落实到位，
及时办理
-/
def check_f610e5a9c0ba_26 : Rule := ⟨.time, "对公共汽车客运经营企业由于执行低票价和优惠乘车政策，以及承担行政指令任务等形成的政策性亏损，财政补贴", "及时", "落实到位"⟩
theorem rule_f610e5a9c0ba_26 (e : Evidence) :
    review check_f610e5a9c0ba_26 e = .complete ↔ fulfilled check_f610e5a9c0ba_26 e :=
  complete_iff check_f610e5a9c0ba_26 e
example : tests check_f610e5a9c0ba_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第二十七条（节选）　交通运输主管部门应当会同相关部门建立完善公共汽车客运服务质量考评机制，
会同办理
-/
def check_f610e5a9c0ba_27 : Rule := ⟨.joint, "交通运输主管部门", "会同相关部门", "建立完善公共汽车客运服务质量考评机制"⟩
theorem rule_f610e5a9c0ba_27 (e : Evidence) :
    review check_f610e5a9c0ba_27 e = .complete ↔ fulfilled check_f610e5a9c0ba_27 e :=
  complete_iff check_f610e5a9c0ba_27 e
example : tests check_f610e5a9c0ba_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二十一条（节选）　造成他人人身损害的，应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_c36c09a03563_21 : Rule := ⟨.time, "造成他人人身损害的，", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_c36c09a03563_21 (e : Evidence) :
    review check_c36c09a03563_21 e = .complete ↔ fulfilled check_c36c09a03563_21 e :=
  complete_iff check_c36c09a03563_21 e
example : tests check_c36c09a03563_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十四条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的机关、组织应当及时对地方性法规进行清理，
及时办理
-/
def check_35f278c2ae71_64 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的机关、组织", "及时", "对地方性法规进行清理"⟩
theorem rule_35f278c2ae71_64 (e : Evidence) :
    review check_35f278c2ae71_64 e = .complete ↔ fulfilled check_35f278c2ae71_64 e :=
  complete_iff check_35f278c2ae71_64 e
example : tests check_35f278c2ae71_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第二十七条（节选）　工会、共青团、妇联等群团组织以及公益基金会、社会福利组织，应当会同教育行政部门制定学生参与社会服务活动计划，
会同办理
-/
def check_7164a3c0e01f_27 : Rule := ⟨.joint, "工会、共青团、妇联等群团组织以及公益基金会、社会福利组织，", "会同教育行政部门", "制定学生参与社会服务活动计划"⟩
theorem rule_7164a3c0e01f_27 (e : Evidence) :
    review check_7164a3c0e01f_27 e = .complete ↔ fulfilled check_7164a3c0e01f_27 e :=
  complete_iff check_7164a3c0e01f_27 e
example : tests check_7164a3c0e01f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十一条（节选）　图书馆、博物馆、文化馆、科技馆、纪念馆、工匠馆、青少年活动中心、妇女儿童活动中心、工人文化宫、基层综合性文化服务中心等公共服务场所，以及爱国主义教育基地、新时代文明实践中心、科普教育基地等，应当定期组织开展公益性劳动教育主题实践活动。
周期办理
-/
def check_7164a3c0e01f_31 : Rule := ⟨.period, "图书馆、博物馆、文化馆、科技馆、纪念馆、工匠馆、青少年活动中心、妇女儿童活动中心、工人文化宫、基层综合性文化服务中心等公共服务场所，以及爱国主义教育基地、新时代文明实践中心、科普教育基地等，", "定期", "组织开展公益性劳动教育主题实践活动"⟩
theorem rule_7164a3c0e01f_31 (e : Evidence) :
    review check_7164a3c0e01f_31 e = .complete ↔ fulfilled check_7164a3c0e01f_31 e :=
  complete_iff check_7164a3c0e01f_31 e
example : tests check_7164a3c0e01f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十四条（节选）　施工中损坏既有地下管线或者发现不明地下管线的，施工单位应当立即停止施工，
立即办理
-/
def check_365cc74902ec_24 : Rule := ⟨.time, "施工中损坏既有地下管线或者发现不明地下管线的，施工单位", "立即", "停止施工"⟩
theorem rule_365cc74902ec_24 (e : Evidence) :
    review check_365cc74902ec_24 e = .complete ↔ fulfilled check_365cc74902ec_24 e :=
  complete_iff check_365cc74902ec_24 e
example : tests check_365cc74902ec_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第四十四条（节选）　市、县级市自然资源和规划主管部门应当会同本级住房城乡建设、管线行业主管部门建立地下管线普查工作机制，
会同办理
-/
def check_365cc74902ec_44 : Rule := ⟨.joint, "市、县级市自然资源和规划主管部门", "会同本级住房城乡建设、管线行业主管部门", "建立地下管线普查工作机制"⟩
theorem rule_365cc74902ec_44 (e : Evidence) :
    review check_365cc74902ec_44 e = .complete ↔ fulfilled check_365cc74902ec_44 e :=
  complete_iff check_365cc74902ec_44 e
example : tests check_365cc74902ec_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三十一条（节选）　城市绿化主管部门应当会同有关部门编制城市绿化防灾应急预案，
会同办理
-/
def check_262b98132db9_31 : Rule := ⟨.joint, "城市绿化主管部门", "会同有关部门", "编制城市绿化防灾应急预案"⟩
theorem rule_262b98132db9_31 (e : Evidence) :
    review check_262b98132db9_31 e = .complete ↔ fulfilled check_262b98132db9_31 e :=
  complete_iff check_262b98132db9_31 e
example : tests check_262b98132db9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第二十七条（节选）　从事捕捞作业的单位和个人，应当按照专项捕捞许可证关于作业类型、场所、时限、渔具数量和捕捞限额的规定进行作业。
依指定依据办理
-/
def check_766cd8f4d8c7_27 : Rule := ⟨.basis, "从事捕捞作业的单位和个人，", "按照专项捕捞许可证关于作业类型、场所、时限、渔具数量和捕捞限额的规定", "进行作业"⟩
theorem rule_766cd8f4d8c7_27 (e : Evidence) :
    review check_766cd8f4d8c7_27 e = .complete ↔ fulfilled check_766cd8f4d8c7_27 e :=
  complete_iff check_766cd8f4d8c7_27 e
example : tests check_766cd8f4d8c7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第三十七条（节选）　保护区水体受到上游来水污染，可能威胁供水安全的，应当及时通报相关地方人民政府处置。
及时办理
-/
def check_766cd8f4d8c7_37 : Rule := ⟨.time, "保护区水体受到上游来水污染，可能威胁供水安全的，", "及时", "通报相关地方人民政府处置"⟩
theorem rule_766cd8f4d8c7_37 (e : Evidence) :
    review check_766cd8f4d8c7_37 e = .complete ↔ fulfilled check_766cd8f4d8c7_37 e :=
  complete_iff check_766cd8f4d8c7_37 e
example : tests check_766cd8f4d8c7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十五条（节选）　市卫生健康主管部门应当会同市民政、医疗保障等部门制定政策，
会同办理
-/
def check_6849e1409f67_35 : Rule := ⟨.joint, "市卫生健康主管部门", "会同市民政、医疗保障等部门", "制定政策"⟩
theorem rule_6849e1409f67_35 (e : Evidence) :
    review check_6849e1409f67_35 e = .complete ↔ fulfilled check_6849e1409f67_35 e :=
  complete_iff check_6849e1409f67_35 e
example : tests check_6849e1409f67_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十八条（节选）　市卫生健康主管部门应当会同市医疗保障等部门完善家庭病床服务规范。
会同办理
-/
def check_6849e1409f67_38 : Rule := ⟨.joint, "市卫生健康主管部门", "会同市医疗保障等部门", "完善家庭病床服务规范"⟩
theorem rule_6849e1409f67_38 (e : Evidence) :
    review check_6849e1409f67_38 e = .complete ↔ fulfilled check_6849e1409f67_38 e :=
  complete_iff check_6849e1409f67_38 e
example : tests check_6849e1409f67_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十七条（节选）　消防安全统一管理人应当定期巡查、检查和维护管理，
周期办理
-/
def check_245a87d91a38_27 : Rule := ⟨.period, "消防安全统一管理人", "定期", "巡查、检查和维护管理"⟩
theorem rule_245a87d91a38_27 (e : Evidence) :
    review check_245a87d91a38_27 e = .complete ↔ fulfilled check_245a87d91a38_27 e :=
  complete_iff check_245a87d91a38_27 e
example : tests check_245a87d91a38_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十六条（节选）　市精神文明建设指导机构应当定期对重点治理工作进行评估，
周期办理
-/
def check_7972025b1b45_16 : Rule := ⟨.period, "市精神文明建设指导机构", "定期", "对重点治理工作进行评估"⟩
theorem rule_7972025b1b45_16 (e : Evidence) :
    review check_7972025b1b45_16 e = .complete ↔ fulfilled check_7972025b1b45_16 e :=
  complete_iff check_7972025b1b45_16 e
example : tests check_7972025b1b45_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十七条（节选）　市、县级市（区）精神文明建设指导机构应当会同相关单位对列入重点治理清单的不文明行为提出统一治理方案，
会同办理
-/
def check_7972025b1b45_17 : Rule := ⟨.joint, "市、县级市（区）精神文明建设指导机构", "会同相关单位", "对列入重点治理清单的不文明行为提出统一治理方案"⟩
theorem rule_7972025b1b45_17 (e : Evidence) :
    review check_7972025b1b45_17 e = .complete ↔ fulfilled check_7972025b1b45_17 e :=
  complete_iff check_7972025b1b45_17 e
example : tests check_7972025b1b45_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三十四条（节选）　有关部门应当依照相关法律、法规的规定予以处理。
依指定依据办理
-/
def check_7972025b1b45_34 : Rule := ⟨.basis, "有关部门", "依照相关法律、法规的规定", "予以处理"⟩
theorem rule_7972025b1b45_34 (e : Evidence) :
    review check_7972025b1b45_34 e = .complete ↔ fulfilled check_7972025b1b45_34 e :=
  complete_iff check_7972025b1b45_34 e
example : tests check_7972025b1b45_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十六条（节选）　工业和信息化主管部门应当会同有关部门建立优质企业梯队培育体系，
会同办理
-/
def check_5e1a84009411_16 : Rule := ⟨.joint, "工业和信息化主管部门", "会同有关部门", "建立优质企业梯队培育体系"⟩
theorem rule_5e1a84009411_16 (e : Evidence) :
    review check_5e1a84009411_16 e = .complete ↔ fulfilled check_5e1a84009411_16 e :=
  complete_iff check_5e1a84009411_16 e
example : tests check_5e1a84009411_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十二条（节选）　市工业和信息化主管部门应当会同有关部门制定并定期更新新能源产品示范应用清单，
会同办理
-/
def check_5e1a84009411_32 : Rule := ⟨.joint, "市工业和信息化主管部门", "会同有关部门", "制定并定期更新新能源产品示范应用清单"⟩
theorem rule_5e1a84009411_32 (e : Evidence) :
    review check_5e1a84009411_32 e = .complete ↔ fulfilled check_5e1a84009411_32 e :=
  complete_iff check_5e1a84009411_32 e
example : tests check_5e1a84009411_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十四条（节选）　市住房城乡建设主管部门应当会同发展改革、自然资源和规划、城市管理等部门制定建筑光伏一体化应用具体办法，
会同办理
-/
def check_5e1a84009411_34 : Rule := ⟨.joint, "市住房城乡建设主管部门", "会同发展改革、自然资源和规划、城市管理等部门", "制定建筑光伏一体化应用具体办法"⟩
theorem rule_5e1a84009411_34 (e : Evidence) :
    review check_5e1a84009411_34 e = .complete ↔ fulfilled check_5e1a84009411_34 e :=
  complete_iff check_5e1a84009411_34 e
example : tests check_5e1a84009411_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十二条（节选）　市价格主管部门应当会同有关部门制定措施，
会同办理
-/
def check_5e1a84009411_42 : Rule := ⟨.joint, "市价格主管部门", "会同有关部门", "制定措施"⟩
theorem rule_5e1a84009411_42 (e : Evidence) :
    review check_5e1a84009411_42 e = .complete ↔ fulfilled check_5e1a84009411_42 e :=
  complete_iff check_5e1a84009411_42 e
example : tests check_5e1a84009411_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十二条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，对本区域旅游业造成重大影响的，市、辖市（区）人民政府应当及时采取措施，
及时办理
-/
def check_e3a47bcb1548_42 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，对本区域旅游业造成重大影响的，市、辖市（区）人民政府", "及时", "采取措施"⟩
theorem rule_e3a47bcb1548_42 (e : Evidence) :
    review check_e3a47bcb1548_42 e = .complete ↔ fulfilled check_e3a47bcb1548_42 e :=
  complete_iff check_e3a47bcb1548_42 e
example : tests check_e3a47bcb1548_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五十条（节选）　市、辖市（区）人民政府应当向社会公开投诉渠道，
社会公开
-/
def check_e3a47bcb1548_50 : Rule := ⟨.publicNotice, "市、辖市（区）人民政府", "向社会", "公开投诉渠道"⟩
theorem rule_e3a47bcb1548_50 (e : Evidence) :
    review check_e3a47bcb1548_50 e = .complete ↔ fulfilled check_e3a47bcb1548_50 e :=
  complete_iff check_e3a47bcb1548_50 e
example : tests check_e3a47bcb1548_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十五条（节选）　市生态环境主管部门应当会同自然资源和规划、水行政等部门编制水生态环境监测布点规划，
会同办理
-/
def check_16696d088346_15 : Rule := ⟨.joint, "市生态环境主管部门", "会同自然资源和规划、水行政等部门", "编制水生态环境监测布点规划"⟩
theorem rule_16696d088346_15 (e : Evidence) :
    review check_16696d088346_15 e = .complete ↔ fulfilled check_16696d088346_15 e :=
  complete_iff check_16696d088346_15 e
example : tests check_16696d088346_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十一条（节选）　住宅小区物业服务企业应当书面告知使用住宅小区配套商业用房的排水户遵守污水排放管理规定；
书面方式
-/
def check_16696d088346_41 : Rule := ⟨.written, "住宅小区物业服务企业", "书面", "告知使用住宅小区配套商业用房的排水户遵守污水排放管理规定"⟩
theorem rule_16696d088346_41 (e : Evidence) :
    review check_16696d088346_41 e = .complete ↔ fulfilled check_16696d088346_41 e :=
  complete_iff check_16696d088346_41 e
example : tests check_16696d088346_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十四条（节选）　农业投入品生产者、销售者和使用者应当及时回收农业投入品包装废弃物，
及时办理
-/
def check_16696d088346_44 : Rule := ⟨.time, "农业投入品生产者、销售者和使用者", "及时", "回收农业投入品包装废弃物"⟩
theorem rule_16696d088346_44 (e : Evidence) :
    review check_16696d088346_44 e = .complete ↔ fulfilled check_16696d088346_44 e :=
  complete_iff check_16696d088346_44 e
example : tests check_16696d088346_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十条（节选）　水行政主管部门应当会同民政等主管部门组织开展本行政区域内河道命名情况的调查。
会同办理
-/
def check_9009cfd5370c_10 : Rule := ⟨.joint, "水行政主管部门", "会同民政等主管部门", "组织开展本行政区域内河道命名情况的调查"⟩
theorem rule_9009cfd5370c_10 (e : Evidence) :
    review check_9009cfd5370c_10 e = .complete ↔ fulfilled check_9009cfd5370c_10 e :=
  complete_iff check_9009cfd5370c_10 e
example : tests check_9009cfd5370c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十三条（节选）　对已有非生态护岸的河道，水行政主管部门应当会同生态环境等主管部门对河道护岸的生态化改造开展专项调查和评估。
会同办理
-/
def check_9009cfd5370c_23 : Rule := ⟨.joint, "对已有非生态护岸的河道，水行政主管部门", "会同生态环境等主管部门", "对河道护岸的生态化改造开展专项调查和评估"⟩
theorem rule_9009cfd5370c_23 (e : Evidence) :
    review check_9009cfd5370c_23 e = .complete ↔ fulfilled check_9009cfd5370c_23 e :=
  complete_iff check_9009cfd5370c_23 e
example : tests check_9009cfd5370c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十九条（节选）　巡查中发现的重大问题，应当及时向水行政主管部门报告；
及时办理
-/
def check_9009cfd5370c_29 : Rule := ⟨.time, "巡查中发现的重大问题，", "及时", "向水行政主管部门报告"⟩
theorem rule_9009cfd5370c_29 (e : Evidence) :
    review check_9009cfd5370c_29 e = .complete ↔ fulfilled check_9009cfd5370c_29 e :=
  complete_iff check_9009cfd5370c_29 e
example : tests check_9009cfd5370c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十条（节选）　市、县级市城市管理主管部门应当会同发展改革、商务、自然资源和规划、住房城乡建设、生态环境等部门组织编制生活垃圾治理规划，
会同办理
-/
def check_677d81819e91_10 : Rule := ⟨.joint, "市、县级市城市管理主管部门", "会同发展改革、商务、自然资源和规划、住房城乡建设、生态环境等部门", "组织编制生活垃圾治理规划"⟩
theorem rule_677d81819e91_10 (e : Evidence) :
    review check_677d81819e91_10 e = .complete ↔ fulfilled check_677d81819e91_10 e :=
  complete_iff check_677d81819e91_10 e
example : tests check_677d81819e91_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十二条（节选）　市、县级市（区）城市管理主管部门应当会同有关部门按照生活垃圾治理规划和环境卫生专项规划，
会同办理
-/
def check_677d81819e91_12 : Rule := ⟨.joint, "市、县级市（区）城市管理主管部门", "会同有关部门", "按照生活垃圾治理规划和环境卫生专项规划"⟩
theorem rule_677d81819e91_12 (e : Evidence) :
    review check_677d81819e91_12 e = .complete ↔ fulfilled check_677d81819e91_12 e :=
  complete_iff check_677d81819e91_12 e
example : tests check_677d81819e91_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第五十条（节选）　发生电梯事故或者发现严重事故隐患的，电梯使用单位应当立即启动应急专项预案，
立即办理
-/
def check_31a59af7b458_50 : Rule := ⟨.time, "发生电梯事故或者发现严重事故隐患的，电梯使用单位", "立即", "启动应急专项预案"⟩
theorem rule_31a59af7b458_50 (e : Evidence) :
    review check_31a59af7b458_50 e = .complete ↔ fulfilled check_31a59af7b458_50 e :=
  complete_iff check_31a59af7b458_50 e
example : tests check_31a59af7b458_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第五十二条（节选）　特种设备安全监督管理部门接到电梯事故或者严重事故隐患报告，应当立即赶赴现场，
立即办理
-/
def check_31a59af7b458_52 : Rule := ⟨.time, "特种设备安全监督管理部门接到电梯事故或者严重事故隐患报告，", "立即", "赶赴现场"⟩
theorem rule_31a59af7b458_52 (e : Evidence) :
    review check_31a59af7b458_52 e = .complete ↔ fulfilled check_31a59af7b458_52 e :=
  complete_iff check_31a59af7b458_52 e
example : tests check_31a59af7b458_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十六条（节选）　市科学技术主管部门应当会同相关部门推进技术转移机构、知识产权交易机构和科技成果转移转化平台建设，
会同办理
-/
def check_b13862ed2e0b_16 : Rule := ⟨.joint, "市科学技术主管部门", "会同相关部门", "推进技术转移机构、知识产权交易机构和科技成果转移转化平台建设"⟩
theorem rule_b13862ed2e0b_16 (e : Evidence) :
    review check_b13862ed2e0b_16 e = .complete ↔ fulfilled check_b13862ed2e0b_16 e :=
  complete_iff check_b13862ed2e0b_16 e
example : tests check_b13862ed2e0b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十七条（节选）　科学技术主管部门应当会同有关部门建立科技创新资源共享机制，
会同办理
-/
def check_b13862ed2e0b_67 : Rule := ⟨.joint, "科学技术主管部门", "会同有关部门", "建立科技创新资源共享机制"⟩
theorem rule_b13862ed2e0b_67 (e : Evidence) :
    review check_b13862ed2e0b_67 e = .complete ↔ fulfilled check_b13862ed2e0b_67 e :=
  complete_iff check_b13862ed2e0b_67 e
example : tests check_b13862ed2e0b_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第七十三条（节选）　科学技术主管部门应当会同相关部门建立完善科研诚信管理、信息共享机制，
会同办理
-/
def check_b13862ed2e0b_73 : Rule := ⟨.joint, "科学技术主管部门", "会同相关部门", "建立完善科研诚信管理、信息共享机制"⟩
theorem rule_b13862ed2e0b_73 (e : Evidence) :
    review check_b13862ed2e0b_73 e = .complete ↔ fulfilled check_b13862ed2e0b_73 e :=
  complete_iff check_b13862ed2e0b_73 e
example : tests check_b13862ed2e0b_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第十八条（节选）　有关部门和单位接到举报后，应当及时依法处置，
及时办理
-/
def check_ea3d823dac28_18 : Rule := ⟨.time, "有关部门和单位接到举报后，", "及时", "依法处置"⟩
theorem rule_ea3d823dac28_18 (e : Evidence) :
    review check_ea3d823dac28_18 e = .complete ↔ fulfilled check_ea3d823dac28_18 e :=
  complete_iff check_ea3d823dac28_18 e
example : tests check_ea3d823dac28_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第四十六条（节选）　轨道交通建设和运营遇突发事件，轨道交通经营单位应当及时启动应急预案，
及时办理
-/
def check_29712bb6cde3_46 : Rule := ⟨.time, "轨道交通建设和运营遇突发事件，轨道交通经营单位", "及时", "启动应急预案"⟩
theorem rule_29712bb6cde3_46 (e : Evidence) :
    review check_29712bb6cde3_46 e = .complete ↔ fulfilled check_29712bb6cde3_46 e :=
  complete_iff check_29712bb6cde3_46 e
example : tests check_29712bb6cde3_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十七条（节选）　市文化旅游主管部门应当会同市教育、人力资源社会保障等部门制定实施锡剧青年人才培养计划，
会同办理
-/
def check_ed37d0668b9d_17 : Rule := ⟨.joint, "市文化旅游主管部门", "会同市教育、人力资源社会保障等部门", "制定实施锡剧青年人才培养计划"⟩
theorem rule_ed37d0668b9d_17 (e : Evidence) :
    review check_ed37d0668b9d_17 e = .complete ↔ fulfilled check_ed37d0668b9d_17 e :=
  complete_iff check_ed37d0668b9d_17 e
example : tests check_ed37d0668b9d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第二十三条（节选）　市、县级市（区）人民政府及其文化旅游等部门应当定期举办锡剧艺术展演交流活动，
周期办理
-/
def check_ed37d0668b9d_23 : Rule := ⟨.period, "市、县级市（区）人民政府及其文化旅游等部门", "定期", "举办锡剧艺术展演交流活动"⟩
theorem rule_ed37d0668b9d_23 (e : Evidence) :
    review check_ed37d0668b9d_23 e = .complete ↔ fulfilled check_ed37d0668b9d_23 e :=
  complete_iff check_ed37d0668b9d_23 e
example : tests check_ed37d0668b9d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
